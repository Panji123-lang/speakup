import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/security/encryption_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/silk_background.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({
    required this.onBack,
    required this.onReportSubmitted,
    super.key,
  });

  final VoidCallback onBack;
  final ValueChanged<String> onReportSubmitted;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final EncryptionService _encryption = EncryptionService();

  static const List<String> _kelasList = [
    'X RPL',
    'XI RPL',
    'XI TPM',
    'XII RPL',
    'XII TPM',
    'Lainnya / Anonim',
  ];

  String? _selectedKelas;
  String? _attachedEvidence;
  bool _agreed = false;
  bool _submitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _pickEvidence() {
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
              'Pilih Bukti Lampiran (Terenkripsi)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            _EvidenceOption(
              icon: Icons.photo_camera_rounded,
              label: 'Foto Kejadian (bukti_foto_01.jpg)',
              onTap: () {
                setState(() => _attachedEvidence = 'bukti_foto_01.jpg');
                Navigator.pop(context);
              },
            ),
            _EvidenceOption(
              icon: Icons.videocam_rounded,
              label: 'Video Singkat (rekaman_kejadian.mp4)',
              onTap: () {
                setState(() => _attachedEvidence = 'rekaman_kejadian.mp4');
                Navigator.pop(context);
              },
            ),
            _EvidenceOption(
              icon: Icons.screenshot_rounded,
              label: 'Screenshot Chat (ss_bukti_chat.png)',
              onTap: () {
                setState(() => _attachedEvidence = 'ss_bukti_chat.png');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitReport() async {
    final desc = _descCtrl.text.trim();
    if (desc.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi deskripsi kejadian terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Centang persetujuan laporan terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _submitting = true);
    HapticFeedback.mediumImpact();

    final rawReport =
        'Nama:${_nameCtrl.text.trim().isEmpty ? "Anonim" : _nameCtrl.text.trim()}|'
        'Kelas:${_selectedKelas ?? "Anonim"}|'
        'Bukti:${_attachedEvidence ?? "-"}|'
        'Kronologi:$desc';

    final keyBytes = await _encryption.generateRandomKeyBytes();
    final encrypted = await _encryption.encryptText(rawReport, keyBytes);

    if (!mounted) return;
    setState(() => _submitting = false);

    final ticketId = 'SPK-${DateTime.now().millisecondsSinceEpoch % 100000}';
    widget.onReportSubmitted(ticketId);

    await showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFFE0F2FE),
                child: Icon(
                  Icons.lock_rounded,
                  color: AppTheme.accentBlue,
                  size: 30,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Laporan Terenkripsi!',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Tiket $ticketId berhasil diamankan dengan AES-256-GCM.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Ciphertext:\n${encrypted.ciphertext}',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A162E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _nameCtrl.clear();
                    _descCtrl.clear();
                    setState(() {
                      _selectedKelas = null;
                      _attachedEvidence = null;
                      _agreed = false;
                    });
                  },
                  child: const Text(
                    'OK',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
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
                const Expanded(
                  child: Text(
                    'Lapor Kasus',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xCC112A56),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x4460A5FA)),
              ),
              child: const Text(
                '🔒 Laporan Terenkripsi. Identitas dan ceritamu dilindungi sepenuhnya dan dijamin 100% aman. Jangan ragu untuk SpeakUp! Semua detail laporanmu dienkripsi dengan aman. Rahasiamu aman bersama kami.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: Color(0xFFE2E8F0),
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const _FieldLabel(icon: Icons.person_rounded, label: 'Nama Siswa'),
            const SizedBox(height: 6),
            _DarkInputBox(
              child: TextField(
                controller: _nameCtrl,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: const InputDecoration(
                  hintText: 'Masukkan nama kamu...',
                  hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const _FieldLabel(icon: Icons.groups_rounded, label: 'Kelas'),
            const SizedBox(height: 6),
            _DarkInputBox(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedKelas,
                    isExpanded: true,
                    dropdownColor: AppTheme.navyMid,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                    ),
                    hint: const Text(
                      'Pilih kelas...',
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
                    ),
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    items: _kelasList
                        .map(
                          (k) => DropdownMenuItem<String>(
                            value: k,
                            child: Text(k),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => _selectedKelas = val),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const _FieldLabel(
              icon: Icons.description_rounded,
              label: 'Deskripsi Kejadian',
            ),
            const SizedBox(height: 6),
            _DarkInputBox(
              child: TextField(
                controller: _descCtrl,
                maxLines: 4,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: const InputDecoration(
                  hintText: 'Ceritakan apa yang terjadi...',
                  hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 13.5),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(14),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const _FieldLabel(
              icon: Icons.photo_camera_rounded,
              label: 'Bukti Jika Ada',
            ),
            const SizedBox(height: 6),
            InteractiveScale(
              onTap: _pickEvidence,
              child: _DarkInputBox(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 18,
                    horizontal: 14,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _attachedEvidence == null
                            ? Icons.photo_camera_rounded
                            : Icons.check_circle_rounded,
                        color: _attachedEvidence == null
                            ? Colors.white
                            : AppTheme.skyBlue,
                        size: 28,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _attachedEvidence ?? 'Unggah Foto/Video',
                        style: TextStyle(
                          color: _attachedEvidence == null
                              ? const Color(0xFF94A3B8)
                              : Colors.white,
                          fontSize: 13,
                          fontWeight: _attachedEvidence == null
                              ? FontWeight.w500
                              : FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _agreed = !_agreed);
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    margin: const EdgeInsets.only(top: 2),
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _agreed
                          ? AppTheme.accentBlue
                          : const Color(0xFFD9E2EC),
                      border: Border.all(
                        color: _agreed ? Colors.white : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: _agreed
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 16,
                          )
                        : null,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Dengan Ini saya setuju melaporkan tindak kriminal di sekolah dan Laporanmu akan aman bersama kami.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: InteractiveScale(
                onTap: _submitting ? null : _submitReport,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 34,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFBAE6FD),
                        Color(0xFF60A5FA),
                        Color(0xFF2563EB),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x662589FF),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_submitting)
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: Colors.white,
                          ),
                        )
                      else
                        const Icon(
                          Icons.send_rounded,
                          color: Color(0xFF0F172A),
                          size: 18,
                        ),
                      const SizedBox(width: 8),
                      Text(
                        _submitting ? 'Mengenkripsi...' : 'Submit',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _DarkInputBox extends StatelessWidget {
  const _DarkInputBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.inputFill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x44CBD5E1)),
      ),
      child: child,
    );
  }
}

class _EvidenceOption extends StatelessWidget {
  const _EvidenceOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppTheme.skyBlue),
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
      onTap: onTap,
    );
  }
}
