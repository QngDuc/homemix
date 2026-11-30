import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/widgets/home_mix_design.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeMixTypography(
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: SafeArea(
          minimum: const EdgeInsets.only(bottom: 24),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final top = (constraints.maxHeight * .11).clamp(40.0, 92.0);
              final artworkHeight = (constraints.maxHeight * .42).clamp(
                184.0,
                350.0,
              );
              return SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 393,
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(24, top, 24, 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _WelcomeHeader(),
                          Padding(
                            padding: const EdgeInsets.only(top: 24, bottom: 12),
                            child: Image.asset(
                              'assets/images/onboarding_cocktail.png',
                              height: artworkHeight,
                              fit: BoxFit.contain,
                              semanticLabel:
                                  'Ly đồ uống trang trí cam và bạc hà',
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const _ProgressDots(),
                              const SizedBox(height: 20),
                              HomeMixPrimaryButton(
                                label: 'Bắt đầu',
                                onPressed: () => context.go('/login'),
                              ),
                              const SizedBox(height: 12),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  'Nhà bạn. Nguyên liệu của bạn. Niềm vui của bạn.',
                                  style: TextStyle(
                                    color: AppColors.designMuted,
                                    fontSize: 11,
                                    height: 1.5,
                                  ),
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
            },
          ),
        ),
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PHA MỘT CHÚT. VUI THÊM NHIỀU.',
          style: TextStyle(
            color: Color(0xFFA94A60),
            fontSize: 11,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Tự tay pha',
          style: TextStyle(
            color: AppColors.navy,
            fontSize: 34,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Đồ uống',
          style: TextStyle(
            color: AppColors.coral,
            fontFamily: 'WindSong',
            fontSize: 40,
            fontWeight: FontWeight.w500,
            height: 1.3,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Khám phá công thức dễ làm và tự tay\n'
          'pha đồ uống ngon ngay tại nhà.',
          style: TextStyle(
            color: AppColors.designMuted,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _ProgressDots extends StatelessWidget {
  const _ProgressDots();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ProgressDot(width: 24, color: AppColors.coral),
        SizedBox(width: 6),
        _ProgressDot(width: 8, color: Color(0xFFE8DAD0)),
        SizedBox(width: 6),
        _ProgressDot(width: 8, color: Color(0xFFE8DAD0)),
      ],
    );
  }
}

class _ProgressDot extends StatelessWidget {
  const _ProgressDot({required this.width, required this.color});

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 6,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
