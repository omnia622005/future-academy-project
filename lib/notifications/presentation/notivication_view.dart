import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/routes/routs.dart';
import '../../../extension/theme_ext.dart';
import '../../menu/presentation/cubit/menu_cubit.dart';
import '../../menu/presentation/cubit/menu_state.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.customColors.appbarColor,
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              ),
            ),
            height: 100,
            width: double.infinity,
            child: SafeArea(
              child: Center(
                child: Text(
                  "notifications".tr(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          ),
          
          Expanded(
            child: BlocBuilder<MenuCubit, MenuState>(
              builder: (context, state) {
                bool isLoggedIn = false;
                if (state is MenuLoaded && state.userData != null) {
                  isLoggedIn = true;
                }

                if (isLoggedIn) {
                  return _buildNoNotifications();
                } else {
                  return _buildGuestView(context);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoNotifications() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.notifications_off_outlined,
          size: 150,
          color: const Color(0xFF1E88E5),
        ),
        const SizedBox(height: 20),
        Text(
          "No Notifications".tr(),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildGuestView(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "see_notifications".tr(),
          style: const TextStyle(fontSize: 18, color: Colors.black87),
        ),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, Routes.login);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E88E5),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              "login".tr(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
