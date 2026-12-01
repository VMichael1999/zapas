import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('es')
  ];

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'Zapas'**
  String get appName;

  /// No description provided for @splashWordmark.
  ///
  /// In es, this message translates to:
  /// **'ZAPAS'**
  String get splashWordmark;

  /// No description provided for @splashSubtitle.
  ///
  /// In es, this message translates to:
  /// **'CALZADO PREMIUM'**
  String get splashSubtitle;

  /// No description provided for @skip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @start.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get start;

  /// No description provided for @onbTitle1.
  ///
  /// In es, this message translates to:
  /// **'Todas las marcas,\nun solo lugar'**
  String get onbTitle1;

  /// No description provided for @onbDesc1.
  ///
  /// In es, this message translates to:
  /// **'Nike, adidas, Puma, New Balance y Jordan. Lo nuevo de cada una, el mismo día que sale.'**
  String get onbDesc1;

  /// No description provided for @onbTitle2.
  ///
  /// In es, this message translates to:
  /// **'Tu talla,\nsin adivinar'**
  String get onbTitle2;

  /// No description provided for @onbDesc2.
  ///
  /// In es, this message translates to:
  /// **'Guardamos tu número y te avisamos cuando vuelve el stock del modelo que querías.'**
  String get onbDesc2;

  /// No description provided for @onbTitle3.
  ///
  /// In es, this message translates to:
  /// **'Llega cuando\nte conviene'**
  String get onbTitle3;

  /// No description provided for @onbDesc3.
  ///
  /// In es, this message translates to:
  /// **'Estándar en tres días o exprés para mañana. Sigues la caja paso a paso desde la app.'**
  String get onbDesc3;

  /// No description provided for @signIn.
  ///
  /// In es, this message translates to:
  /// **'Ingresar'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get createAccount;

  /// No description provided for @welcomeBackTitle.
  ///
  /// In es, this message translates to:
  /// **'Hola de nuevo'**
  String get welcomeBackTitle;

  /// No description provided for @welcomeBackSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tus favoritos y tus tallas te están esperando.'**
  String get welcomeBackSubtitle;

  /// No description provided for @letsStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Empecemos'**
  String get letsStartTitle;

  /// No description provided for @letsStartSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Crea tu cuenta y guarda tus tallas favoritas.'**
  String get letsStartSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordLabel;

  /// No description provided for @showPassword.
  ///
  /// In es, this message translates to:
  /// **'Ver contraseña'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get hidePassword;

  /// No description provided for @forgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordSent.
  ///
  /// In es, this message translates to:
  /// **'Te enviamos un enlace a {email}'**
  String forgotPasswordSent(String email);

  /// No description provided for @appleLabel.
  ///
  /// In es, this message translates to:
  /// **'Apple'**
  String get appleLabel;

  /// No description provided for @googleLabel.
  ///
  /// In es, this message translates to:
  /// **'Google'**
  String get googleLabel;

  /// No description provided for @signingInWith.
  ///
  /// In es, this message translates to:
  /// **'Ingresando con {provider}…'**
  String signingInWith(String provider);

  /// No description provided for @enterAsGuest.
  ///
  /// In es, this message translates to:
  /// **'Entrar como invitado'**
  String get enterAsGuest;

  /// No description provided for @welcomeUser.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido, {name}'**
  String welcomeUser(String name);

  /// No description provided for @sessionClosed.
  ///
  /// In es, this message translates to:
  /// **'Sesión cerrada'**
  String get sessionClosed;

  /// No description provided for @greeting.
  ///
  /// In es, this message translates to:
  /// **'Buenas, corredor'**
  String get greeting;

  /// No description provided for @profile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// No description provided for @search.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// No description provided for @bag.
  ///
  /// In es, this message translates to:
  /// **'Bolsa'**
  String get bag;

  /// No description provided for @heroTitle.
  ///
  /// In es, this message translates to:
  /// **'Estrena la colección de verano'**
  String get heroTitle;

  /// No description provided for @seeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todo'**
  String get seeAll;

  /// No description provided for @featured.
  ///
  /// In es, this message translates to:
  /// **'Destacados'**
  String get featured;

  /// No description provided for @stores.
  ///
  /// In es, this message translates to:
  /// **'Tiendas'**
  String get stores;

  /// No description provided for @popular.
  ///
  /// In es, this message translates to:
  /// **'Populares'**
  String get popular;

  /// No description provided for @filter.
  ///
  /// In es, this message translates to:
  /// **'Filtrar'**
  String get filter;

  /// No description provided for @favorite.
  ///
  /// In es, this message translates to:
  /// **'Favorito'**
  String get favorite;

  /// No description provided for @addToBag.
  ///
  /// In es, this message translates to:
  /// **'Agregar a la bolsa'**
  String get addToBag;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Agregar'**
  String get add;

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get back;

  /// No description provided for @explore.
  ///
  /// In es, this message translates to:
  /// **'Explorar'**
  String get explore;

  /// No description provided for @filters.
  ///
  /// In es, this message translates to:
  /// **'Filtros'**
  String get filters;

  /// No description provided for @searchPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Modelo, marca o uso'**
  String get searchPlaceholder;

  /// No description provided for @modelsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 modelo} other{{count} modelos}}'**
  String modelsCount(int count);

  /// No description provided for @modelsCountInBrand.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 modelo en {brand}} other{{count} modelos en {brand}}}'**
  String modelsCountInBrand(int count, String brand);

  /// No description provided for @modelsCountByUsage.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 modelo de {usage}} other{{count} modelos de {usage}}}'**
  String modelsCountByUsage(int count, String usage);

  /// No description provided for @emptySearchTitle.
  ///
  /// In es, this message translates to:
  /// **'Nada con ese nombre'**
  String get emptySearchTitle;

  /// No description provided for @emptySearchDesc.
  ///
  /// In es, this message translates to:
  /// **'Prueba con “running”, “urbana” o el nombre de una marca.'**
  String get emptySearchDesc;

  /// No description provided for @usage.
  ///
  /// In es, this message translates to:
  /// **'Uso'**
  String get usage;

  /// No description provided for @sortBy.
  ///
  /// In es, this message translates to:
  /// **'Ordenar por'**
  String get sortBy;

  /// No description provided for @seeResults.
  ///
  /// In es, this message translates to:
  /// **'Ver resultados'**
  String get seeResults;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @usageAll.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get usageAll;

  /// No description provided for @usageRunning.
  ///
  /// In es, this message translates to:
  /// **'Running'**
  String get usageRunning;

  /// No description provided for @usageUrban.
  ///
  /// In es, this message translates to:
  /// **'Urbana'**
  String get usageUrban;

  /// No description provided for @usageTrail.
  ///
  /// In es, this message translates to:
  /// **'Trail'**
  String get usageTrail;

  /// No description provided for @usageTraining.
  ///
  /// In es, this message translates to:
  /// **'Training'**
  String get usageTraining;

  /// No description provided for @sortRelevance.
  ///
  /// In es, this message translates to:
  /// **'Relevancia'**
  String get sortRelevance;

  /// No description provided for @sortPriceAsc.
  ///
  /// In es, this message translates to:
  /// **'Menor precio'**
  String get sortPriceAsc;

  /// No description provided for @sortPriceDesc.
  ///
  /// In es, this message translates to:
  /// **'Mayor precio'**
  String get sortPriceDesc;

  /// No description provided for @sortRating.
  ///
  /// In es, this message translates to:
  /// **'Mejor calificadas'**
  String get sortRating;

  /// No description provided for @reviewsSummary.
  ///
  /// In es, this message translates to:
  /// **'· {count} opiniones · {category}'**
  String reviewsSummary(int count, String category);

  /// No description provided for @colorLabel.
  ///
  /// In es, this message translates to:
  /// **'Color: {color}'**
  String colorLabel(String color);

  /// No description provided for @sizeLabel.
  ///
  /// In es, this message translates to:
  /// **'Talla'**
  String get sizeLabel;

  /// No description provided for @sizeGuide.
  ///
  /// In es, this message translates to:
  /// **'Guía de tallas'**
  String get sizeGuide;

  /// No description provided for @aboutModel.
  ///
  /// In es, this message translates to:
  /// **'Sobre el modelo'**
  String get aboutModel;

  /// No description provided for @shipping.
  ///
  /// In es, this message translates to:
  /// **'Envío'**
  String get shipping;

  /// No description provided for @shippingArrival.
  ///
  /// In es, this message translates to:
  /// **'Llega en 3 a 5 días'**
  String get shippingArrival;

  /// No description provided for @shippingStandardInfo.
  ///
  /// In es, this message translates to:
  /// **'Envío estándar {cost} · gratis sobre {threshold}'**
  String shippingStandardInfo(String cost, String threshold);

  /// No description provided for @chooseSizeTitle.
  ///
  /// In es, this message translates to:
  /// **'Elige tu talla'**
  String get chooseSizeTitle;

  /// No description provided for @viewFullDetail.
  ///
  /// In es, this message translates to:
  /// **'Ver el detalle completo'**
  String get viewFullDetail;

  /// No description provided for @addedToBagToast.
  ///
  /// In es, this message translates to:
  /// **'{name}, talla {size}, en tu bolsa'**
  String addedToBagToast(String name, int size);

  /// No description provided for @savedToFavoritesToast.
  ///
  /// In es, this message translates to:
  /// **'{name} guardada en favoritos'**
  String savedToFavoritesToast(String name);

  /// No description provided for @removedFromFavoritesToast.
  ///
  /// In es, this message translates to:
  /// **'{name} salió de favoritos'**
  String removedFromFavoritesToast(String name);

  /// No description provided for @sizeGuideIntro.
  ///
  /// In es, this message translates to:
  /// **'Mide tu pie descalzo, del talón al dedo más largo, al final del día.'**
  String get sizeGuideIntro;

  /// No description provided for @sizeGuideColEu.
  ///
  /// In es, this message translates to:
  /// **'EU'**
  String get sizeGuideColEu;

  /// No description provided for @sizeGuideColLength.
  ///
  /// In es, this message translates to:
  /// **'Largo'**
  String get sizeGuideColLength;

  /// No description provided for @sizeGuideColUs.
  ///
  /// In es, this message translates to:
  /// **'US'**
  String get sizeGuideColUs;

  /// No description provided for @sizeGuideCm.
  ///
  /// In es, this message translates to:
  /// **'{cm} cm'**
  String sizeGuideCm(String cm);

  /// No description provided for @sizeGuideTip.
  ///
  /// In es, this message translates to:
  /// **'Si estás entre dos tallas, sube media: los modelos de running calzan justos.'**
  String get sizeGuideTip;

  /// No description provided for @reviewsTitle.
  ///
  /// In es, this message translates to:
  /// **'Opiniones'**
  String get reviewsTitle;

  /// No description provided for @reviewsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} opiniones'**
  String reviewsCount(int count);

  /// No description provided for @verifiedReviewsNote.
  ///
  /// In es, this message translates to:
  /// **'Solo publican opiniones las cuentas con una compra verificada.'**
  String get verifiedReviewsNote;

  /// No description provided for @favoritesTitle.
  ///
  /// In es, this message translates to:
  /// **'Favoritos'**
  String get favoritesTitle;

  /// No description provided for @savedCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 guardada} other{{count} guardadas}}'**
  String savedCount(int count);

  /// No description provided for @emptyFavoritesTitle.
  ///
  /// In es, this message translates to:
  /// **'Todavía no guardas nada'**
  String get emptyFavoritesTitle;

  /// No description provided for @emptyFavoritesDesc.
  ///
  /// In es, this message translates to:
  /// **'Toca el corazón en cualquier modelo y lo encuentras acá.'**
  String get emptyFavoritesDesc;

  /// No description provided for @exploreModels.
  ///
  /// In es, this message translates to:
  /// **'Explorar modelos'**
  String get exploreModels;

  /// No description provided for @yourBagTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu bolsa'**
  String get yourBagTitle;

  /// No description provided for @clearBagAction.
  ///
  /// In es, this message translates to:
  /// **'Vaciar'**
  String get clearBagAction;

  /// No description provided for @bagLineMeta.
  ///
  /// In es, this message translates to:
  /// **'{brand} · {color} · talla {size}'**
  String bagLineMeta(String brand, String color, int size);

  /// No description provided for @removeOne.
  ///
  /// In es, this message translates to:
  /// **'Quitar uno'**
  String get removeOne;

  /// No description provided for @addOne.
  ///
  /// In es, this message translates to:
  /// **'Agregar uno'**
  String get addOne;

  /// No description provided for @subtotal.
  ///
  /// In es, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @free.
  ///
  /// In es, this message translates to:
  /// **'Gratis'**
  String get free;

  /// No description provided for @total.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @continueWithTotal.
  ///
  /// In es, this message translates to:
  /// **'Continuar · {total}'**
  String continueWithTotal(String total);

  /// No description provided for @emptyBagTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu bolsa está vacía'**
  String get emptyBagTitle;

  /// No description provided for @emptyBagDesc.
  ///
  /// In es, this message translates to:
  /// **'Elige un modelo, tu color y tu talla y vuelve acá.'**
  String get emptyBagDesc;

  /// No description provided for @seeModels.
  ///
  /// In es, this message translates to:
  /// **'Ver modelos'**
  String get seeModels;

  /// No description provided for @clearBagDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Vaciar la bolsa?'**
  String get clearBagDialogTitle;

  /// No description provided for @clearBagDialogDesc.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Se quita el par que tienes elegido.} other{Se quitan los {count} pares que tienes elegidos.}}'**
  String clearBagDialogDesc(int count);

  /// No description provided for @clearBagConfirm.
  ///
  /// In es, this message translates to:
  /// **'Vaciar la bolsa'**
  String get clearBagConfirm;

  /// No description provided for @bagClearedToast.
  ///
  /// In es, this message translates to:
  /// **'Bolsa vacía'**
  String get bagClearedToast;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @checkoutTitle.
  ///
  /// In es, this message translates to:
  /// **'Pago'**
  String get checkoutTitle;

  /// No description provided for @deliverTo.
  ///
  /// In es, this message translates to:
  /// **'Entregar en'**
  String get deliverTo;

  /// No description provided for @payWith.
  ///
  /// In es, this message translates to:
  /// **'Pagar con'**
  String get payWith;

  /// No description provided for @coupon.
  ///
  /// In es, this message translates to:
  /// **'Cupón'**
  String get coupon;

  /// No description provided for @couponCodeVerano.
  ///
  /// In es, this message translates to:
  /// **'VERANO10'**
  String get couponCodeVerano;

  /// No description provided for @couponAppliedSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Aplicado: 10% menos'**
  String get couponAppliedSubtitle;

  /// No description provided for @couponTapToApply.
  ///
  /// In es, this message translates to:
  /// **'Toca para aplicar 10% de descuento'**
  String get couponTapToApply;

  /// No description provided for @couponAppliedToast.
  ///
  /// In es, this message translates to:
  /// **'Cupón VERANO10 aplicado'**
  String get couponAppliedToast;

  /// No description provided for @couponRemovedToast.
  ///
  /// In es, this message translates to:
  /// **'Cupón quitado'**
  String get couponRemovedToast;

  /// No description provided for @subtotalPairs.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Subtotal (1 par)} other{Subtotal ({count} pares)}}'**
  String subtotalPairs(int count);

  /// No description provided for @payAmount.
  ///
  /// In es, this message translates to:
  /// **'Pagar {total}'**
  String payAmount(String total);

  /// No description provided for @orderConfirmedTitle.
  ///
  /// In es, this message translates to:
  /// **'Pedido {id} confirmado'**
  String orderConfirmedTitle(String id);

  /// No description provided for @orderConfirmedDesc.
  ///
  /// In es, this message translates to:
  /// **'Te avisamos cuando salga del almacén.\nLlega a {district} por envío {shipping}.'**
  String orderConfirmedDesc(String district, String shipping);

  /// No description provided for @trackMyOrder.
  ///
  /// In es, this message translates to:
  /// **'Seguir mi pedido'**
  String get trackMyOrder;

  /// No description provided for @backToHome.
  ///
  /// In es, this message translates to:
  /// **'Volver al inicio'**
  String get backToHome;

  /// No description provided for @orderTitle.
  ///
  /// In es, this message translates to:
  /// **'Pedido {id}'**
  String orderTitle(String id);

  /// No description provided for @stageConfirmed.
  ///
  /// In es, this message translates to:
  /// **'Confirmado'**
  String get stageConfirmed;

  /// No description provided for @stagePacked.
  ///
  /// In es, this message translates to:
  /// **'Empacado'**
  String get stagePacked;

  /// No description provided for @stageOnTheWay.
  ///
  /// In es, this message translates to:
  /// **'En camino'**
  String get stageOnTheWay;

  /// No description provided for @stageDelivered.
  ///
  /// In es, this message translates to:
  /// **'Entregado'**
  String get stageDelivered;

  /// No description provided for @trackingHeadline0.
  ///
  /// In es, this message translates to:
  /// **'Preparando tu pedido'**
  String get trackingHeadline0;

  /// No description provided for @trackingHeadline1.
  ///
  /// In es, this message translates to:
  /// **'Empacado y listo'**
  String get trackingHeadline1;

  /// No description provided for @trackingHeadline2.
  ///
  /// In es, this message translates to:
  /// **'Rodando hacia ti'**
  String get trackingHeadline2;

  /// No description provided for @trackingHeadline3.
  ///
  /// In es, this message translates to:
  /// **'Entregado'**
  String get trackingHeadline3;

  /// No description provided for @trackingSub0.
  ///
  /// In es, this message translates to:
  /// **'Estamos separando tus pares en el almacén.'**
  String get trackingSub0;

  /// No description provided for @trackingSub1.
  ///
  /// In es, this message translates to:
  /// **'Tu caja está sellada, sale hoy mismo.'**
  String get trackingSub1;

  /// No description provided for @trackingSub2.
  ///
  /// In es, this message translates to:
  /// **'Nahuel lo lleva. Llega hoy entre 5 y 7 p.m.'**
  String get trackingSub2;

  /// No description provided for @trackingSub3.
  ///
  /// In es, this message translates to:
  /// **'Entregado el {date}. Que las disfrutes.'**
  String trackingSub3(String date);

  /// No description provided for @courierName.
  ///
  /// In es, this message translates to:
  /// **'Nahuel Quispe'**
  String get courierName;

  /// No description provided for @courierDetails.
  ///
  /// In es, this message translates to:
  /// **'Reparto · placa A4K-220'**
  String get courierDetails;

  /// No description provided for @whatsComing.
  ///
  /// In es, this message translates to:
  /// **'Lo que viene'**
  String get whatsComing;

  /// No description provided for @orderLineMeta.
  ///
  /// In es, this message translates to:
  /// **'Talla {size} · {color} · ×{qty}'**
  String orderLineMeta(int size, String color, int qty);

  /// No description provided for @addressLabel.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get addressLabel;

  /// No description provided for @totalPaid.
  ///
  /// In es, this message translates to:
  /// **'Total pagado'**
  String get totalPaid;

  /// No description provided for @myOrdersTitle.
  ///
  /// In es, this message translates to:
  /// **'Mis pedidos'**
  String get myOrdersTitle;

  /// No description provided for @inProgress.
  ///
  /// In es, this message translates to:
  /// **'En curso'**
  String get inProgress;

  /// No description provided for @orderCardMeta.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{{date} · 1 par} other{{date} · {count} pares}}'**
  String orderCardMeta(String date, int count);

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @purchasesSection.
  ///
  /// In es, this message translates to:
  /// **'Compras'**
  String get purchasesSection;

  /// No description provided for @preferencesSection.
  ///
  /// In es, this message translates to:
  /// **'Preferencias'**
  String get preferencesSection;

  /// No description provided for @addressesTitle.
  ///
  /// In es, this message translates to:
  /// **'Direcciones'**
  String get addressesTitle;

  /// No description provided for @paymentMethodsTitle.
  ///
  /// In es, this message translates to:
  /// **'Métodos de pago'**
  String get paymentMethodsTitle;

  /// No description provided for @mySize.
  ///
  /// In es, this message translates to:
  /// **'Mi talla'**
  String get mySize;

  /// No description provided for @mySizeValue.
  ///
  /// In es, this message translates to:
  /// **'{size} EU'**
  String mySizeValue(int size);

  /// No description provided for @notificationsTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get notificationsTitle;

  /// No description provided for @newCountTag.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Al día} =1{1 nuevo} other{{count} nuevos}}'**
  String newCountTag(int count);

  /// No description provided for @couponsTitle.
  ///
  /// In es, this message translates to:
  /// **'Cupones'**
  String get couponsTitle;

  /// No description provided for @activeCouponsTag.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 activo} other{{count} activos}}'**
  String activeCouponsTag(int count);

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cerrar sesión?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'Vas a volver a la pantalla de ingreso. Tus favoritos quedan guardados en tu cuenta.'**
  String get logoutConfirmDesc;

  /// No description provided for @editProfileTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar perfil'**
  String get editProfileTitle;

  /// No description provided for @changePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get changePhoto;

  /// No description provided for @changePhotoPendingToast.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto: pendiente en el prototipo'**
  String get changePhotoPendingToast;

  /// No description provided for @phoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get phoneLabel;

  /// No description provided for @sizeEuLabel.
  ///
  /// In es, this message translates to:
  /// **'Talla EU'**
  String get sizeEuLabel;

  /// No description provided for @widthLabel.
  ///
  /// In es, this message translates to:
  /// **'Ancho'**
  String get widthLabel;

  /// No description provided for @saveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get saveChanges;

  /// No description provided for @profileUpdatedToast.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado'**
  String get profileUpdatedToast;

  /// No description provided for @defaultSuffix.
  ///
  /// In es, this message translates to:
  /// **' · predeterminada'**
  String get defaultSuffix;

  /// No description provided for @defaultMascSuffix.
  ///
  /// In es, this message translates to:
  /// **' · predeterminado'**
  String get defaultMascSuffix;

  /// No description provided for @tapAddressDefaultHint.
  ///
  /// In es, this message translates to:
  /// **'Toca una dirección para dejarla como predeterminada.'**
  String get tapAddressDefaultHint;

  /// No description provided for @prototypeDemoDataHint.
  ///
  /// In es, this message translates to:
  /// **'Prototipo: los datos son de demostración.'**
  String get prototypeDemoDataHint;

  /// No description provided for @newAddressTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva dirección'**
  String get newAddressTitle;

  /// No description provided for @addressNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la dirección'**
  String get addressNameLabel;

  /// No description provided for @streetNumberLabel.
  ///
  /// In es, this message translates to:
  /// **'Calle y número'**
  String get streetNumberLabel;

  /// No description provided for @aptInteriorLabel.
  ///
  /// In es, this message translates to:
  /// **'Dpto. / interior'**
  String get aptInteriorLabel;

  /// No description provided for @districtLabel.
  ///
  /// In es, this message translates to:
  /// **'Distrito'**
  String get districtLabel;

  /// No description provided for @referenceLabel.
  ///
  /// In es, this message translates to:
  /// **'Referencia'**
  String get referenceLabel;

  /// No description provided for @setAsDefaultTitle.
  ///
  /// In es, this message translates to:
  /// **'Dejarla como predeterminada'**
  String get setAsDefaultTitle;

  /// No description provided for @setAsDefaultDesc.
  ///
  /// In es, this message translates to:
  /// **'Se usará en tus próximos pedidos'**
  String get setAsDefaultDesc;

  /// No description provided for @saveAddress.
  ///
  /// In es, this message translates to:
  /// **'Guardar dirección'**
  String get saveAddress;

  /// No description provided for @addressSavedToast.
  ///
  /// In es, this message translates to:
  /// **'Dirección guardada'**
  String get addressSavedToast;

  /// No description provided for @newCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva tarjeta'**
  String get newCardTitle;

  /// No description provided for @cardNumberLabel.
  ///
  /// In es, this message translates to:
  /// **'Número de la tarjeta'**
  String get cardNumberLabel;

  /// No description provided for @cardHolderLabel.
  ///
  /// In es, this message translates to:
  /// **'Titular'**
  String get cardHolderLabel;

  /// No description provided for @cardExpiryLabel.
  ///
  /// In es, this message translates to:
  /// **'Vence'**
  String get cardExpiryLabel;

  /// No description provided for @cardCvvLabel.
  ///
  /// In es, this message translates to:
  /// **'CVV'**
  String get cardCvvLabel;

  /// No description provided for @saveCard.
  ///
  /// In es, this message translates to:
  /// **'Guardar tarjeta'**
  String get saveCard;

  /// No description provided for @cardSavedToast.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta guardada'**
  String get cardSavedToast;

  /// No description provided for @cardPrototypeHint.
  ///
  /// In es, this message translates to:
  /// **'Prototipo: no se envía ni se almacena ningún dato real.'**
  String get cardPrototypeHint;

  /// No description provided for @markAllRead.
  ///
  /// In es, this message translates to:
  /// **'Marcar leídos'**
  String get markAllRead;

  /// No description provided for @notificationsMarkedReadToast.
  ///
  /// In es, this message translates to:
  /// **'Avisos marcados como leídos'**
  String get notificationsMarkedReadToast;

  /// No description provided for @useCoupon.
  ///
  /// In es, this message translates to:
  /// **'Usar'**
  String get useCoupon;

  /// No description provided for @usedCoupon.
  ///
  /// In es, this message translates to:
  /// **'Usado'**
  String get usedCoupon;

  /// No description provided for @couponReadyToast.
  ///
  /// In es, this message translates to:
  /// **'Cupón {code} listo para tu próximo pedido'**
  String couponReadyToast(String code);

  /// No description provided for @couponsNote.
  ///
  /// In es, this message translates to:
  /// **'Un cupón por pedido. Se aplica al final, en la pantalla de pago.'**
  String get couponsNote;

  /// No description provided for @discountOff.
  ///
  /// In es, this message translates to:
  /// **'-{percent}%'**
  String discountOff(int percent);

  /// No description provided for @brandAndCategory.
  ///
  /// In es, this message translates to:
  /// **'{brand} · {category}'**
  String brandAndCategory(String brand, String category);

  /// No description provided for @brandAndColor.
  ///
  /// In es, this message translates to:
  /// **'{brand} · {color}'**
  String brandAndColor(String brand, String color);

  /// No description provided for @couponMeta.
  ///
  /// In es, this message translates to:
  /// **'{title} · {subtitle}'**
  String couponMeta(String title, String subtitle);

  /// No description provided for @discountNegative.
  ///
  /// In es, this message translates to:
  /// **'−{amount}'**
  String discountNegative(String amount);

  /// No description provided for @cardPreviewMask.
  ///
  /// In es, this message translates to:
  /// **'•••• •••• •••• {last4}'**
  String cardPreviewMask(String last4);

  /// No description provided for @cardPreviewFooter.
  ///
  /// In es, this message translates to:
  /// **'{holder} · {expiry}'**
  String cardPreviewFooter(String holder, String expiry);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es': return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
