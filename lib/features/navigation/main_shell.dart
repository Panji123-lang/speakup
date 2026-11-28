import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/silk_background.dart';
import '../counseling/safe_space_screen.dart';
import '../home/home_screen.dart';
import '../panic/panic_button_screen.dart';
import '../profile/profile_screen.dart';
import '../report/report_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  String _name = 'Ardi Pratama';
  String _kelas = 'XI TPM';
  String _email = 'Ardi71993@gmail.com';

  final List<String> _notifications = [
    'Selamat datang di SpeakUp! Semua laporanmu dilindungi enkripsi AES-256.',
    'Konselor Ruang Aman sedang aktif dan siap mendengarkan.',
  ];
  int _unreadCount = 1;

  void _goTo(int target) {
    if (target == _index) return;
    HapticFeedback.selectionClick();
    setState(() => _index = target);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onNavigateTab: _goTo,
        notifications: _notifications,
        unreadCount: _unreadCount,
        onNotificationsOpened: () => setState(() => _unreadCount = 0),
      ),
      ReportScreen(
        onBack: () => _goTo(0),
        onReportSubmitted: (ticketId) {
          setState(() {
            _notifications.insert(
              0,
              'Laporan $ticketId berhasil dienkripsi dan masuk antrean aman.',
            );
            _unreadCount += 1;
          });
        },
      ),
      SafeSpaceScreen(onBack: () => _goTo(0)),
      PanicButtonScreen(
        onBack: () => _goTo(0),
        onSignalSent: () {
          setState(() {
            _notifications.insert(
              0,
              'Sinyal SOS Panic Button terkirim ke tim keamanan sekolah.',
            );
            _unreadCount += 1;
          });
        },
      ),
      ProfileScreen(
        onBack: () => _goTo(0),
        name: _name,
        kelas: _kelas,
        email: _email,
        onUpdateProfile: (name, kelas, email) {
          setState(() {
            _name = name;
            _kelas = kelas;
            _email = email;
          });
        },
      ),
    ];

    return Scaffold(
      backgroundColor: AppTheme.navyDeep,
      body: SilkBackground(
        child: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: _index,
                children: screens,
              ),
            ),
            _SpeakUpBottomNav(
              currentIndex: _index,
              onSelect: _goTo,
            ),
          ],
        ),
      ),
    );
  }
}

class _SpeakUpBottomNav extends StatelessWidget {
  const _SpeakUpBottomNav({
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.offWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 14,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 8, 6, 8),
          child: Row(
            children: [
              _NavItem(
                label: 'Beranda',
                active: currentIndex == 0,
                icon: Icon(
                  currentIndex == 0 ? Icons.home_rounded : Icons.home_outlined,
                  size: 27,
                  color: currentIndex == 0
                      ? Colors.black
                      : const Color(0xFF64748B),
                ),
                onTap: () => onSelect(0),
              ),
              _NavItem(
                label: 'Laporan',
                active: currentIndex == 1,
                icon: Icon(
                  currentIndex == 1
                      ? Icons.campaign_rounded
                      : Icons.campaign_outlined,
                  size: 27,
                  color: currentIndex == 1
                      ? Colors.black
                      : const Color(0xFF64748B),
                ),
                onTap: () => onSelect(1),
              ),
              _NavItem(
                label: 'Ruang Aman',
                active: currentIndex == 2,
                icon: Icon(
                  currentIndex == 2
                      ? Icons.shield_rounded
                      : Icons.shield_outlined,
                  size: 26,
                  color: currentIndex == 2
                      ? Colors.black
                      : const Color(0xFF64748B),
                ),
                onTap: () => onSelect(2),
              ),
              _NavItem(
                label: 'Panic\nButton',
                active: currentIndex == 3,
                icon: GlossyRedDot(size: 24, active: currentIndex == 3),
                onTap: () => onSelect(3),
              ),
              _NavItem(
                label: 'Profile',
                active: currentIndex == 4,
                icon: Icon(
                  currentIndex == 4
                      ? Icons.account_circle_rounded
                      : Icons.account_circle_outlined,
                  size: 27,
                  color: currentIndex == 4
                      ? Colors.black
                      : const Color(0xFF475569),
                ),
                onTap: () => onSelect(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.active,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final bool active;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: active ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 140),
              child: icon,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                fontSize: 10.5,
                height: 1.05,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                color: active ? Colors.black : const Color(0xFF475569),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
