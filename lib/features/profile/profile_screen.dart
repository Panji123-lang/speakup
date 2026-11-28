import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/silk_background.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    required this.onBack,
    required this.name,
    required this.kelas,
    required this.email,
    required this.onUpdateProfile,
    super.key,
  });

  final VoidCallback onBack;
  final String name;
  final String kelas;
  final String email;
  final void Function(String name, String kelas, String email) onUpdateProfile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _anonMode = true;
  bool _aesEnabled = true;
  bool _panicHaptic = true;

  void _openRulesSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.navyMid,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const Padding(
        padding: EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Panduan & Peraturan App SpeakUp!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 12),
            Text(
              '1. Gunakan fitur Lapor Kasus secara jujur dan bertanggung jawab.\n\n'
              '2. Seluruh laporan dienkripsi lokal menggunakan AES-256-GCM sebelum dikirim.\n\n'
              '3. Jaga etika dan privasi sesama anggota di Konsultasi Ruang Aman.\n\n'
              '4. Gunakan Panic Button hanya dalam keadaan mendesak atau butuh pertolongan cepat.',
              style: TextStyle(
                color: Color(0xFFE2E8F0),
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openSettingsSheet() {
    final nameCtrl = TextEditingController(text: widget.name);
    final kelasCtrl = TextEditingController(text: widget.kelas);
    final emailCtrl = TextEditingController(text: widget.email);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.navyMid,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final inset = MediaQuery.of(ctx).viewInsets.bottom;
          return Padding(
            padding: EdgeInsets.fromLTRB(20, 18, 20, 26 + inset),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pengaturan App SpeakUp!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Mode Anonim Otomatis',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    value: _anonMode,
                    activeThumbColor: AppTheme.accentBlue,
                    onChanged: (v) {
                      setSheetState(() => _anonMode = v);
                      setState(() => _anonMode = v);
                    },
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Enkripsi Lokal AES-256-GCM',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    value: _aesEnabled,
                    activeThumbColor: AppTheme.accentBlue,
                    onChanged: (v) {
                      setSheetState(() => _aesEnabled = v);
                      setState(() => _aesEnabled = v);
                    },
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Getaran Haptic Panic Button',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    value: _panicHaptic,
                    activeThumbColor: AppTheme.accentBlue,
                    onChanged: (v) {
                      setSheetState(() => _panicHaptic = v);
                      setState(() => _panicHaptic = v);
                    },
                  ),
                  const Divider(color: Color(0x33FFFFFF)),
                  const SizedBox(height: 8),
                  const Text(
                    'Edit Data Anggota',
                    style: TextStyle(
                      color: AppTheme.skyBlue,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: nameCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Nama',
                      labelStyle: TextStyle(color: Color(0xFF94A3B8)),
                    ),
                  ),
                  TextField(
                    controller: kelasCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Kelas',
                      labelStyle: TextStyle(color: Color(0xFF94A3B8)),
                    ),
                  ),
                  TextField(
                    controller: emailCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      labelStyle: TextStyle(color: Color(0xFF94A3B8)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        widget.onUpdateProfile(
                          nameCtrl.text.trim().isEmpty
                              ? widget.name
                              : nameCtrl.text.trim(),
                          kelasCtrl.text.trim().isEmpty
                              ? widget.kelas
                              : kelasCtrl.text.trim(),
                          emailCtrl.text.trim().isEmpty
                              ? widget.email
                              : emailCtrl.text.trim(),
                        );
                        Navigator.pop(ctx);
                      },
                      child: const Text('Simpan Perubahan'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openAboutDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.navyMid,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Tentang SpeakUp!',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        content: const Text(
          'SpeakUp! Versi 1.4.0\n\nAplikasi pelaporan anti-bullying terenkripsi (AES-256-GCM), konsultasi ruang aman, dan smart panic button.\n\nDibangun dengan Flutter & Dart.',
          style: TextStyle(color: Color(0xFFE2E8F0), height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: AppTheme.skyBlue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleBackButton(onTap: widget.onBack),
                const Spacer(),
                InteractiveScale(
                  onTap: _openSettingsSheet,
                  child: const Icon(
                    Icons.settings_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Info Profile',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Kelola informasi akun anda',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
              decoration: BoxDecoration(
                color: const Color(0xCC112A56),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0x4460A5FA)),
              ),
              child: Column(
                children: [
                  const Text(
                    'Anggota SpeakUp!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF0A1A36),
                          border: Border.all(
                            color: const Color(0xFF020617),
                            width: 3,
                          ),
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          color: Color(0xFF020617),
                          size: 52,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _InfoRow('Nama : ${widget.name}'),
                            const SizedBox(height: 8),
                            _InfoRow('Kelas : ${widget.kelas}'),
                            const SizedBox(height: 8),
                            _InfoRow('Email : ${widget.email}'),
                            const SizedBox(height: 8),
                            const _InfoRow('Since : 7-9-2026'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _ProfileMenuCard(
              icon: Icons.fact_check_outlined,
              title: 'Panduan & Peraturan\nTentang App SpeakUp!',
              onTap: _openRulesSheet,
            ),
            const SizedBox(height: 14),
            _ProfileMenuCard(
              icon: Icons.settings_rounded,
              title: 'Setting',
              subtitle: 'Pengaturan App SpeakUp!',
              onTap: _openSettingsSheet,
            ),
            const SizedBox(height: 14),
            _ProfileMenuCard(
              icon: Icons.info_outline_rounded,
              title: 'Tentang Aplikasi',
              subtitle: 'Versi 1.4.0',
              onTap: _openAboutDialog,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _ProfileMenuCard extends StatelessWidget {
  const _ProfileMenuCard({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InteractiveScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xCC0F274F),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x4460A5FA)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0x5508142B),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFFE2E8F0), size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        color: Color(0xFFCBD5E1),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}
