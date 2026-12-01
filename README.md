<div align="center">

# Zapas

**Tienda de zapatillas multimarca — Nike, adidas, Puma, New Balance y Jordan en un solo lugar.**

![Flutter](https://img.shields.io/badge/Flutter-3.29-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.7-0175C2?logo=dart&logoColor=white)
![state](https://img.shields.io/badge/state-BLoC-1F9E8B)
![arquitectura](https://img.shields.io/badge/arquitectura-limpia-6C63FF)
![routing](https://img.shields.io/badge/routing-go__router-F4735E)
![db](https://img.shields.io/badge/db-Drift-4B8BBE)
![DI](https://img.shields.io/badge/DI-get__it%20%2B%20injectable-orange)
![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20Android-lightgrey?logo=apple&logoColor=white)
![Tests](https://img.shields.io/badge/tests-bloc__test%20%2B%20mocktail-success)
![Version](https://img.shields.io/badge/version-1.0.0-blue)

</div>

---

Aplicación en **Flutter** con **Arquitectura Limpia** y **BLoC** para una tienda de zapatillas multimarca: catálogo por marca, detalle con colores y tallas, bolsa, checkout, favoritos y pedidos.

## Capturas

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/01-onboarding.png" width="200" /><br/><sub>Onboarding</sub></td>
    <td align="center"><img src="docs/screenshots/02-login.png" width="200" /><br/><sub>Inicio de sesión</sub></td>
    <td align="center"><img src="docs/screenshots/03-home.png" width="200" /><br/><sub>Inicio</sub></td>
    <td align="center"><img src="docs/screenshots/04-producto.png" width="200" /><br/><sub>Detalle de producto</sub></td>
  </tr>
</table>

## Funcionalidades

- **Catálogo** por marca (Nike, adidas, Puma, New Balance, Jordan), destacados y búsqueda.
- **Detalle de producto:** colores, guía de tallas, tallas agotadas y opiniones.
- **Bolsa y checkout**, historial de **pedidos**.
- **Favoritos** y notificaciones.
- Usuario de demostración y modo invitado.

## Stack

| Capa | Tecnología |
| --- | --- |
| Estado | `flutter_bloc`, `equatable`, `dartz` |
| Navegación | `go_router` |
| Inyección | `get_it` + `injectable` |
| Datos | `drift`, `dio`, `path_provider` |
| UI | `google_fonts`, `cached_network_image` |
| Pruebas | `flutter_test`, `bloc_test`, `mocktail` |

### Estructura

```
lib/
├── core/       # tema, router, DI, widgets compartidos
└── features/   # onboarding, auth, catalog, product, cart, checkout,
                # orders, favorites, notifications, account
```

## Ejecución y pruebas

```bash
flutter pub get
flutter test
flutter run
```

El usuario de demostración es `michaeldev@gmail.com`; también puedes entrar como invitado.
