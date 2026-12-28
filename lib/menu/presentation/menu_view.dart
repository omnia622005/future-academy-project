import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/navigation_cubit.dart';
import '../../core/routes/routs.dart';
import '../../core/theme/theme_cubit.dart';
import '../../extension/theme_ext.dart';
import '../../auth/login/domain/entities/login_entity.dart';
import '../../auth/login/presentation/cubit/login_cubit.dart';
import '../../auth/login/presentation/cubit/login_state.dart';
import 'cubit/menu_cubit.dart';
import 'cubit/menu_state.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  @override
  void initState() {
    super.initState();
    context.read<MenuCubit>().getMenuData();
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text("delete_account_title".tr()),
        content: Text("delete_account_confirm_msg".tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text("cancel".tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<LoginCubit>().removeAccount();
            },
            child: Text(
              "delete".tr(),
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          "Logout".tr(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text("Are You Sure Logout?".tr()),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<MenuCubit>().logout();
            },
            child: Text("Ok".tr(), style: const TextStyle(color: Colors.deepPurple)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text("Cancel".tr(), style: const TextStyle(color: Colors.deepPurple)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MenuCubit, MenuState>(
          listener: (context, state) {
            if (state is MenuLogoutSuccess) {
              Navigator.pushNamedAndRemoveUntil(context, Routes.mainHome, (route) => false);
            }
          },
        ),
        BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              Navigator.pushNamedAndRemoveUntil(context, Routes.mainHome, (route) => false);
            } else if (state is LoginError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
        ),
      ],
      child: BlocBuilder<MenuCubit, MenuState>(
        builder: (context, state) {
          LoginDataEntity? userData;
          bool isLoading = false;

          if (state is MenuLoading) isLoading = true;
          if (state is MenuLoaded) userData = state.userData;

          return Scaffold(
            backgroundColor: Theme.of(context).colorScheme.background,
            body: Stack(
              children: [
                Column(
                  children: [
                    _buildHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            if (userData != null)
                              _buildUserSection(userData)
                            else
                              _buildGuestSection(),
                            _buildGeneralSection(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (isLoading)
                  Container(
                    color: Colors.black26,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.customColors.appbarColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Text(
            "more".tr(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserSection(LoginDataEntity userData) {
    return Column(
      children: [
        Text(
          userData.userName ?? "",
          style: const TextStyle(
            color: Color(0xFF1E88E5),
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        _buildMenuItem(
          icon: Icons.favorite,
          title: "Favourites".tr(),
          onTap: () {
            Navigator.pushNamed(context, Routes.favorites);
          },
        ),
        _buildMenuItem(
          icon: Icons.shopping_cart_checkout,
          title: "my orders".tr(),
          onTap: () {
            context.read<NavigationCubit>().changeIndex(3);
          },
        ),
        _buildMenuItem(icon: Icons.location_on_outlined, title: "Address".tr(), onTap: () {}),
        _buildMenuItem(icon: Icons.person_outline, title: "Personal Information".tr(), onTap: () {}),
        _buildMenuItem(
          icon: Icons.lock_outline,
          title: "Change Password".tr(),
          onTap: () {
            Navigator.pushNamed(context, Routes.forgetPassword);
          },
        ),
        _buildMenuItem(
          icon: Icons.logout,
          title: "Logout".tr(),
          onTap: () => _showLogoutConfirmation(context),
        ),
        _buildMenuItem(
          icon: Icons.delete_outline,
          title: "Delete Account".tr(),
          onTap: () => _showDeleteConfirmation(context),
        ),
      ],
    );
  }

  Widget _buildGuestSection() {
    return Column(
      children: [
        const SizedBox(height: 40),
        const Icon(Icons.account_circle, size: 100, color: Colors.grey),
        const SizedBox(height: 20),
        Text(
          "guest_user".tr(),
          style: const TextStyle(fontSize: 18, color: Colors.grey),
        ),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.login),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E88E5),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            ),
            child: Text(
              "login".tr(),
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGeneralSection() {
    // ── نقرأ حالة الـ dark mode من ThemeCubit ──
    final isDark = context.isDark;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: Divider(thickness: 1),
        ),

        // ── Dark Mode Switch (من الكود الأول) ──
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            leading: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: isDark ? Colors.amber : Colors.blue,
            ),
            title: Text(
              "dark_mode".tr(),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            trailing: Switch(
              value: isDark,
              onChanged: (value) {
                context.read<ThemeCubit>().toggleTheme();
              },
              activeColor: Colors.amber,
            ),
          ),
        ),

        // ── Language ──
        _buildMenuItem(
          icon: Icons.language,
          title: "Application Language".tr(),
          trailingText: context.locale.languageCode == 'ar' ? "اللغة العربية" : "English",
          onTap: () {
            if (context.locale.languageCode == 'ar') {
              context.setLocale(const Locale('en'));
            } else {
              context.setLocale(const Locale('ar'));
            }
          },
        ),

        _buildMenuItem(
          icon: Icons.notifications_none,
          title: "notifications".tr(),
          onTap: () {
            context.read<NavigationCubit>().changeIndex(2);
          },
        ),
        _buildMenuItem(
          icon: Icons.storefront_outlined,
          title: "branches".tr(),
          onTap: () {
            Navigator.pushNamed(context, Routes.branches);
          },
        ),
        _buildMenuItem(icon: Icons.info_outline, title: "about_app".tr(), onTap: () {}),
        _buildMenuItem(icon: Icons.support_agent, title: "Contact Us".tr(), onTap: () {}),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    String? trailingText,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.black87),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText != null)
              Text(
                trailingText,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_left, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
