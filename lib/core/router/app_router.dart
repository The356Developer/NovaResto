import 'package:go_router/go_router.dart';
import 'package:novaresto/core/widgets/nova_bottom_shell.dart';
import 'package:novaresto/features/ar_viewer/presentation/ar_viewer_page.dart';
import 'package:novaresto/features/cart/presentation/cart_page.dart';
import 'package:novaresto/features/menu/presentation/dish_detail_page.dart';
import 'package:novaresto/features/menu/presentation/home_page.dart';
import 'package:novaresto/features/menu/presentation/menu_page.dart';
import 'package:novaresto/features/order/presentation/checkout_page.dart';
import 'package:novaresto/features/order/presentation/order_tracking_page.dart';
import 'package:novaresto/features/profile/presentation/profile_page.dart';

/// Declarative GoRouter setup for NovaResto.
/// Opens directly on `/menu` (simulating opening the app right after scanning a table QR code).
final GoRouter appRouter = GoRouter(
  initialLocation: '/menu',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return NovaBottomShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/menu',
              builder: (context, state) => const MenuPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/ar',
              builder: (context, state) => const ArViewerPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/cart',
              builder: (context, state) => const CartPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/dish/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return DishDetailPage(dishId: id);
      },
    ),
    GoRoute(
      path: '/ar/view',
      builder: (context, state) {
        final dishId = state.uri.queryParameters['dishId'];
        return ArViewerPage(dishId: dishId, showBackButton: true);
      },
    ),
    GoRoute(
      path: '/checkout',
      builder: (context, state) => const CheckoutPage(),
    ),
    GoRoute(
      path: '/tracking',
      builder: (context, state) => const OrderTrackingPage(),
    ),
  ],
);
