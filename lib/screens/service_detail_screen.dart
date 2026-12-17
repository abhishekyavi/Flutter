import 'package:material_ui/material_ui.dart';

import '../models/dental_service.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/bottom_action_bar.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/service_card.dart';
import '../widgets/service_icon.dart';
import 'booking_screen.dart';

// Details for one treatment, with a button to book it.
class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key, required this.service});

  final DentalService service;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final color = service.category.color;
    return Scaffold(
      appBar: AppBar(title: Text(service.category.label)),
      body: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Column(
                    children: [
                      ServiceIcon(service: service, size: 88, hero: true),
                      const SizedBox(height: 14),
                      Text(
                        service.name,
                        textAlign: TextAlign.center,
                        style: textTheme.headlineSmall,
                      ),
                      if (service.popular) ...[
                        const SizedBox(height: 6),
                        const PopularTag(),
                      ],
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _InfoPill(
                            icon: Icons.schedule_rounded,
                            label: 'Duration',
                            value: service.durationLabel,
                            color: color,
                          ),
                          const SizedBox(width: 10),
                          _InfoPill(
                            icon: Icons.payments_outlined,
                            label: service.consultationOnly
                                ? 'Consultation'
                                : 'Visit from',
                            value: formatFee(service.price),
                            color: color,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SectionHeader(title: 'What it involves'),
                Text(service.description, style: textTheme.bodyMedium),
                const SectionHeader(title: 'What to expect'),
                for (final (index, step) in service.steps.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            step,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SectionHeader(title: 'Indicative price'),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service.priceRange,
                              style: textTheme.titleMedium?.copyWith(
                                color: colorScheme.primary,
                              ),
                            ),
                            Text(
                              service.consultationOnly
                                  ? 'Treatment cost is discussed at your '
                                      'consultation.'
                                  : 'Final cost is confirmed after your '
                                      'check-up.',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SectionHeader(title: 'FAQs'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: AppColors.border),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (final faq in service.faqs)
                        ExpansionTile(
                          shape: const Border(),
                          collapsedShape: const Border(),
                          iconColor: colorScheme.primary,
                          title:
                              Text(faq.question, style: textTheme.titleSmall),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            14,
                          ),
                          expandedAlignment: Alignment.centerLeft,
                          children: [
                            Text(faq.answer, style: textTheme.bodyMedium),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        label: 'Book this service',
        icon: Icons.event_available_rounded,
        onPressed: () => Navigator.of(context).push(
          fadeSlideRoute(BookingScreen(service: service)),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
