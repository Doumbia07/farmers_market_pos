import 'package:go_router/go_router.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/create_farmer_screen.dart';
import '../screens/farmer_profile_screen.dart';
import '../screens/product_catalog_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/repayment_screen.dart';
import '../screens/farmers_list_screen.dart';
import '../screens/debts_screen.dart';
import '../screens/all_transactions_screen.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/farmers',
      name: 'farmers',
      builder: (context, state) => const FarmersListScreen(),
    ),
    GoRoute(
      path: '/debts',
      name: 'debts',
      builder: (context, state) => const DebtsScreen(),
    ),
    GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/farmer/create',
      name: 'create-farmer',
      builder: (context, state) => const CreateFarmerScreen(),
    ),
    GoRoute(
      path: '/farmer/:id',
      name: 'farmer-profile',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return FarmerProfileScreen(farmerId: id);
      },
    ),
    GoRoute(
      path: '/catalog',
      name: 'catalog',
      builder: (context, state) => const ProductCatalogScreen(),
    ),
    GoRoute(
      path: '/cart',
      name: 'cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: '/repay/:farmerId',
      name: 'repay',
      builder: (context, state) {
        final farmerId = int.parse(state.pathParameters['farmerId']!);
        return RepaymentScreen(farmerId: farmerId);
      },
    ),
    GoRoute(
      path: '/all-transactions',
      name: 'all-transactions',
      builder: (context, state) => const AllTransactionsScreen(),
    ),
  ],
);
