import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/navigation_cubit.dart';
import '../../data/models/registration_request.dart';
import '../../domain/use_case/register_use_case.dart';
import '../cubit/registration_cubit.dart';
import '../cubit/registration_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "email_required".tr();
    }
    if (!value.endsWith("@gmail.com")) {
      return "email must be @gmail.com".tr();
    }
    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@gmail\.com$');
    if (!emailRegex.hasMatch(value)) {
      return "email_invalid_format".tr();
    }

    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return "phone_required".tr();
    }
    final phoneRegex = RegExp(r'^01\d{9}$');
    if (!phoneRegex.hasMatch(value)) {
      return "phone number must be 11 digits".tr();
    }

    return null;
  }

  Future<void> _onRegisterPressed() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;
    if (name.isEmpty) {
      _showError("name_required".tr());
      return;
    }

    if (phone.isEmpty) {
      _showError("phone_required".tr());
      return;
    }

    final phoneError = _validatePhone(phone);
    if (phoneError != null) {
      _showError(phoneError);
      return;
    }

    if (email.isEmpty) {
      _showError("email_required".tr());
      return;
    }

    final emailError = _validateEmail(email);
    if (emailError != null) {
      _showError(emailError);
      return;
    }

    if (password.isEmpty) {
      _showError("password_required".tr());
      return;
    }

    if (confirm.isEmpty) {
      _showError("confirm_password_required".tr());
      return;
    }

    if (password != confirm) {
      _showError("password_mismatch".tr());
      return;
    }
    final companyData= context.read<NavigationCubit>().companyModel;
    final DeviceInfoPlugin deviceInfoPlugin =
    DeviceInfoPlugin();
    var identifier='';
    if (Platform.isAndroid) {
      var build =
          await deviceInfoPlugin.androidInfo;

       identifier = build.id; //UUID for Android
    } else if (Platform.isIOS) {
      var data = await deviceInfoPlugin.iosInfo;

      identifier = data.identifierForVendor??'';
    }
    context.read<RegistrationCubit>().register(
      RegistrationParams(
        name: name,
        mobile: phone,
        email: email,
        password: password,
        deviceId: "123456789",
        deviceIdentityfie: identifier,
        companyID: companyData!.companyId??0,
        branchID: companyData.onlinBranchId.toString()??"0"
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAr = context.locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFF1E272E),
      body: BlocListener<RegistrationCubit, RegistrationState>(
        listener: (context, state) {
          if (state is RegistrationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("registration_success".tr()),
                backgroundColor: Colors.green,
              ),
            );
            // Navigate back to Login and it will clear data automatically because this screen is popped
            Navigator.pop(context);
          } else if (state is RegistrationError) {
            _showError(state.message);
          }
        },
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Opacity(
                opacity: 0.2,
                child: Image.network(
                  "https://cdn-icons-png.flaticon.com/512/3389/3389081.png",
                  height: 200,
                ),
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  Text(
                    "register".tr(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  _buildTextField(hint: "name".tr(), controller: _nameController, isAr: isAr),
                  const SizedBox(height: 20),
                  _buildTextField(
                    hint: "mobile_number".tr(),
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    isAr: isAr,
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    hint: "email".tr(),
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    isAr: isAr,
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    hint: "password".tr(),
                    controller: _passwordController,
                    isPassword: true,
                    isPasswordVisible: _isPasswordVisible,
                    isAr: isAr,
                    onToggle: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    hint: "confirm_password".tr(),
                    controller: _confirmController,
                    isPassword: true,
                    isPasswordVisible: _isConfirmVisible,
                    isAr: isAr,
                    onToggle: () => setState(() => _isConfirmVisible = !_isConfirmVisible),
                  ),
                  const SizedBox(height: 40),
                  BlocBuilder<RegistrationCubit, RegistrationState>(
                    builder: (context, state) {
                      if (state is RegistrationLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: _onRegisterPressed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E88E5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text(
                            "register".tr(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
            Positioned(
              top: 40,
              right: isAr ? 20 : null,
              left: !isAr ? 20 : null,
              child: IconButton(
                icon: Icon(
                  isAr ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
                  color: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
    bool isPasswordVisible = false,
    VoidCallback? onToggle,
    TextInputType keyboardType = TextInputType.text,
    required bool isAr,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !isPasswordVisible,
        textAlign: isAr ? TextAlign.right : TextAlign.left,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.blueGrey),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.black,
                  ),
                  onPressed: onToggle,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }
}
