import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/features/account/presentation/pages/addresses_page.dart';
import 'package:zapas/features/account/presentation/pages/coupons_page.dart';
import 'package:zapas/features/account/presentation/pages/edit_profile_page.dart';
import 'package:zapas/features/account/presentation/pages/new_address_page.dart';
import 'package:zapas/features/account/presentation/pages/new_card_page.dart';
import 'package:zapas/features/account/presentation/pages/payment_methods_page.dart';
import 'package:zapas/features/account/presentation/pages/profile_page.dart';
import 'package:zapas/features/auth/presentation/pages/login_page.dart';
import 'package:zapas/features/cart/presentation/pages/cart_page.dart';
import 'package:zapas/features/catalog/presentation/pages/explore_page.dart';
import 'package:zapas/features/catalog/presentation/pages/home_page.dart';
import 'package:zapas/features/checkout/presentation/pages/checkout_page.dart';
import 'package:zapas/features/checkout/presentation/pages/order_confirmed_page.dart';
import 'package:zapas/features/favorites/presentation/pages/favorites_page.dart';
import 'package:zapas/features/notifications/presentation/pages/notifications_page.dart';
import 'package:zapas/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:zapas/features/onboarding/presentation/pages/splash_page.dart';
import 'package:zapas/features/orders/presentation/pages/order_tracking_page.dart';
import 'package:zapas/features/orders/presentation/pages/orders_list_page.dart';
import 'package:zapas/features/product/presentation/pages/product_detail_page.dart';
import 'package:zapas/features/product/presentation/pages/reviews_page.dart';

CustomTransitionPage<void> _zFadePage({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  final duration = context.motionDuration(ZDuration.screen);
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

GoRouter createAppRouter({String initialLocation = AppRoutes.splash}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const SplashPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const OnboardingPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const HomePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.explore,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const ExplorePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const FavoritesPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.bag,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const CartPage(),
        ),
      ),
      GoRoute(
        path: '/product/:id',
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: ProductDetailPage(productId: state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/product/:id/reviews',
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: ReviewsPage(productId: state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const CheckoutPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.orderConfirmed,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const OrderConfirmedPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.orders,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const OrdersListPage(),
        ),
      ),
      GoRoute(
        path: '/orders/:id/tracking',
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: OrderTrackingPage(orderId: state.pathParameters['id']),
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const ProfilePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const EditProfilePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.addresses,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const AddressesPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.newAddress,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const NewAddressPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.paymentMethods,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const PaymentMethodsPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.newCard,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const NewCardPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const NotificationsPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.coupons,
        pageBuilder: (context, state) => _zFadePage(
          context: context,
          state: state,
          child: const CouponsPage(),
        ),
      ),
    ],
  );
}
