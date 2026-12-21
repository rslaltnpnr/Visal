// Sohbet ekranı simülasyonu: uygulamanın gerçek MessageBubble ve QuickLoveBar
// bileşenleriyle, kurgusal mesajlarla. Galeri testi bunu yakalar.
import 'package:flutter/material.dart';
import 'package:visal/core/theme/app_colors.dart';
import 'package:visal/core/theme/app_theme.dart';
import 'package:visal/features/chat/domain/message.dart';
import 'package:visal/features/chat/presentation/widgets/message_bubble.dart';
import 'package:visal/features/chat/presentation/widgets/quick_love_bar.dart';

class SohbetSim extends StatelessWidget {
  const SohbetSim({super.key});

  @override
  Widget build(BuildContext context) {
    final simdi = DateTime.now();
    final mesajlar = <Message>[
      Message(id: '1', senderId: 'u2', type: MessageType.text, createdAt: simdi.subtract(const Duration(minutes: 8)), text: 'Günaydın yavrum', seenBy: const ['u2']),
      Message(id: '2', senderId: 'u1', type: MessageType.text, createdAt: simdi.subtract(const Duration(minutes: 7)), text: 'Günaydın hayatım', seenBy: const ['u1', 'u2']),
      Message(id: '3', senderId: 'u2', type: MessageType.love, createdAt: simdi.subtract(const Duration(minutes: 5)), text: 'Seni seviyorum', loveKind: LoveKind.love, seenBy: const ['u2']),
      Message(
        id: '4',
        senderId: 'u1',
        type: MessageType.text,
        createdAt: simdi.subtract(const Duration(minutes: 4)),
        text: 'Akşam için plan yaptım, bak!',
        seenBy: const ['u1'],
        reactions: const {},
      ),
      Message(id: '5', senderId: 'u2', type: MessageType.text, createdAt: simdi.subtract(const Duration(minutes: 2)), text: 'Harikasın, sabırsızlanıyorum', seenBy: const ['u2']),
    ];

    return Scaffold(
      backgroundColor: context.palette.chatBackground,
      appBar: AppBar(
        backgroundColor: context.palette.chatBackground,
        titleSpacing: 20,
        title: Row(
          children: [
            AppAvatarSim(harf: 'S'),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Selin', style: context.text.titleMedium),
                Text('çevrimiçi', style: context.text.bodySmall?.copyWith(color: AppColors.mauve)),
              ],
            ),
          ],
        ),
        actions: const [Icon(Icons.search_rounded), SizedBox(width: 8), Icon(Icons.tune_rounded), SizedBox(width: 12)],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              reverse: true,
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              children: [
                for (var i = mesajlar.length - 1; i >= 0; i--)
                  MessageBubble(
                    message: mesajlar[i],
                    isMine: mesajlar[i].senderId == 'u1',
                    partnerSeen: true,
                    showReadReceipts: true,
                    partnerName: 'Selin',
                    myUid: 'u1',
                    groupedWithNext: false,
                    highlighted: false,
                    onLongPress: () {},
                    onReply: () {},
                    onTapReply: (_) {},
                  ),
              ],
            ),
          ),
          QuickLoveBar(onSend: (_) {}),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: context.palette.card,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text('Mesaj yaz…', style: context.text.bodyMedium?.copyWith(color: context.palette.textSecondary)),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.rose),
                  child: const Icon(Icons.mic_none_rounded, color: AppColors.midnight),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppAvatarSim extends StatelessWidget {
  const AppAvatarSim({super.key, required this.harf});

  final String harf;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.logoGradient),
      alignment: Alignment.center,
      child: Text(harf, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
    );
  }
}
