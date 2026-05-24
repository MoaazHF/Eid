import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/spin_controller.dart';
import '../theme/app_theme.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final SpinController _controller = Get.find<SpinController>();
  late final ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 4),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.selectedPrize.label != 'حظ أوفر') {
        _confettiController.play();
      }
      _controller.sendEmailAndFinalize();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Obx(
            () {
              final prize = _controller.selectedPrize;

              return Stack(
                alignment: Alignment.topCenter,
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: _confettiController,
                      colors: const [
                        kPrimaryOrange,
                        Colors.green,
                        Colors.blue,
                        Colors.yellow,
                      ],
                      blastDirectionality: BlastDirectionality.explosive,
                      numberOfParticles: 20,
                    ),
                  ),
                  Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                      child: Column(
                        children: [
                          Text(
                            prize.emoji,
                            style: GoogleFonts.tajawal(fontSize: 80),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'مبروك يا ${_controller.userName.value}! 🎉',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.tajawal(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: kTextDark,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'ربحت:',
                            style: GoogleFonts.tajawal(
                              fontSize: 16,
                              color: kTextGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            prize.label,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.tajawal(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: kPrimaryOrange,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: kCardWhite,
                              borderRadius: BorderRadius.circular(kRadiusCard),
                              boxShadow: const [
                                BoxShadow(
                                  color: kShadowColor,
                                  blurRadius: 16,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Text(
                              prize.emailText,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.tajawal(
                                fontSize: 17,
                                color: kTextDark,
                                height: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          _controller.isSendingEmail.value
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: kPrimaryOrange,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      'جاري إرسال الإيميل...',
                                      style: GoogleFonts.tajawal(
                                        color: kTextGrey,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                )
                              : Text(
                                  _controller.isEmailSent.value
                                      ? 'تم إرسال الإيميل ✅'
                                      : 'تعذر إرسال الإيميل، لكن جائزتك محفوظة ✅',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.tajawal(
                                    color: _controller.isEmailSent.value ? kSuccessGreen : kTextGrey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                          const SizedBox(height: 24),
                          Text(
                            'عيد مبارك وكل عام\nوأنتم بخير 🌙',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.tajawal(
                              fontSize: 14,
                              color: kTextGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
