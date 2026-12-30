import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/features/onboarding/presentation/widgets/onboarding_page.dart';
import 'package:walletapp/features/sign_in/presentation/views/sign_in_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  static const List<OnboardingPageData> _pages = [
    OnboardingPageData(
      icon: Icons.account_balance_wallet_rounded,
      badgeIcon: Icons.trending_up_rounded,
      badgeText: 'تتبع مصاريفك',
      title: 'كل مصاريفك في مكان واحد',
      description:
          'سجّل دخلك ومصروفاتك بسهولة، وتابع كل قرش بيطلع منك أول بأول.',
    ),
    OnboardingPageData(
      icon: Icons.pie_chart_rounded,
      badgeIcon: Icons.savings_rounded,
      badgeText: 'خطط بذكاء',
      title: 'اعرف فلوسك رايحة فين',
      description:
          'تقارير واضحة بتوريك أكتر الحاجات اللي بتصرف عليها، عشان تاخد قرارات أحسن.',
    ),
    OnboardingPageData(
      icon: Icons.rocket_launch_rounded,
      badgeIcon: Icons.lock_rounded,
      badgeText: 'بياناتك في أمان',
      title: 'ابدأ رحلتك مع مصاريف',
      description: 'ابدأ دلوقتي وخلي إدارة فلوسك أبسط وأذكى، على كل أجهزتك.',
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNextPage() {
    if (_isLastPage) {
      _finishOnboarding();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  void _finishOnboarding() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const SignInView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: scaffoldBackgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AnimatedOpacity(
                      opacity: _isLastPage ? 0 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: TextButton(
                        onPressed: _isLastPage ? null : _finishOnboarding,
                        child: CommonTextWidget(
                          'تخطي',
                          size: 14.sp,
                          weight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    return OnboardingPage(data: _pages[index]);
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(24.w, 4.h, 24.w, 24.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (index) {
                        final isActive = index == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                          margin: EdgeInsets.symmetric(horizontal: 4.w),
                          width: isActive ? 28.w : 8.w,
                          height: 8.r,
                          decoration: BoxDecoration(
                            color: isActive
                                ? primaryColor
                                : primaryColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 24.h),
                    CustomFilledButton(
                      onPressed: _goToNextPage,
                      color: primaryColor,
                      width: double.infinity,
                      height: 54.h,
                      widget: CommonTextWidget(
                        _isLastPage ? 'ابدأ الآن' : 'التالي',
                        size: 16.sp,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
