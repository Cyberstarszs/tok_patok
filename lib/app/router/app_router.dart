import 'package:go_router/go_router.dart';
import 'package:tok_patok/features/auth/presentation/onboarding_screen.dart';

import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/onboarding_page.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/register_page.dart';
import '../../features/auth/presentation/email_verification_page.dart';
import '../../features/auth/presentation/forgot_password_page.dart';
import '../../features/auth/presentation/congrats_page.dart';

import '../../features/home/presentation/home_page.dart';
import '../../features/menu/presentation/menu_detail_page.dart';
import '../../features/order/presentation/checkout_page.dart';
import '../../features/order/presentation/my_orders_page.dart';
import '../../features/order/presentation/tracking_page.dart';
import '../../features/order/presentation/order_status_page.dart';
import '../../features/order/presentation/review_page.dart';
import '../../features/order/presentation/review_thankyou_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (_, __) => const RegisterPage(),
      ),
      GoRoute(
        path: '/verify-email',
        builder: (_, __) => const EmailVerificationPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (_, __) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/congrats',
        builder: (_, __) => const CongratsPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: '/menu-detail/:id',
        builder: (_, state) => MenuDetailPage(
          menuId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/checkout',
        builder: (_, __) => const CheckoutPage(),
      ),
      GoRoute(
        path: '/orders',
        builder: (_, __) => const MyOrdersPage(),
      ),
      GoRoute(
        path: '/tracking',
        builder: (_, __) => const TrackingPage(),
      ),
      GoRoute(
        path: '/order-status',
        builder: (_, __) => const OrderStatusPage(),
      ),
      GoRoute(
        path: '/review',
        builder: (_, __) => const ReviewPage(),
      ),
      GoRoute(
        path: '/review-thankyou',
        builder: (_, __) => const ReviewThankyouPage(),
      ),
    ],
  );
}
