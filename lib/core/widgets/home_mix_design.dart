import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../app/theme/app_colors.dart';

class HomeMixTypography extends StatelessWidget {
  const HomeMixTypography({required this.child, super.key});

  static const fontFamily = 'BeVietnamPro';
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        textTheme: theme.textTheme.apply(fontFamily: fontFamily),
        primaryTextTheme: theme.primaryTextTheme.apply(fontFamily: fontFamily),
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(fontFamily: fontFamily),
        child: child,
      ),
    );
  }
}

class HomeMixWordmark extends StatelessWidget {
  const HomeMixWordmark({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 135,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text.rich(
          const TextSpan(
            children: [
              TextSpan(
                text: 'Home',
                style: TextStyle(color: AppColors.navy),
              ),
              TextSpan(
                text: 'Mix',
                style: TextStyle(color: AppColors.coral),
              ),
            ],
          ),
          style: const TextStyle(
            fontFamily: 'BowlbyOne',
            fontSize: 24,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}

class HomeMixAssetIcon extends StatelessWidget {
  const HomeMixAssetIcon(this.name, {super.key});

  final String name;

  @override
  Widget build(BuildContext context) {
    final size = switch (name) {
      'clock' => 12.0,
      'search' => 18.0,
      'heart_outline' => 19.0,
      'arrow_navy' => 20.0,
      'back' => 24.0,
      'spark' => 25.0,
      _ => 22.0,
    };
    return SvgPicture.asset(
      'assets/images/figma/$name.svg',
      width: size,
      height: size,
      excludeFromSemantics: true,
    );
  }
}

InputDecoration homeMixSearchDecoration(String hint, {Widget? suffixIcon}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide.none,
  );
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.designMuted, fontSize: 14),
    filled: true,
    fillColor: AppColors.searchSurface,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    prefixIcon: const Padding(
      padding: EdgeInsets.only(left: 16, right: 12),
      child: Center(widthFactor: 1, child: HomeMixAssetIcon('search')),
    ),
    prefixIconConstraints: const BoxConstraints(minWidth: 46, minHeight: 48),
    suffixIcon: suffixIcon,
    border: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: const BorderSide(color: AppColors.coral),
    ),
  );
}

class HomeMixPrimaryButton extends StatelessWidget {
  const HomeMixPrimaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        minimumSize: const Size.fromHeight(56),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontFamily: HomeMixTypography.fontFamily,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      child: isLoading
          ? const SizedBox.square(
              dimension: 21,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Row(
              children: [
                Expanded(child: Text(label)),
                const HomeMixAssetIcon('arrow_white'),
              ],
            ),
    );
  }
}
