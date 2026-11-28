import 'package:flutter/material.dart';
import '../../core/config/supabase_config.dart';
import '../../core/theme/app_theme.dart';
import '../report/report_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _panicArmed = false;

  void _openReportSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const ReportSheet(),
    );
  }

  void _triggerPanicDemo() {
    setState(() => _panicArmed = !_panicArmed);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _panicArmed
              ? 'Mode SOS Aktif (Simulasi V1 - siap hubungkan ke Smartwatch V2)'
              : 'Mode SOS Dimatikan',
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _panicArmed ? AppTheme.alertRed : AppTheme.textDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final backendStatus = SupabaseConfig.isConfigured
        ? 'Supabase Terhubung'
        : 'Mode Offline / UI Test';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SpeakUp!',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.4),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.softBlue,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user_rounded,
                      size: 14,
                      color: AppTheme.primaryBlue,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Anonim',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x33FFFFFF),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    'AES-256-GCM • $backendStatus',
                    style: const TextStyle(
                      color: AppTheme.surfaceWhite,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Ruang Aman Tanpa Identitas.',
                  style: TextStyle(
                    color: AppTheme.surfaceWhite,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Laporkan perundungan dengan enkripsi sisi klien atau terhubung langsung ke konselor.',
                  style: TextStyle(
                    color: Color(0xFFDBEAFE),
                    fontSize: 13.5,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _ActionCard(
            icon: Icons.shield_outlined,
            iconBg: AppTheme.softBlue,
            iconColor: AppTheme.primaryBlue,
            title: 'Buat Laporan Terenkripsi',
            subtitle: 'Kirim kronologi secara anonim dengan kunci AES-256.',
            onTap: _openReportSheet,
          ),
          const SizedBox(height: 12),
          _ActionCard(
            icon: Icons.forum_outlined,
            iconBg: AppTheme.softBlue,
            iconColor: AppTheme.primaryBlue,
            title: 'Safe-Space Counseling',
            subtitle: 'Ruang obrolan real-time bersama konselor (segera via Supabase).',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tahap berikutnya: koneksikan Supabase Realtime.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _panicArmed ? AppTheme.alertRed : AppTheme.softRed,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _panicArmed
                    ? AppTheme.alertRed
                    : const Color(0xFFFECACA),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _panicArmed
                        ? const Color(0x33FFFFFF)
                        : AppTheme.alertRed,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emergency_share_rounded,
                    color: AppTheme.surfaceWhite,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _panicArmed ? 'SOS DARURAT AKTIF' : 'Panic Button (V1)',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: _panicArmed
                              ? AppTheme.surfaceWhite
                              : AppTheme.alertRed,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tahan tombol untuk uji sinyal darurat cepat.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: _panicArmed
                              ? const Color(0xFFFEE2E2)
                              : AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onLongPress: _triggerPanicDemo,
                  onTap: _triggerPanicDemo,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: _panicArmed
                          ? AppTheme.surfaceWhite
                          : AppTheme.alertRed,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _panicArmed ? 'STOP' : 'SOS',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: _panicArmed
                            ? AppTheme.alertRed
                            : AppTheme.surfaceWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.surfaceWhite,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.borderLight),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppTheme.textMuted,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
