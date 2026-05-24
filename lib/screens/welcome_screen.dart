import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/spin_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/robin_button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final SpinController _controller = Get.find<SpinController>();

  Worker? _playedWorker;
  bool _dialogShown = false;

  @override
  void initState() {
    super.initState();
    _playedWorker = ever<bool>(_controller.hasAlreadyPlayed, (played) {
      if (played) {
        _showAlreadyPlayedDialog();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.hasAlreadyPlayed.value) {
        _showAlreadyPlayedDialog();
      }
    });
  }

  @override
  void dispose() {
    _playedWorker?.dispose();
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _showAlreadyPlayedDialog() async {
    try {
      if (_dialogShown || !mounted) {
        return;
      }
      _dialogShown = true;

      await Get.dialog<void>(
        PopScope(
          canPop: false,
          child: AlertDialog(
            backgroundColor: kCardWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadiusCard),
            ),
            content: Text(
              'لقد استخدمت عيديتك بالفعل 🎁\nعيد مبارك وكل عام وأنتم بخير!',
              textAlign: TextAlign.center,
              style: GoogleFonts.tajawal(
                fontSize: 18,
                color: kTextDark,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              SizedBox(
                width: double.infinity,
                child: RobinButton(
                  text: 'حسناً',
                  onPressed: () {
                    SystemNavigator.pop();
                  },
                ),
              ),
            ],
          ),
        ),
        barrierDismissible: false,
      );
    } catch (_) {}
  }

  InputDecoration _fieldDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.tajawal(
        color: kTextGrey,
        fontSize: 15,
      ),
      filled: true,
      fillColor: kCardWhite,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusButton),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusButton),
        borderSide: const BorderSide(color: kPrimaryOrange, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'ROBIN',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.tajawal(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: kPrimaryOrange,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '🌙 عيد الأضحى مبارك',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.tajawal(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: kTextDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'اللي بيلف بياخد 🎁',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.tajawal(
                      fontSize: 16,
                      color: kTextGrey,
                    ),
                  ),
                  const SizedBox(height: 28),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    style: GoogleFonts.tajawal(
                      fontSize: 16,
                      color: kTextDark,
                    ),
                    decoration: _fieldDecoration('اسمك'),
                    validator: (value) {
                      final text = (value ?? '').trim();
                      if (text.isEmpty) {
                        return 'من فضلك اكتب اسمك';
                      }
                      if (text.length < 2) {
                        return 'الاسم يجب أن يكون حرفين على الأقل';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    style: GoogleFonts.tajawal(
                      fontSize: 16,
                      color: kTextDark,
                    ),
                    decoration: _fieldDecoration('إيميلك'),
                    validator: (value) {
                      final text = (value ?? '').trim();
                      if (text.isEmpty) {
                        return 'من فضلك اكتب الإيميل';
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (!emailRegex.hasMatch(text)) {
                        return 'صيغة الإيميل غير صحيحة';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  RobinButton(
                    text: 'العب واكسب هديتك 🎡',
                    onPressed: () {
                      final valid = _formKey.currentState?.validate() ?? false;
                      if (!valid) {
                        return;
                      }

                      _controller.userName.value = _nameController.text.trim();
                      _controller.userEmail.value = _emailController.text.trim();
                      Get.toNamed('/spin');
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
