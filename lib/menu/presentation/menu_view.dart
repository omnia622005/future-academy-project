import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/navigation_cubit.dart';
import '../../core/routes/routs.dart';
import '../../core/theme/theme_cubit.dart';
import '../../extension/theme_ext.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final colors = context.customColors;

    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: colors.appbarColor,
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
                  "more".tr(),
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
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    leading: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      color: isDark ? Colors.amber : Colors.blue,
                    ),
                    title: Text(
                      "dark_mode".tr(),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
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
                const SizedBox(height: 10),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    leading: const Icon(Icons.language, color: Colors.green),
                    title: Text(
                      "language".tr(),
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    trailing: TextButton(
                      onPressed: () {
                        if (context.locale.languageCode == 'ar') {
                          context.setLocale(const Locale('en'));
                        } else {
                          context.setLocale(const Locale('ar'));
                        }
                      },
                      child: Text(
                        context.locale.languageCode == 'en' ? "English" : "العربية",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildMenuItem(
                  icon: Icons.person_outline,
                  title: "profile".tr(),
                  onTap: () {},
                  colors: colors,
                ),
                _buildMenuItem(
                  icon: Icons.notifications_none,
                  title: "notifications".tr(),
                  onTap: () {
                    context.read<NavigationCubit>().changeIndex(2);
                    // Navigator.pushNamed(context, Routes.notifications);
                  },
                  colors: colors,
                ),
                _buildMenuItem(
                  icon: Icons.storefront_outlined,
                  title: "branches".tr(),
                  onTap: () {
                    Navigator.pushNamed(context, Routes.branches);
                  },
                  colors: colors,
                ),
                _buildMenuItem(
                  icon: Icons.info_outline,
                  title: "about_app".tr(),
                  onTap: () {},
                  colors: colors,
                ),
                const SizedBox(height: 20),
                _buildMenuItem(
                  icon: Icons.login,
                  title: "login".tr(),
                  iconColor: Colors.blue,
                  textColor: Colors.blue,
                  onTap: () {
                    Navigator.pushNamed(context, Routes.login);
                  },
                  colors: colors,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required dynamic colors,
    Color? iconColor,
    Color? textColor,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: iconColor ?? colors.menuIconColor),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: textColor ?? colors.menuTextColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
