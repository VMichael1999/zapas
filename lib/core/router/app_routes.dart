abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String favorites = '/favorites';
  static const String bag = '/bag';
  static const String checkout = '/checkout';
  static const String orderConfirmed = '/order-confirmed';
  static const String orders = '/orders';
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String addresses = '/profile/addresses';
  static const String newAddress = '/profile/addresses/new';
  static const String paymentMethods = '/profile/payments';
  static const String newCard = '/profile/payments/new';
  static const String notifications = '/notifications';
  static const String coupons = '/coupons';

  static String productDetail(String id) => '/product/$id';
  static String productReviews(String id) => '/product/$id/reviews';
  static String orderTracking(String id) => '/orders/$id/tracking';
}
