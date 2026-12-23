# NovaResto — Sensory Dining & AR Menu (Flutter)

**NovaResto** is a frontend-only Flutter mobile application for a modern Italian & Pizza restaurant (`Table 04 · Carthage Lounge`). A customer scans the QR code on their table, sees their table detected automatically, browses the menu, checks allergens, previews their pizza in **real-life 32 cm scale in 3D / Augmented Reality (AR)** right on the table before ordering, places their order, and tracks its preparation status live.

---

## 1. Résumé Officiel du Projet (Devoir UX / Flutter — 5 à 8 lignes)

> **Nom du projet :** NovaResto — Menu Digital & Réalité Augmentée  
> **Le problème résolu :** Au restaurant, les clients hésitent souvent devant un menu classique car ils ne peuvent pas imaginer la taille réelle de leur plat ni repérer rapidement les allergènes, ce qui entraîne des déceptions.  
> **Utilisateurs ciblés :** Les clients sur place de tous âges (jeunes connectés, familles, personnes allergiques) qui souhaitent choisir et commander avec confiance depuis leur table.  
> **Fonctionnalités principales :**  
> 1. **Accueil QR Table & Menu digital** : détection automatique de la table (`Table 04`), recherche rapide et filtres par catégorie.  
> 2. **Sélection des allergies & quantité** : alerte rouge immédiate si un plat contient un allergène sélectionné par le client.  
> 3. **Prévisualisation 3D & AR à taille réelle (32 cm)** : visualisation du plat sur la table via Google Scene Viewer (avec vue 360° en secours).  
> 4. **Commande & Suivi en direct** : panier avec code promo (`NOVA10`), choix du mode de retrait/paiement et suivi en temps réel (`Reçue → En cuisine → Prête → Servie`).

---

## 2. How to Run on Your Android Phone

1. Connect your Android phone via USB (with **USB Debugging** enabled).
2. Run:
   ```bash
   flutter pub get
   flutter run
   ```
3. To build an installable debug APK:
   ```bash
   flutter build apk --debug
   ```
   The APK will be generated at `build/app/outputs/flutter-apk/app-debug.apk`.

---

## 3. Architecture Explained Simply (Lite Clean Architecture + Cubit)

This project follows the **Lite Clean Architecture + Cubit** pattern from the course starter repository (`studybuddy_ai_starter`), adapted to be **100% frontend-only** (no Firebase, no database, no backend).

Think of the app like a real restaurant with **3 separate rooms**:

```
  Presentation (Dining Room)  ──►  Domain (Menu & Rules)  ◄──  Data (Storage Room)
  Flutter UI + Cubits               Pure Dart Entities          In-Memory Lists
```

1. **`domain/` (The Rules — Pure Dart)**
   - Defines *what* exists in our restaurant: `Dish`, `CartItem`, `OrderEntity`, `UserProfile`, and repository contracts (e.g., `MenuRepository`).
   - **Important rule:** `domain/` never imports Flutter or any database!
2. **`data/` (The Storage — In-Memory)**
   - Implements the domain contracts using local in-memory lists (`InMemoryMenuRepository`, `InMemoryCartRepository`, `InMemoryOrderRepository`, `InMemoryProfileRepository`).
   - **Why teachers love this:** Because the UI only talks to `domain/`, you could replace `InMemoryMenuRepository` with a real Firebase or REST API tomorrow without changing a single screen!
3. **`presentation/` (The Screens & State — Flutter + Cubit)**
   - Contains the 8 screens and 4 **Cubits** (`MenuCubit`, `CartCubit`, `OrderCubit`, `ProfileCubit`) that hold the UI state and update the screen when the user taps a button.

### Real-Life Walkthrough: What happens when Camille taps "Commander"?
1. Camille taps **"Commander · 24.00 TND"** on `DishDetailPage` (`presentation/`).
2. The screen calls `CartCubit.addDish(dish, quantity: 2)` (`presentation/`).
3. `CartCubit` saves the item in `InMemoryCartRepository` (`data/` via the `CartRepository` contract in `domain/`).
4. `CartCubit` emits a new `CartState`, and the red badge on the **Panier** tab automatically updates from `0` to `2`!

### Folder Map
```text
lib/
├── main.dart                     # App entry point (initializes GetIt DI)
├── app.dart                      # Root MaterialApp.router + MultiBlocProvider
├── core/                         # Shared across the whole app
│   ├── di/injection.dart         # GetIt dependency injection registrations
│   ├── router/app_router.dart    # GoRouter navigation & 5 bottom tabs
│   ├── theme/                    # NovaResto colors (#F8F3EA, #C65D43, #39243A) & fonts
│   └── widgets/                  # Shared NovaHeader, BottomNav, AllergenChip
└── features/                     # One folder per feature
    ├── menu/                     # Accueil, Menu, Fiche plat (domain, data, presentation)
    ├── ar_viewer/                # 3D & Google AR Scene Viewer screen
    ├── cart/                     # Panier & promo code NOVA10
    ├── order/                    # Commander (Checkout) & Suivi (Order Tracking)
    └── profile/                  # Profil, Allergies toggles, Reviews
assets/
├── images/                       # Local offline dish photos (.jpg)
└── models/pizza.glb              # Local offline 3D pizza calibrated to 32 cm real scale
```

