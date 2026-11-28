import 'package:flutter/material.dart';
import '../../core/security/encryption_service.dart';
import '../../core/theme/app_theme.dart';

class ReportSheet extends StatefulWidget {
  const ReportSheet({super.key});

  @override
  State<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<ReportSheet> {
  final TextEditingController _controller = TextEditingController();
  final EncryptionService _encryption = EncryptionService();

  Map<String, String>? _encryptedPreview;
  bool _isEncrypting = false;

  Future<void> _encryptReport() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() => _isEncrypting = true);

    final keyBytes = await _encryption.generateRandomKeyBytes();
    final encrypted = await _encryption.encryptText(text, keyBytes);

    if (!mounted) return;
    setState(() {
      _encryptedPreview = encrypted;
      _isEncrypting = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.borderLight,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Laporan Anonim Terenkripsi',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Teks dienkripsi lokal dengan AES-256-GCM sebelum dikirim ke server.',
            style: TextStyle(fontSize: 13, color: AppTheme.textMuted),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Ceritakan kejadian dengan aman tanpa nama asli...',
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: _isEncrypting ? null : _encryptReport,
            icon: const Icon(Icons.lock_outline_rounded, size: 18),
            label: Text(
              _isEncrypting ? 'Mengenkripsi...' : 'Uji Enkripsi AES-256',
            ),
          ),
          if (_encryptedPreview != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.softBlue,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Payload Siap Kirim (Ciphertext):',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Nonce: ${_encryptedPreview!['nonce']}\n'
                    'Data: ${_encryptedPreview!['ciphertext']}',
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontFamily: 'monospace',
                      color: AppTheme.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
