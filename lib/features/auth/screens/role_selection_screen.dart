// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Pilih Peran Akun - desain 04-pilih-peran.html, CRUD: -.
// Muncul setelah Login. Mahasiswa lanjut ke route Biodata (layar Fabian;
// sementara diarahkan ke AppShell di lib/main.dart),
// Ahli Gizi keluar sesi lalu ke Login Ahli Gizi (layar Fairuz).
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/app_routes.dart';
import '../../../core/design_tokens.dart';
import '../providers/auth_provider.dart';
import '../theme/auth_theme.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/brand_logo.dart';
import '../widgets/loading_button.dart';

enum AccountRole { mahasiswa, ahliGizi }

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  AccountRole _selected = AccountRole.mahasiswa;
  late AuthProvider _auth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _auth = context.read<AuthProvider>();
  }

  Future<void> _continue() async {
    if (_selected == AccountRole.mahasiswa) {
      // Layar auth dibuang dari tumpukan: tombol kembali tidak balik ke Masuk.
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.biodata, (route) => false);
      return;
    }
    // Akun mahasiswa tidak dipakai untuk masuk sebagai ahli gizi.
    await _auth.logout();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.loginAhliGizi);
  }

  @override
  Widget build(BuildContext context) => AuthTheme(builder: _buildScreen);

  Widget _buildScreen(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isMahasiswa = _selected == AccountRole.mahasiswa;
    final isLoading = context.watch<AuthProvider>().isLoading;

    return PopScope(
      // Kembali ke halaman Masuk berarti keluar dari akun yang baru dipakai.
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _auth.logout();
      },
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              const Center(child: BrandLogo.large()),
              const SizedBox(height: 8),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: colors.tertiary, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Kampus Sehat ITS',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: Text(
                    'Aplikasi pemantauan & konsultasi gizi mahasiswa ITS',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('Pilih peran akun', style: textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                'Pilih jenis akunmu untuk mendapatkan pengalaman nutrisi kampus yang dipersonalisasi.',
                style: textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              _RoleCard(
                selected: isMahasiswa,
                icon: Icons.school_outlined,
                title: 'Mahasiswa ITS',
                badge: 'Pengguna utama',
                badgeColor: NutriCareColors.wheat,
                badgeTextColor: colors.onSurface,
                description: const [
                  TextSpan(text: 'Catat asupan makan harian ('),
                  TextSpan(text: 'Food Diary', style: TextStyle(fontWeight: FontWeight.w500)),
                  TextSpan(text: '), cek rekomendasi gizi kantin ITS ('),
                  TextSpan(text: 'NutriPlate', style: TextStyle(fontWeight: FontWeight.w500)),
                  TextSpan(text: '), dan reservasi gratis konsultasi ahli gizi kampus.'),
                ],
                features: const [
                  (Icons.restaurant_outlined, 'Kantin Terintegrasi'),
                  (Icons.headset_mic_outlined, 'Konseling Mandiri'),
                ],
                featureIconColor: colors.tertiary,
                onTap: () => setState(() => _selected = AccountRole.mahasiswa),
              ),
              const SizedBox(height: 16),
              _RoleCard(
                selected: !isMahasiswa,
                icon: Icons.medical_services_outlined,
                title: 'Ahli Gizi mitra',
                badge: 'Sp.GK / S.Gz',
                badgeColor: colors.surfaceContainerLow,
                badgeTextColor: colors.onSurfaceVariant,
                description: const [
                  TextSpan(
                    text: 'Khusus tenaga medis & profesional gizi berlisensi. Kelola jadwal '
                        'konsultasi, pantau riwayat makan mahasiswa, dan terbitkan rekomendasi '
                        'menu klinis.',
                  ),
                ],
                features: const [
                  (Icons.assignment_outlined, 'Rekam Medis Gizi'),
                  (Icons.calendar_today_outlined, 'Slot Konsultasi'),
                ],
                featureIconColor: colors.primary,
                onTap: () => setState(() => _selected = AccountRole.ahliGizi),
              ),
              const SizedBox(height: 24),
              const _CampusNote(),
              const SizedBox(height: 24),
              LoadingButton(
                label: isMahasiswa ? 'Masuk sebagai mahasiswa' : 'Masuk sebagai Ahli Gizi',
                icon: Icons.arrow_forward,
                isLoading: isLoading,
                onPressed: _continue,
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () => showAuthMessage(
                    context,
                    'Layanan bantuan akun belum tersedia di aplikasi.',
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.help_outline, size: 18, color: colors.onSurfaceVariant),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: isMahasiswa
                                    ? 'Butuh bantuan akun kampus? '
                                    : 'Butuh bantuan? ',
                                style: TextStyle(color: colors.onSurfaceVariant),
                              ),
                              const TextSpan(
                                text: 'Hubungi bantuan',
                                style: TextStyle(decoration: TextDecoration.underline),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.selected,
    required this.icon,
    required this.title,
    required this.badge,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.description,
    required this.features,
    required this.featureIconColor,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String badge;
  final Color badgeColor;
  final Color badgeTextColor;
  final List<InlineSpan> description;
  final List<(IconData, String)> features;
  final Color featureIconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: Material(
        color: colors.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: selected ? colors.tertiary : Colors.transparent, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(icon, size: 24, color: colors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: badgeColor,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              badge.toUpperCase(),
                              style: textTheme.labelSmall?.copyWith(color: badgeTextColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _RadioDot(selected: selected),
                  ],
                ),
                const SizedBox(height: 8),
                Text.rich(
                  TextSpan(children: description),
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (featureIcon, label) in features)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(featureIcon, size: 14, color: featureIconColor),
                            const SizedBox(width: 4),
                            Text(
                              label,
                              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: selected ? colors.tertiary : colors.surfaceContainerLow,
        shape: BoxShape.circle,
      ),
      child: selected
          ? Icon(Icons.check, size: 18, color: colors.onTertiary)
          : Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: colors.outlineVariant, shape: BoxShape.circle),
              ),
            ),
    );
  }
}

class _CampusNote extends StatelessWidget {
  const _CampusNote();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NutriCareColors.surfaceWarm,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 22, color: NutriCareColors.warning),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Catatan kampus',
                  style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  'Akun pengelola stand kantin dan administrator dikelola terpusat oleh '
                  'DPKK / SIM Kampus ITS (tidak perlu registrasi mandiri).',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurface,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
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
// -----------------------------------------------------------------------------