---

## 4. Teacher Q&A Cheat Sheet (For Your Presentation!)

If your teacher asks technical questions about the code during your defense, here are short, accurate answers you can say word-for-word:

### Q1: "What architecture did you follow?"
> "We followed **Lite Clean Architecture** inspired by the starter repository, organized **feature-by-feature** (`menu`, `ar_viewer`, `cart`, `order`, `profile`). Each feature has 3 layers: `domain` (pure Dart models & interfaces), `data` (in-memory repositories since it's frontend-only), and `presentation` (Flutter screens + Cubits). Dependency injection is handled by **`get_it`** in `lib/core/di/injection.dart`."

### Q2: "What state management did you use, and why?"
> "We used **`flutter_bloc` with Cubit** (plus **`equatable`** for immutable states). We chose **Cubit** instead of full Bloc or `setState` because Cubit keeps business logic cleanly separated from the UI with much less boilerplate—just simple methods like `addDish()` or `toggleAllergen()` that emit a new state."

### Q3: "What did you use for navigation?"
> "We used **`go_router`** (`lib/core/router/app_router.dart`). Specifically, we used `StatefulShellRoute.indexedStack` for the 5 bottom navigation tabs (`Accueil`, `Menu`, `3D / AR`, `Panier`, `Profil`) so each tab keeps its scroll position, and standard `GoRoute` paths like `/dish/:id`, `/checkout`, and `/tracking` for detail screens. The `initialLocation` is `/menu` so scanning a table QR code lands the customer directly on the menu."

### Q4: "Did you use `StatelessWidget` or `StatefulWidget`?"
> "We used **`StatelessWidget` by default** for almost every screen and component (`HomePage`, `CheckoutPage`, `OrderTrackingPage`, `ProfilePage`, `NovaHeader`, `AllergenChip`) because shared app state lives in our Cubits. We only used **`StatefulWidget`** in 4 places for purely local UI state:
> - `MenuPage` (to hold and dispose the search `TextEditingController`),
> - `CartPage` (to hold and dispose the promo code `TextEditingController`),
> - `DishDetailPage` (to hold the local quantity counter before adding to cart),
> - `ArViewerPage` (to toggle the local 360° auto-rotate button)."

### Q5: "How do you serve images and 3D models?"
> "All dish photos (`assets/images/*.jpg`) and the 3D pizza model (`assets/models/pizza.glb`) are **bundled locally inside the app** and declared in `pubspec.yaml`. Images are rendered with `Image.asset(...)`. That way, the app loads instantly and works **100% offline** even if restaurant or classroom Wi-Fi is slow."

### Q6: "What technology did you use for AR, and how do you guarantee real-life scale?"
> "We used **`model_viewer_plus`**, which embeds Google's `<model-viewer>` component. On Android, it launches **Google Scene Viewer** natively—allowing the customer to place the 3D pizza directly onto their real table without writing complex native ARCore code. To guarantee **exact real-life scale**, our `pizza.glb` model is calibrated to **32 cm diameter** (0.32 meters in glTF units) and we pass `arScale: ArScale.fixed` so the user cannot accidentally distort its size. On phones without AR support, the interactive **360° touch viewer** works automatically as a fallback. We also enabled `android:usesCleartextTraffic=\"true\"` in `AndroidManifest.xml` so `model_viewer_plus` can serve the local `.glb` file from its internal localhost server."

### Q7: "How did you handle accessibility and design?"
> "We followed the NovaResto Figma color chart (warm cream `#F8F3EA`, terracotta `#C65D43`, dark plum `#39243A`, sage green `#9BAE91`) and typography (`Playfair Display` for headings, `DM Sans` for crisp readable text). Every main button is at least **56–62 px tall** with **high contrast** (pure white text on terracotta or dark plum—never dark text on dark buttons) so customers of all ages can read and tap effortlessly."

---

## 5. 3-Minute Live Demo Script

1. **Open the App (QR Scan Result):** Point out that the app opens directly on **Menu** with **`Table 04 · Carthage Lounge`** automatically detected at the top (you can even tap the dark `Table 04` QR badge to simulate scanning another table!).
2. **Choose a Pizza & Check Allergies:** Tap **Pizza Margherita artisanale**. Under **"1. Indiquez vos allergies"**, tap **Gluten** → show the instant red warning box *"Attention : ce plat contient Gluten"*.
3. **Choose Quantity:** Tap **`+`** under **"2. Quantité souhaitée"** to select 2 pizzas.
4. **Show Real-Scale 3D / AR:** Tap the big dark button **"Voir en 3D / AR sur ma table (Taille réelle)"**. Spin the 3D pizza in 360°, then tap the **AR icon** in the bottom-right corner of the 3D viewer to launch **Google Scene Viewer** and place the 32 cm pizza right on the classroom table!
5. **Order & Apply Promo Code:** Tap **"Commander ce plat"**, go to **Panier**, type **`NOVA10`** and tap **Appliquer** (-10% discount), then tap **"Continuer vers la commande"**.
6. **Confirm & Track Live Status:** Choose **Sur place** and **Carte / Espèces**, tap **"Confirmer la commande"**, and show the **Suivi** screen (`C’est en cuisine.`). Tap **"Simuler : passer à Prête"** to show the live kitchen status update!
