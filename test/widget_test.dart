import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:walletapp/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:walletapp/features/onboarding/presentation/views/splash_view.dart';
import 'package:walletapp/features/sign_in/presentation/views/sign_in_view.dart';
import 'package:walletapp/l10n/app_localizations.dart';

class _FakeAuthRepository implements AuthRepository {
  final bool loggedIn;
  final Object? error;

  const _FakeAuthRepository({this.loggedIn = false, this.error});

  @override
  Future<bool> isLoggedIn() async {
    if (error != null) throw error!;
    return loggedIn;
  }
}

class _PendingAuthRepository implements AuthRepository {
  final Completer<bool> completer = Completer<bool>();

  @override
  Future<bool> isLoggedIn() => completer.future;
}

OnboardingCubit _buildCubit(AuthRepository repository) {
  return OnboardingCubit(
    getCurrentUserUseCase: GetCurrentUserUseCase(repository),
  );
}

Widget _buildApp(Widget home) {
  return ScreenUtilPlusInit(
    designSize: const Size(390, 890),
    child: MaterialApp(
      locale: const Locale('ar'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

void _setPhoneSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 890);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  group('SplashView', () {
    testWidgets('shows only the primary background and white wallet', (
      tester,
    ) async {
      _setPhoneSurface(tester);
      final repository = _PendingAuthRepository();

      await tester.pumpWidget(
        _buildApp(SplashView(cubit: _buildCubit(repository))),
      );

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, primaryColor);
      expect(find.byType(SvgPicture), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byType(Text), findsNothing);

      repository.completer.complete(false);
      await tester.pumpAndSettle();
    });

    testWidgets('listener opens onboarding when signed out', (tester) async {
      _setPhoneSurface(tester);
      final cubit = _buildCubit(const _FakeAuthRepository(loggedIn: false));

      await tester.pumpWidget(_buildApp(SplashView(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingView), findsOneWidget);
      expect(find.text('كل مصاريفك في مكان واحد'), findsOneWidget);
    });

    testWidgets('listener opens the home screen when signed in', (
      tester,
    ) async {
      _setPhoneSurface(tester);
      final cubit = _buildCubit(const _FakeAuthRepository(loggedIn: true));

      await tester.pumpWidget(_buildApp(SplashView(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('أهلاً بيك في مصاريف'), findsOneWidget);
    });

    testWidgets('listener falls back to onboarding when auth check fails', (
      tester,
    ) async {
      _setPhoneSurface(tester);
      final cubit = _buildCubit(
        _FakeAuthRepository(error: Exception('network error')),
      );

      await tester.pumpWidget(_buildApp(SplashView(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingView), findsOneWidget);
    });
  });

  group('OnboardingView', () {
    testWidgets('moves through pages and finishes on sign in', (tester) async {
      _setPhoneSurface(tester);

      await tester.pumpWidget(_buildApp(const OnboardingView()));
      await tester.pumpAndSettle();

      expect(find.text('كل مصاريفك في مكان واحد'), findsOneWidget);

      await tester.tap(find.text('التالي'));
      await tester.pumpAndSettle();
      expect(find.text('اعرف فلوسك رايحة فين'), findsOneWidget);

      await tester.tap(find.text('التالي'));
      await tester.pumpAndSettle();
      expect(find.text('ابدأ رحلتك مع مصاريف'), findsOneWidget);

      await tester.tap(find.text('ابدأ الآن'));
      await tester.pumpAndSettle();

      expect(find.byType(SignInView), findsOneWidget);
    });

    testWidgets('skip opens the sign in screen', (tester) async {
      _setPhoneSurface(tester);

      await tester.pumpWidget(_buildApp(const OnboardingView()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('تخطي'));
      await tester.pumpAndSettle();

      expect(find.byType(SignInView), findsOneWidget);
    });
  });
}
