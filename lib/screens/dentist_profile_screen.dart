import 'package:material_ui/material_ui.dart';

import '../config/branding_scope.dart';
import '../data/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_action_bar.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/gradient_header.dart';
import '../widgets/initials_avatar.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import 'booking_screen.dart';

// The dentist's profile: credentials, hours, smile gallery and reviews.
class DentistProfileScreen extends StatelessWidget {
  const DentistProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final branding = BrandingScope.of(context);
    final dentist = branding.dentist;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GradientHeader(
              title: 'Your dentist',
              child: Column(
                children: [
                  DoctorAvatar(
                    doctor: dentist,
                    size: 96,
                    hero: true,
                    borderColor: Colors.white,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    dentist.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    dentist.credentials,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        HeaderStat(
                          icon: Icons.workspace_premium_outlined,
                          value: '${dentist.experienceYears} yrs',
                          label: 'Experience',
                        ),
                        if (dentist.rating case final rating?) ...[
                          const SizedBox(width: 10),
                          HeaderStat(
                            icon: Icons.star_rounded,
                            value: '$rating',
                            label: '${dentist.reviewCount ?? 0} reviews',
                          ),
                        ],
                        if (dentist.patientsTreated case final treated?) ...[
                          const SizedBox(width: 10),
                          HeaderStat(
                            icon: Icons.sentiment_very_satisfied_rounded,
                            value: treated,
                            label: 'Smiles',
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ResponsiveCenter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SectionHeader(title: 'About'),
                    Text(dentist.bio, style: textTheme.bodyMedium),
                    const SectionHeader(title: 'Qualifications'),
                    for (final qualification in dentist.qualifications)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.verified_rounded,
                              size: 18,
                              color: AppColors.aqua,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                qualification,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SectionHeader(title: 'Languages'),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final language in dentist.languages)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              language,
                              style: TextStyle(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SectionHeader(title: 'Clinic hours'),
                    _Card(
                      child: Column(
                        children: [
                          for (final (days, hours) in branding.clinicHours)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      days,
                                      style: textTheme.bodyMedium,
                                    ),
                                  ),
                                  Text(
                                    hours,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: hours == 'Closed'
                                          ? Theme.of(context)
                                              .colorScheme
                                              .secondary
                                          : AppColors.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const Divider(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  branding.address,
                                  style: textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SectionHeader(title: 'Smile gallery'),
                    SizedBox(
                      height: 150,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: smileGallery.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final item = smileGallery[index];
                          return _GalleryCard(
                            title: item.title,
                            subtitle: item.subtitle,
                            icon: item.icon,
                          );
                        },
                      ),
                    ),
                    if (branding.testimonials.isNotEmpty)
                      const SectionHeader(title: 'What patients say'),
                    for (final testimonial in branding.testimonials)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _Card(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.format_quote_rounded,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      testimonial.text,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '— ${testimonial.name}',
                                      style: textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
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
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        label: 'Book a Visit',
        icon: Icons.event_available_rounded,
        onPressed: () => Navigator.of(context).push(
          fadeSlideRoute(BookingScreen(
            service: BrandingScope.of(context).services.first,
          )),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              children: [
                _GalleryPanel(label: 'Before', icon: icon, bright: false),
                const SizedBox(width: 6),
                _GalleryPanel(label: 'After', icon: icon, bright: true),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            subtitle,
            style:
                const TextStyle(fontSize: 11, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _GalleryPanel extends StatelessWidget {
  const _GalleryPanel({
    required this.label,
    required this.icon,
    required this.bright,
  });

  final String label;
  final IconData icon;
  final bool bright;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          gradient: bright
              ? BrandingScope.of(context).heroGradient
              : const LinearGradient(
                  colors: [Color(0xFFD9D4C7), Color(0xFFBDB6A6)],
                ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          children: [
            Center(child: Icon(icon, color: Colors.white, size: 28)),
            Positioned(
              left: 6,
              top: 6,
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
