// Supabase Edge Function: r2-sign
// Görev: kullanıcıyı doğrular, dosya sahipliğini kontrol eder ve
// Cloudflare R2 için presigned PUT/GET/DELETE URL'leri üretir.
// Secrets: R2_ACCOUNT_ID, R2_ACCESS_KEY, R2_SECRET_KEY, R2_BUCKET
// (SUPABASE_URL ve SUPABASE_ANON_KEY Edge ortamında hazır gelir.)
import { AwsClient } from "https://esm.sh/aws4fetch@1.0.20";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const r2 = new AwsClient({
  accessKeyId: Deno.env.get("R2_ACCESS_KEY")!,
  secretAccessKey: Deno.env.get("R2_SECRET_KEY")!,
  service: "s3",
  region: "auto",
});
const ucNokta = `https://${Deno.env.get("R2_ACCOUNT_ID")}.r2.cloudflarestorage.com/${Deno.env.get("R2_BUCKET")}`;

const basliklar = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, content-type, apikey, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const cevap = (govde: unknown, durum = 200) =>
  new Response(JSON.stringify(govde), {
    status: durum,
    headers: { ...basliklar, "Content-Type": "application/json" },
  });

Deno.serve(async (istek) => {
  if (istek.method === "OPTIONS") return new Response(null, { headers: basliklar });
  if (istek.method !== "POST") return cevap({ hata: "POST kullan." }, 405);

  const jwt = istek.headers.get("Authorization")?.replace(/^Bearer\s+/i, "") ?? "";
  const supabase = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_ANON_KEY")!, {
    global: { headers: { Authorization: `Bearer ${jwt}` } },
    auth: { persistSession: false },
  });

  const { data: { user } } = await supabase.auth.getUser();
  if (!user) return cevap({ hata: "Kimlik doğrulanmadı." }, 401);

  let govde: { action?: string; key?: string; ttl?: number };
  try {
    govde = await istek.json();
  } catch {
    return cevap({ hata: "Geçersiz gövde." }, 400);
  }

  const action = govde.action ?? "";
  const key = (govde.key ?? "").replace(/^\/+/, "");
  const ttl = Math.min(Math.max(govde.ttl ?? 900, 60), 3600);
  if (!["put", "get", "delete", "list"].includes(action)) {
    return cevap({ hata: "action: put | get | delete | list" }, 400);
  }
  if (!key || key.includes("..")) return cevap({ hata: "Geçersiz anahtar." }, 400);

  // ---- Sahiplik kontrolü ----
  const parcalar = key.split("/");
  if (parcalar[0] === "avatars") {
    // avatars/{uid}/... -> yalnızca sahibi
    if (parcalar[1] !== user.id) return cevap({ hata: "Bu dosyaya erişim yetkin yok." }, 403);
  } else {
    // media/{couple_id}/... veya media/couples/{couple_id}/...
    const i = parcalar[0] === "media" ? (parcalar[1] === "couples" ? 2 : 1) : 0;
    const coupleId = parcalar[i];
    if (!coupleId) return cevap({ hata: "Anahtar biçimi geçersiz." }, 400);
    const { data: profil } = await supabase.from("profiles").select("couple_id").eq("id", user.id).maybeSingle();
    if (!profil?.couple_id || profil.couple_id !== coupleId) {
      return cevap({ hata: "Bu medyaya erişim yetkin yok." }, 403);
    }
  }

  // ---- list: ön ek altındaki anahtarları döndür ----
  if (action === "list") {
    const sorgu = new URLSearchParams({ "list-type": "2", "max-keys": "1000", prefix: key });
    const imzali = await r2.sign(new Request(`${ucNokta}?${sorgu}`, { method: "GET" }), { aws: { signQuery: true } });
    const yanit = await fetch(imzali.url);
    if (!yanit.ok) return cevap({ hata: "Liste alınamadı." }, 502);
    const xml = await yanit.text();
    const keys = [...xml.matchAll(/<Key>(.*?)<\/Key>/g)].map((m) => m[1]);
    return cevap({ keys });
  }

  // ---- imzalı URL ----
  const yontem = action === "put" ? "PUT" : action === "delete" ? "DELETE" : "GET";
  const imzali = await r2.sign(new Request(`${ucNokta}/${key}?X-Amz-Expires=${ttl}`, { method: yontem }), {
    aws: { signQuery: true },
  });
  return cevap({ url: imzali.url, method: yontem, expiresIn: ttl });
});
