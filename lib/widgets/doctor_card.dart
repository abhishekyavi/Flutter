import 'package:material_ui/material_ui.dart';

import '../models/doctor.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'initials_avatar.dart';
import 'rating_stars.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
    required this.doctor,
    required this.nextAvailable,
    required this.today,
    required this.onTap,
  });

  final Doctor doctor;
  final DateTime? nextAvailable;
  final DateTime today;
  final VoidCallback onTap;

  String _availabilityLabel(BuildContext context) {
    final next = nextAvailable;
    if (next == null) {
      return 'Fully booked';
    }
    final day =
        isSameDay(next, addDays(today, 1)) ? 'Tomorrow' : weekdayShort(next);
    return 'Next: $day, ${formatTime(context, next)}';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.soft,
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                DoctorAvatar(doctor: doctor, size: 64, hero: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${doctor.specialty.title} • ${doctor.experienceYears} yrs',
                        style: textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          RatingStars(rating: doctor.rating),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '${doctor.rating} (${doctor.reviewCount})',
                              style: textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Flexible(
                            child: _AvailabilityBadge(
                              label: _availabilityLabel(context),
                              available: nextAvailable != null,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            formatFee(doctor.fee),
                            style: textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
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
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge({required this.label, required this.available});

  final String label;
  final bool available;

  @override
  Widget build(BuildContext context) {
    final color = available ? AppColors.success : AppColors.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event_available_rounded, size: 13, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
