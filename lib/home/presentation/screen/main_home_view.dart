import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/core/navigation_cubit.dart'; // المسار الصحيح
import 'package:second_project/core/routes/main_routs.dart';
import 'package:second_project/extension/theme_ext.dart';
import 'package:second_project/home/presentation/screen/home.dart';
import 'package:second_project/menu/presentation/menu_view.dart';
import 'package:second_project/notifications/presentation/notivication_view.dart';
import 'package:second_project/sections/presentation/screens/section_view.dart';
import 'package:second_project/shopping/presentation/shopping-view.dart';
import 'package:second_project/shopping/presentation/cubit/cart_cubit.dart';
import 'package:second_project/shopping/domain/entities/cart_item.dart';

class MainHomeView extends StatefulWidget {
  const MainHomeView({super.key});

  @override
  State<MainHomeView> createState() => _MainHomeViewState();
}

class _MainHomeViewState extends State<MainHomeView> {
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, int>(
      builder: (context, selectedIndex) {
        return WillPopScope(
          onWillPop: () async {
            final isFirstRouteInCurrentTab = !await _navigatorKeys[selectedIndex].currentState!.maybePop();
            if (isFirstRouteInCurrentTab) {
              if (selectedIndex != 0) {
                context.read<NavigationCubit>().changeIndex(0);
                return false;
              }
            }
            return isFirstRouteInCurrentTab;
          },
          child: Scaffold(
            bottomNavigationBar: BlocBuilder<CartCubit, List<CartItem>>(
              builder: (context, cartItems) {
                int totalItems = cartItems.fold(0, (sum, item) => sum + item.quantity);
                
                return BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  showUnselectedLabels: true,
                  showSelectedLabels: true,
                  selectedItemColor: context.customColors.appbarColor,
                  unselectedItemColor: Colors.grey,
                  currentIndex: selectedIndex,
                  onTap: (index) {
                    if (index == selectedIndex) {
                      _navigatorKeys[index].currentState!.popUntil((route) => route.isFirst);
                    } else {
                      context.read<NavigationCubit>().changeIndex(index);
                    }
                  },
                  items: [
                    BottomNavigationBarItem(icon: const Icon(Icons.home, size: 28), label: "home".tr()),
                    BottomNavigationBarItem(icon: const Icon(Icons.grid_view_rounded, size: 28), label: "sections".tr()),
                    BottomNavigationBarItem(icon: const Icon(Icons.notifications_active, size: 28), label: "notifications".tr()),
                    BottomNavigationBarItem(
                      icon: Badge(
                        label: Text(totalItems.toString()),
                        isLabelVisible: totalItems > 0,
                        backgroundColor: Colors.red,
                        child: const Icon(Icons.shopping_cart_sharp, size: 28),
                      ),
                      label: "cart".tr(),
                    ),
                    BottomNavigationBarItem(icon: const Icon(Icons.menu, size: 28), label: "more".tr()),
                  ],
                );
              },
            ),
            body: BlocListener<NavigationCubit, int >(
  listener: (context, state) {
    if (state != selectedIndex) {
      _navigatorKeys[selectedIndex].currentState!.popUntil((route) => route.isFirst);
      _navigatorKeys[state].currentState!.pushNamed('/');
    }
  },
  child: IndexedStack(
              index: selectedIndex,
              children: [
                _buildTabNavigator(0, const Home()),
                _buildTabNavigator(1, const Views()),
                _buildTabNavigator(2, const Notifications()),
                _buildTabNavigator(3, const Shopping()),
                _buildTabNavigator(4, const MenuView()),
              ],
            ),
),
          ),
        );
      },
    );
  }

  Widget _buildTabNavigator(int index, Widget rootPage) {
    return Navigator(
      key: _navigatorKeys[index],
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => rootPage,
          );
        }
        return RouteGenerator.generateRoute(settings);
      },
    );
  }
}
