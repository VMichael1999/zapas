// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Zapas';

  @override
  String get splashWordmark => 'ZAPAS';

  @override
  String get splashSubtitle => 'CALZADO PREMIUM';

  @override
  String get skip => 'Saltar';

  @override
  String get next => 'Siguiente';

  @override
  String get start => 'Empezar';

  @override
  String get onbTitle1 => 'Todas las marcas,\nun solo lugar';

  @override
  String get onbDesc1 => 'Nike, adidas, Puma, New Balance y Jordan. Lo nuevo de cada una, el mismo día que sale.';

  @override
  String get onbTitle2 => 'Tu talla,\nsin adivinar';

  @override
  String get onbDesc2 => 'Guardamos tu número y te avisamos cuando vuelve el stock del modelo que querías.';

  @override
  String get onbTitle3 => 'Llega cuando\nte conviene';

  @override
  String get onbDesc3 => 'Estándar en tres días o exprés para mañana. Sigues la caja paso a paso desde la app.';

  @override
  String get signIn => 'Ingresar';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get welcomeBackTitle => 'Hola de nuevo';

  @override
  String get welcomeBackSubtitle => 'Tus favoritos y tus tallas te están esperando.';

  @override
  String get letsStartTitle => 'Empecemos';

  @override
  String get letsStartSubtitle => 'Crea tu cuenta y guarda tus tallas favoritas.';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get emailLabel => 'Correo';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get showPassword => 'Ver contraseña';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String forgotPasswordSent(String email) {
    return 'Te enviamos un enlace a $email';
  }

  @override
  String get appleLabel => 'Apple';

  @override
  String get googleLabel => 'Google';

  @override
  String signingInWith(String provider) {
    return 'Ingresando con $provider…';
  }

  @override
  String get enterAsGuest => 'Entrar como invitado';

  @override
  String welcomeUser(String name) {
    return 'Bienvenido, $name';
  }

  @override
  String get sessionClosed => 'Sesión cerrada';

  @override
  String get greeting => 'Buenas, corredor';

  @override
  String get profile => 'Perfil';

  @override
  String get search => 'Buscar';

  @override
  String get bag => 'Bolsa';

  @override
  String get heroTitle => 'Estrena la colección de verano';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get featured => 'Destacados';

  @override
  String get stores => 'Tiendas';

  @override
  String get popular => 'Populares';

  @override
  String get filter => 'Filtrar';

  @override
  String get favorite => 'Favorito';

  @override
  String get addToBag => 'Agregar a la bolsa';

  @override
  String get add => 'Agregar';

  @override
  String get back => 'Atrás';

  @override
  String get explore => 'Explorar';

  @override
  String get filters => 'Filtros';

  @override
  String get searchPlaceholder => 'Modelo, marca o uso';

  @override
  String modelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modelos',
      one: '1 modelo',
    );
    return '$_temp0';
  }

  @override
  String modelsCountInBrand(int count, String brand) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modelos en $brand',
      one: '1 modelo en $brand',
    );
    return '$_temp0';
  }

  @override
  String modelsCountByUsage(int count, String usage) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modelos de $usage',
      one: '1 modelo de $usage',
    );
    return '$_temp0';
  }

  @override
  String get emptySearchTitle => 'Nada con ese nombre';

  @override
  String get emptySearchDesc => 'Prueba con “running”, “urbana” o el nombre de una marca.';

  @override
  String get usage => 'Uso';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get seeResults => 'Ver resultados';

  @override
  String get close => 'Cerrar';

  @override
  String get usageAll => 'Todas';

  @override
  String get usageRunning => 'Running';

  @override
  String get usageUrban => 'Urbana';

  @override
  String get usageTrail => 'Trail';

  @override
  String get usageTraining => 'Training';

  @override
  String get sortRelevance => 'Relevancia';

  @override
  String get sortPriceAsc => 'Menor precio';

  @override
  String get sortPriceDesc => 'Mayor precio';

  @override
  String get sortRating => 'Mejor calificadas';

  @override
  String reviewsSummary(int count, String category) {
    return '· $count opiniones · $category';
  }

  @override
  String colorLabel(String color) {
    return 'Color: $color';
  }

  @override
  String get sizeLabel => 'Talla';

  @override
  String get sizeGuide => 'Guía de tallas';

  @override
  String get aboutModel => 'Sobre el modelo';

  @override
  String get shipping => 'Envío';

  @override
  String get shippingArrival => 'Llega en 3 a 5 días';

  @override
  String shippingStandardInfo(String cost, String threshold) {
    return 'Envío estándar $cost · gratis sobre $threshold';
  }

  @override
  String get chooseSizeTitle => 'Elige tu talla';

  @override
  String get viewFullDetail => 'Ver el detalle completo';

  @override
  String addedToBagToast(String name, int size) {
    return '$name, talla $size, en tu bolsa';
  }

  @override
  String savedToFavoritesToast(String name) {
    return '$name guardada en favoritos';
  }

  @override
  String removedFromFavoritesToast(String name) {
    return '$name salió de favoritos';
  }

  @override
  String get sizeGuideIntro => 'Mide tu pie descalzo, del talón al dedo más largo, al final del día.';

  @override
  String get sizeGuideColEu => 'EU';

  @override
  String get sizeGuideColLength => 'Largo';

  @override
  String get sizeGuideColUs => 'US';

  @override
  String sizeGuideCm(String cm) {
    return '$cm cm';
  }

  @override
  String get sizeGuideTip => 'Si estás entre dos tallas, sube media: los modelos de running calzan justos.';

  @override
  String get reviewsTitle => 'Opiniones';

  @override
  String reviewsCount(int count) {
    return '$count opiniones';
  }

  @override
  String get verifiedReviewsNote => 'Solo publican opiniones las cuentas con una compra verificada.';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String savedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guardadas',
      one: '1 guardada',
    );
    return '$_temp0';
  }

  @override
  String get emptyFavoritesTitle => 'Todavía no guardas nada';

  @override
  String get emptyFavoritesDesc => 'Toca el corazón en cualquier modelo y lo encuentras acá.';

  @override
  String get exploreModels => 'Explorar modelos';

  @override
  String get yourBagTitle => 'Tu bolsa';

  @override
  String get clearBagAction => 'Vaciar';

  @override
  String bagLineMeta(String brand, String color, int size) {
    return '$brand · $color · talla $size';
  }

  @override
  String get removeOne => 'Quitar uno';

  @override
  String get addOne => 'Agregar uno';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get free => 'Gratis';

  @override
  String get total => 'Total';

  @override
  String continueWithTotal(String total) {
    return 'Continuar · $total';
  }

  @override
  String get emptyBagTitle => 'Tu bolsa está vacía';

  @override
  String get emptyBagDesc => 'Elige un modelo, tu color y tu talla y vuelve acá.';

  @override
  String get seeModels => 'Ver modelos';

  @override
  String get clearBagDialogTitle => '¿Vaciar la bolsa?';

  @override
  String clearBagDialogDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se quitan los $count pares que tienes elegidos.',
      one: 'Se quita el par que tienes elegido.',
    );
    return '$_temp0';
  }

  @override
  String get clearBagConfirm => 'Vaciar la bolsa';

  @override
  String get bagClearedToast => 'Bolsa vacía';

  @override
  String get cancel => 'Cancelar';

  @override
  String get checkoutTitle => 'Pago';

  @override
  String get deliverTo => 'Entregar en';

  @override
  String get payWith => 'Pagar con';

  @override
  String get coupon => 'Cupón';

  @override
  String get couponCodeVerano => 'VERANO10';

  @override
  String get couponAppliedSubtitle => 'Aplicado: 10% menos';

  @override
  String get couponTapToApply => 'Toca para aplicar 10% de descuento';

  @override
  String get couponAppliedToast => 'Cupón VERANO10 aplicado';

  @override
  String get couponRemovedToast => 'Cupón quitado';

  @override
  String subtotalPairs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Subtotal ($count pares)',
      one: 'Subtotal (1 par)',
    );
    return '$_temp0';
  }

  @override
  String payAmount(String total) {
    return 'Pagar $total';
  }

  @override
  String orderConfirmedTitle(String id) {
    return 'Pedido $id confirmado';
  }

  @override
  String orderConfirmedDesc(String district, String shipping) {
    return 'Te avisamos cuando salga del almacén.\nLlega a $district por envío $shipping.';
  }

  @override
  String get trackMyOrder => 'Seguir mi pedido';

  @override
  String get backToHome => 'Volver al inicio';

  @override
  String orderTitle(String id) {
    return 'Pedido $id';
  }

  @override
  String get stageConfirmed => 'Confirmado';

  @override
  String get stagePacked => 'Empacado';

  @override
  String get stageOnTheWay => 'En camino';

  @override
  String get stageDelivered => 'Entregado';

  @override
  String get trackingHeadline0 => 'Preparando tu pedido';

  @override
  String get trackingHeadline1 => 'Empacado y listo';

  @override
  String get trackingHeadline2 => 'Rodando hacia ti';

  @override
  String get trackingHeadline3 => 'Entregado';

  @override
  String get trackingSub0 => 'Estamos separando tus pares en el almacén.';

  @override
  String get trackingSub1 => 'Tu caja está sellada, sale hoy mismo.';

  @override
  String get trackingSub2 => 'Nahuel lo lleva. Llega hoy entre 5 y 7 p.m.';

  @override
  String trackingSub3(String date) {
    return 'Entregado el $date. Que las disfrutes.';
  }

  @override
  String get courierName => 'Nahuel Quispe';

  @override
  String get courierDetails => 'Reparto · placa A4K-220';

  @override
  String get whatsComing => 'Lo que viene';

  @override
  String orderLineMeta(int size, String color, int qty) {
    return 'Talla $size · $color · ×$qty';
  }

  @override
  String get addressLabel => 'Dirección';

  @override
  String get totalPaid => 'Total pagado';

  @override
  String get myOrdersTitle => 'Mis pedidos';

  @override
  String get inProgress => 'En curso';

  @override
  String orderCardMeta(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date · $count pares',
      one: '$date · 1 par',
    );
    return '$_temp0';
  }

  @override
  String get edit => 'Editar';

  @override
  String get purchasesSection => 'Compras';

  @override
  String get preferencesSection => 'Preferencias';

  @override
  String get addressesTitle => 'Direcciones';

  @override
  String get paymentMethodsTitle => 'Métodos de pago';

  @override
  String get mySize => 'Mi talla';

  @override
  String mySizeValue(int size) {
    return '$size EU';
  }

  @override
  String get notificationsTitle => 'Avisos';

  @override
  String newCountTag(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevos',
      one: '1 nuevo',
      zero: 'Al día',
    );
    return '$_temp0';
  }

  @override
  String get couponsTitle => 'Cupones';

  @override
  String activeCouponsTag(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activos',
      one: '1 activo',
    );
    return '$_temp0';
  }

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get logoutConfirmTitle => '¿Cerrar sesión?';

  @override
  String get logoutConfirmDesc => 'Vas a volver a la pantalla de ingreso. Tus favoritos quedan guardados en tu cuenta.';

  @override
  String get editProfileTitle => 'Editar perfil';

  @override
  String get changePhoto => 'Cambiar foto';

  @override
  String get changePhotoPendingToast => 'Cambiar foto: pendiente en el prototipo';

  @override
  String get phoneLabel => 'Teléfono';

  @override
  String get sizeEuLabel => 'Talla EU';

  @override
  String get widthLabel => 'Ancho';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get profileUpdatedToast => 'Perfil actualizado';

  @override
  String get defaultSuffix => ' · predeterminada';

  @override
  String get defaultMascSuffix => ' · predeterminado';

  @override
  String get tapAddressDefaultHint => 'Toca una dirección para dejarla como predeterminada.';

  @override
  String get prototypeDemoDataHint => 'Prototipo: los datos son de demostración.';

  @override
  String get newAddressTitle => 'Nueva dirección';

  @override
  String get addressNameLabel => 'Nombre de la dirección';

  @override
  String get streetNumberLabel => 'Calle y número';

  @override
  String get aptInteriorLabel => 'Dpto. / interior';

  @override
  String get districtLabel => 'Distrito';

  @override
  String get referenceLabel => 'Referencia';

  @override
  String get setAsDefaultTitle => 'Dejarla como predeterminada';

  @override
  String get setAsDefaultDesc => 'Se usará en tus próximos pedidos';

  @override
  String get saveAddress => 'Guardar dirección';

  @override
  String get addressSavedToast => 'Dirección guardada';

  @override
  String get newCardTitle => 'Nueva tarjeta';

  @override
  String get cardNumberLabel => 'Número de la tarjeta';

  @override
  String get cardHolderLabel => 'Titular';

  @override
  String get cardExpiryLabel => 'Vence';

  @override
  String get cardCvvLabel => 'CVV';

  @override
  String get saveCard => 'Guardar tarjeta';

  @override
  String get cardSavedToast => 'Tarjeta guardada';

  @override
  String get cardPrototypeHint => 'Prototipo: no se envía ni se almacena ningún dato real.';

  @override
  String get markAllRead => 'Marcar leídos';

  @override
  String get notificationsMarkedReadToast => 'Avisos marcados como leídos';

  @override
  String get useCoupon => 'Usar';

  @override
  String get usedCoupon => 'Usado';

  @override
  String couponReadyToast(String code) {
    return 'Cupón $code listo para tu próximo pedido';
  }

  @override
  String get couponsNote => 'Un cupón por pedido. Se aplica al final, en la pantalla de pago.';

  @override
  String discountOff(int percent) {
    return '-$percent%';
  }

  @override
  String brandAndCategory(String brand, String category) {
    return '$brand · $category';
  }

  @override
  String brandAndColor(String brand, String color) {
    return '$brand · $color';
  }

  @override
  String couponMeta(String title, String subtitle) {
    return '$title · $subtitle';
  }

  @override
  String discountNegative(String amount) {
    return '−$amount';
  }

  @override
  String cardPreviewMask(String last4) {
    return '•••• •••• •••• $last4';
  }

  @override
  String cardPreviewFooter(String holder, String expiry) {
    return '$holder · $expiry';
  }
}
