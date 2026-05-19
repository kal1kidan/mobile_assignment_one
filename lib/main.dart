import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'shared/models/perfume_model.dart';

// Key Providers
final selectedIndexProvider = StateProvider<int>((ref) => 0);
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) => CartNotifier());
final wishlistProvider = StateNotifierProvider<WishlistNotifier, List<String>>((ref) => WishlistNotifier());

class CartItem {
  final PerfumeModel perfume;
  final String size;
  int quantity;

  CartItem({required this.perfume, required this.size, this.quantity = 1});
}

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addToCart(PerfumeModel perfume, String size) {
    final existingIndex = state.indexWhere((item) => item.perfume.id == perfume.id && item.size == size);
    if (existingIndex >= 0) {
      state[existingIndex].quantity += 1;
      state = [...state];
    } else {
      state = [...state, CartItem(perfume: perfume, size: size)];
    }
  }

  void updateQuantity(String id, String size, int delta) {
    state = state.map((item) {
      if (item.perfume.id == id && item.size == size) {
        final newQty = item.quantity + delta;
        return CartItem(perfume: item.perfume, size: item.size, quantity: newQty > 0 ? newQty : 1);
      }
      return item;
    }).toList();
  }

  void removeFromCart(String id, String size) {
    state = state.where((item) => !(item.perfume.id == id && item.size == size)).toList();
  }

  void clearCart() => state = [];
  double get totalPrice => state.fold(0, (sum, item) {
    double basePrice = item.perfume.price100ml;
    if (item.size == '50ml') basePrice = item.perfume.price50ml;
    if (item.size == '200ml') basePrice = item.perfume.price200ml;
    return sum + (basePrice * item.quantity);
  });
}

class WishlistNotifier extends StateNotifier<List<String>> {
  WishlistNotifier() : super([]);

  void toggleWishlist(String id) {
    if (state.contains(id)) {
      state = state.where((item) => item != id).toList();
    } else {
      state = [...state, id];
    }
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  // Standard Hive boxes can be opened here
  runApp(
    const ProviderScope(
      child: KalPerfumesApp(),
    ),
  );
}

// Router config
final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreenMock(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreenMock(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const NavigationShellScreen(),
    ),
  ],
);

class KalPerfumesApp extends StatelessWidget {
  const KalPerfumesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'KAL PERFUMES',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: _router,
    );
  }
}

// Simple Mock Pages to show GoRouter routing configurations
class SplashScreenMock extends StatelessWidget {
  const SplashScreenMock({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('KAL PERFUMES', style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 10),
            Text('Discover Your Signature Scent', style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}

class OnboardingScreenMock extends StatelessWidget {
  const OnboardingScreenMock({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Animated Onboarding Slider')));
  }
}

class NavigationShellScreen extends ConsumerWidget {
  const NavigationShellScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final curIndex = ref.watch(selectedIndexProvider);
    return Scaffold(
      body: IndexedStack(
        index: curIndex,
        children: const [
          Center(child: Text('Home Screen')),
          Center(child: Text('Discover Screen')),
          Center(child: Text('Wishlist Screen')),
          Center(child: Text('Cart Screen')),
          Center(child: Text('Profile & Scent Quiz')),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: curIndex,
        onTap: (index) => ref.read(selectedIndexProvider.notifier).state = index,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
