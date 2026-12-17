import 'package:material_ui/material_ui.dart';

import '../models/doctor.dart';

/// A circular avatar with initials on a soft gradient.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.size = 48,
    this.borderColor,
  });

  final String initials;
  final Color color;
  final double size;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.75), color],
        ),
        border: borderColor == null
            ? null
            : Border.all(color: borderColor!, width: size * 0.04),
      ),
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: size * 0.36,
        ),
      ),
    );
  }
}

/// The dentist's avatar; with [hero] it animates between home and profile.
class DoctorAvatar extends StatelessWidget {
  const DoctorAvatar({
    super.key,
    required this.doctor,
    this.size = 56,
    this.hero = false,
    this.borderColor,
  });

  final Doctor doctor;
  final double size;
  final bool hero;
  final Color? borderColor;

  static const heroTag = 'dentist-avatar';

  @override
  Widget build(BuildContext context) {
    final photo = doctor.photoAsset;
    final Widget avatar = photo == null
        ? InitialsAvatar(
            initials: doctor.initials,
            color: Theme.of(context).colorScheme.primary,
            size: size,
            borderColor: borderColor,
          )
        : Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage(photo),
                fit: BoxFit.cover,
              ),
              border: borderColor == null
                  ? null
                  : Border.all(color: borderColor!, width: size * 0.04),
            ),
          );
    // The Material keeps text styled while the Hero flies in the overlay.
    return hero
        ? Hero(
            tag: heroTag,
            child: Material(type: MaterialType.transparency, child: avatar),
          )
        : avatar;
  }
}
