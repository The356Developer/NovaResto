# NovaResto — Sensory Dining & AR Menu (Flutter)

**NovaResto** is a frontend-only Flutter mobile application for a modern Italian & Pizza restaurant (`Table 04 · Carthage Lounge`). Guests scan the QR code on their table, see their table detected automatically, browse the menu, check allergens, preview their pizza in **real-life 32 cm scale in 3D / Augmented Reality (AR)** before ordering, place their order, and track its preparation status live.

---

## Résumé du projet

> **Nom du projet :** NovaResto — Menu Digital & Réalité Augmentée  
> **Le problème résolu :** Au restaurant, les clients hésitent souvent devant un menu classique car ils ne peuvent pas imaginer la taille réelle de leur plat ni repérer rapidement les allergènes, ce qui entraîne des déceptions.  
> **Utilisateurs ciblés :** Les clients sur place de tous âges (jeunes connectés, familles, personnes allergiques) qui souhaitent choisir et commander avec confiance depuis leur table.  
> **Fonctionnalités principales :**  
> 1. **Accueil QR Table & Menu digital** : détection automatique de la table (`Table 04`), recherche rapide et filtres par catégorie.  
> 2. **Sélection des allergies & quantité** : alerte rouge immédiate si un plat contient un allergène sélectionné par le client.  
> 3. **Prévisualisation 3D & AR à taille réelle (32 cm)** : visualisation du plat sur la table via Google Scene Viewer (avec vue 360° en secours).  
> 4. **Commande & Suivi en direct** : panier avec code promo (`NOVA10`), choix du mode de retrait/paiement et suivi en temps réel (`Reçue → En cuisine → Prête → Servie`).

---

## Running the App

1. Connect an Android device via USB (with **USB Debugging** enabled).
2. Install dependencies and run:
   ```bash
   flutter pub get
   flutter run
   ```
3. To build a release APK:
   ```bash
   flutter build apk --release
   ```
   Output: `build/app/outputs/flutter-apk/app-release.apk`.

---

## Architecture

NovaResto follows **Lite Clean Architecture + Cubit**, organized feature by feature (`menu`, `ar_viewer`, `cart`, `order`, `profile`), with in-memory repositories (no backend or database required):

```text
  Presentation (Flutter UI + Cubits)  ──►  Domain (Pure Dart Entities & Contracts)  ◄──  Data (In-Memory Repositories)
```

### Folder Structure
```text
lib/
├── main.dart                     # App entry point (initializes GetIt DI)
├── app.dart                      # Root MaterialApp.router + MultiBlocProvider
├── core/                         # Shared configuration & UI components
│   ├── di/injection.dart         # GetIt dependency registrations
│   ├── router/app_router.dart    # GoRouter navigation & 5 bottom tabs
│   ├── theme/                    # NovaResto colors (#F8F3EA, #C65D43, #39243A) & theme
│   └── widgets/                  # NovaHeader, NovaBottomShell, AllergenChip
└── features/
    ├── menu/                     # Home, Menu, Dish Detail (domain, data, presentation)
    ├── ar_viewer/                # 3D & Google AR Scene Viewer screen
    ├── cart/                     # Cart & promo code (NOVA10)
    ├── order/                    # Checkout & live order tracking
    └── profile/                  # Profile, allergy preferences & reviews
assets/
├── images/                       # Compressed local dish photos & NovaResto logo
└── models/pizza.glb              # Local 3D pizza model calibrated to 32 cm diameter
```

---

## Tech Stack

- **Flutter & Dart** (Android release APK)
- **`flutter_bloc` (Cubit) + `equatable`** — state management with immutable states
- **`go_router`** — declarative routing with persistent bottom navigation (`StatefulShellRoute.indexedStack`)
- **`get_it`** — dependency injection
- **`model_viewer_plus`** — interactive 360° 3D viewer and Google Scene Viewer AR (`ArScale.fixed`)
- **`google_fonts`** — `Playfair Display` & `DM Sans`

---

## Tests

```bash
flutter analyze
flutter test
```
