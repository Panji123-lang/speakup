import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/silk_background.dart';

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
    this.sender,
  });

  final String text;
  final String time;
  final bool isMe;
  final String? sender;
}

class SafeSpaceScreen extends StatefulWidget {
  const SafeSpaceScreen({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  State<SafeSpaceScreen> createState() => _SafeSpaceScreenState();
}

class _SafeSpaceScreenState extends State<SafeSpaceScreen> {
  final TextEditingController _msgCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      sender: '+62 856-7283-0961',
      text: 'Halo, Selamat datang di komunitas ruang aman',
      time: '12:40',
      isMe: false,
    ),
    const _ChatMessage(
      text:
          'Halo, Bu/Pak saya baru bergabung di komunitas ini mohon bimbingannya.',
      time: '12:45',
      isMe: true,
    ),
  ];

  bool _isTyping = false;

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  String _nowTime() {
    final now = DateTime.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage([String? preset]) async {
    final text = (preset ?? _msgCtrl.text).trim();
    if (text.isEmpty) return;

    HapticFeedback.lightImpact();
    _msgCtrl.clear();

    setState(() {
      _messages.add(_ChatMessage(text: text, time: _nowTime(), isMe: true));
      _isTyping = true;
    });
    _scrollToBottom();

    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;

    final lower = text.toLowerCase();
    String reply;
    if (lower.contains('bully') || lower.contains('ancam')) {
      reply =
          'Terima kasih sudah berani cerita. Kamu aman di sini—kalau butuh tindak lanjut segera, kamu bisa kirim detailnya di menu Lapor Kasus atau tekan Panic Button.';
    } else if (lower.contains('lapor')) {
      reply =
          'Semua laporan di SpeakUp! terenkripsi AES-256 sebelum tersimpan. Identitasmu terlindungi penuh oleh konselor.';
    } else {
      reply =
          'Kami di sini siap mendengarkan pelan-pelan. Ceritakan saja apa yang sedang kamu rasakan hari ini.';
    }

    setState(() {
      _isTyping = false;
      _messages.add(
        _ChatMessage(
          sender: '+62 856-7283-0961',
          text: reply,
          time: _nowTime(),
          isMe: false,
        ),
      );
    });
    _scrollToBottom();
  }

  void _openQuickTemplates() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.navyMid,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pesan Cepat Ruang Aman',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            ...[
              'Saya butuh teman cerita hari ini.',
              'Saya mengalami bullying di kelas dan bingung harus mulai dari mana.',
              'Apakah identitas saya benar-benar aman jika melapor?',
            ].map(
              (template) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.chat_bubble_outline_rounded,
                  color: AppTheme.skyBlue,
                ),
                title: Text(
                  template,
                  style: const TextStyle(color: Colors.white, fontSize: 13.5),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _sendMessage(template);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openCommunityInfo() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.navyMid,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Komunitas Ruang Aman',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        content: const Text(
          '120+ anggota aktif termasuk konselor BK terverifikasi.\n\nAturan utama:\n• Saling menghargai & tanpa penghakiman\n• Dilarang menyebar identitas anggota lain\n• Pesan terlindungi End-To-End',
          style: TextStyle(color: Color(0xFFE2E8F0), height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup', style: TextStyle(color: AppTheme.skyBlue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                CircleBackButton(onTap: widget.onBack),
                const Spacer(),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xE6102956),
              border: Border.symmetric(
                horizontal: BorderSide(color: Color(0x4460A5FA)),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.groups_rounded, color: Colors.white, size: 36),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Konsultasi Ruang Aman',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tempat berbagi, peduli, dan saling mendukung',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '120 + anggota',
                        style: TextStyle(
                          color: Color(0xFFDBEAFE),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                InteractiveScale(
                  onTap: _openCommunityInfo,
                  child: const Icon(
                    Icons.group_add_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_rounded, color: Color(0xFFFBBF24), size: 16),
              SizedBox(width: 6),
              Text(
                'Ter-Enkripsi End-To-End',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (_, index) {
                if (_isTyping && index == _messages.length) {
                  return const Padding(
                    padding: EdgeInsets.only(left: 44, top: 4, bottom: 8),
                    child: Text(
                      'Konselor sedang mengetik...',
                      style: TextStyle(
                        color: Color(0xFFCBD5E1),
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  );
                }
                final msg = _messages[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: msg.isMe
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (!msg.isMe) ...[
                        const _ChatAvatar(),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 260),
                          padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                          decoration: BoxDecoration(
                            color: const Color(0x990D2144),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0x99CBD5E1),
                              width: 1.0,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (msg.sender != null) ...[
                                Text(
                                  msg.sender!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                              ],
                              Text(
                                msg.text,
                                style: const TextStyle(
                                  color: Color(0xFFF1F5F9),
                                  fontSize: 12.5,
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Align(
                                alignment: msg.isMe
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                  msg.time,
                                  style: const TextStyle(
                                    color: Color(0xFFCBD5E1),
                                    fontSize: 10.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (msg.isMe) ...[
                        const SizedBox(width: 8),
                        const _ChatAvatar(),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xAA0C1D3A),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xAA94A3B8), width: 1.1),
              ),
              child: Row(
                children: [
                  InteractiveScale(
                    onTap: _openQuickTemplates,
                    child: const Icon(
                      Icons.attach_file_rounded,
                      color: Color(0xFF94A3B8),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _msgCtrl,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: const InputDecoration(
                        hintText: 'Tulis Pesan...',
                        hintStyle: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  InteractiveScale(
                    onTap: _sendMessage,
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(
                        Icons.send_rounded,
                        color: Color(0xFF94A3B8),
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatAvatar extends StatelessWidget {
  const _ChatAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: const BoxDecoration(
        color: Color(0xFFD1D5DB),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.person_rounded,
        color: Color(0xFF475569),
        size: 18,
      ),
    );
  }
}
