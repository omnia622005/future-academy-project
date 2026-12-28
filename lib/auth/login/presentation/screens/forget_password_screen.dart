import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../data/models/request/forget_password_request.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _userNameController = TextEditingController(); // تم التغيير ليكون اسم المستخدم
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final List<TextEditingController> _otpControllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  
  bool _isOtpStep = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    for (var controller in _otpControllers) controller.dispose();
    for (var node in _focusNodes) node.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    if (_userNameController.text.isEmpty) {
      _showSnackBar("username_required".tr(), Colors.red);
      return;
    }
    // إرسال اسم المستخدم لطلب الكود
    context.read<LoginCubit>().sendOtp(_userNameController.text.trim());
  }

  void _onOkPressed() {
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length < 4 || _passwordController.text.isEmpty) {
      _showSnackBar("please_fill_all_fields".tr(), Colors.red);
      return;
    }
    if (_passwordController.text != _confirmPasswordController.text) {
      _showSnackBar("passwords_not_match".tr(), Colors.red);
      return;
    }

    // إرسال البيانات النهائية (اسم المستخدم، كلمة السر الجديدة، والكود)
    context.read<LoginCubit>().forgetPassword(
      ForgetPasswordParameters(
        userName: _userNameController.text.trim(),
        password: _passwordController.text,
        otp: otp,
      ),
    );
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is SendOtpSuccess) {
            setState(() => _isOtpStep = true);
          } else if (state is LoginSuccess) {
            _showSnackBar("password_reset_success".tr(), Colors.green);
            Navigator.pop(context);
          } else if (state is LoginError) {
            _showSnackBar(state.message, Colors.red);
          }
        },
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                child: Column(
                  children: [
                    if (!_isOtpStep) _buildUserNameStep() else _buildOtpStep(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF1E88E5),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50), bottomRight: Radius.circular(50)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.reply_all, color: Colors.white, size: 40),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(width: 15),
              Text(
                _isOtpStep ? "Forget Password?" : "Forgot password?",
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // واجهة الخطوة الأولى: إدخال اسم المستخدم
  Widget _buildUserNameStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 10, bottom: 5),
          child: Text("User Name", style: TextStyle(color: Colors.black54)),
        ),
        _buildTextField(
          controller: _userNameController, 
          hint: "Enter your registered name", 
          keyboardType: TextInputType.text
        ),
        const SizedBox(height: 50),
        _buildButton("Next", _onNextPressed),
      ],
    );
  }

  Widget _buildOtpStep() {
    return Column(
      children: [
        const Text("Verify your identity", style: TextStyle(fontSize: 18, color: Colors.blueGrey)),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (index) => _buildOtpBox(index)),
        ),
        const SizedBox(height: 40),
        _buildLabelField("New Password"),
        _buildTextField(
          controller: _passwordController,
          hint: "New Password",
          isPassword: true,
          obscureText: _obscurePassword,
          onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
        const SizedBox(height: 20),
        _buildLabelField("Confirm New Password"),
        _buildTextField(
          controller: _confirmPasswordController,
          hint: "Confirm New Password",
          isPassword: true,
          obscureText: _obscureConfirmPassword,
          onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
        ),
        const SizedBox(height: 50),
        _buildButton("Ok", _onOkPressed),
      ],
    );
  }

  Widget _buildLabelField(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, bottom: 5),
        child: Text(label, style: const TextStyle(color: Colors.black54)),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggle,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black12),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          suffixIcon: isPassword ? IconButton(
            icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility),
            onPressed: onToggle,
          ) : null,
        ),
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 65,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        decoration: const InputDecoration(counterText: "", border: InputBorder.none),
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) _focusNodes[index + 1].requestFocus();
          if (value.isEmpty && index > 0) _focusNodes[index - 1].requestFocus();
        },
      ),
    );
  }

  Widget _buildButton(String text, VoidCallback onPressed) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        if (state is LoginLoading) return const CircularProgressIndicator();
        return SizedBox(
          width: double.infinity,
          height: 65,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E88E5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
              elevation: 4,
            ),
            child: Text(text, style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        );
      },
    );
  }
}
