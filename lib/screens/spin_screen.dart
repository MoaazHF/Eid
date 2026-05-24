import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/spin_controller.dart';
import '../models/prize.dart';
import '../theme/app_theme.dart';
import '../widgets/attempt_indicator.dart';
import '../widgets/robin_button.dart';

class SpinScreen extends StatefulWidget {
  const SpinScreen({super.key});

  @override
  State<SpinScreen> createState() => _SpinScreenState();
}

class _SpinScreenState extends State<SpinScreen> {
  final SpinController _controller = Get.find<SpinController>();
  final StreamController<int> _wheelController = StreamController<int>.broadcast();

  @override
  void dispose() {
    _wheelController.close();
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    try {
      final state = _controller.spinState.value;
      if (state == SpinState.spinning) {
        return false;
      }

      if (state == SpinState.done && _controller.attemptsLeft.value > 0) {
        final shouldExit = await Get.dialog<bool>(
              AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kRadiusCard),
                ),
                title: Text(
                  'تأكيد الخروج',
                  style: GoogleFonts.tajawal(
                    fontWeight: FontWeight.w700,
                    color: kTextDark,
                  ),
                ),
                content: Text(
                  'لسه عندك محاولات متبقية. هل تريد الرجوع؟',
                  style: GoogleFonts.tajawal(
                    color: kTextGrey,
                    fontSize: 16,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Get.back(result: false),
                    child: Text(
                      'إلغاء',
                      style: GoogleFonts.tajawal(color: kTextGrey),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Get.back(result: true),
                    child: Text(
                      'رجوع',
                      style: GoogleFonts.tajawal(
                        color: kPrimaryOrange,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ) ??
            false;

        if (shouldExit) {
          _controller.resetForNewSpin();
        }

        return shouldExit;
      }

      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final state = _controller.spinState.value;
        final isSpinning = state == SpinState.spinning;
        final isDone = state == SpinState.done;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) {
              return;
            }
            final allow = await _onWillPop();
            if (allow) {
              Get.back<void>();
            }
          },
          child: Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              centerTitle: true,
              title: Text(
                'عيدية عيد الأضحى 🌙',
                style: GoogleFonts.tajawal(
                  fontWeight: FontWeight.w700,
                  color: kTextDark,
                ),
              ),
              leading: IconButton(
                onPressed: isSpinning
                    ? null
                    : () async {
                        final allow = await _onWillPop();
                        if (allow) {
                          Get.back<void>();
                        }
                      },
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  children: [
                    AttemptIndicator(attemptsLeft: _controller.attemptsLeft.value),
                    const SizedBox(height: 24),
                    Expanded(
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: kCardWhite,
                            borderRadius: BorderRadius.circular(kRadiusCard),
                            boxShadow: const [
                              BoxShadow(
                                color: kShadowColor,
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: FortuneWheel(
                            selected: _wheelController.stream,
                            animateFirst: false,
                            duration: const Duration(seconds: 4),
                            onAnimationEnd: () {
                              _controller.onAnimationEnd();
                            },
                            items: kPrizes
                                .map(
                                  (prize) => FortuneItem(
                                    style: FortuneItemStyle(
                                      color: prize.color,
                                      borderColor: Colors.white,
                                      borderWidth: 2,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Text(
                                        prize.label,
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.tajawal(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ),
                    RobinButton(
                      text: 'لف! 🎡',
                      onPressed: isSpinning
                          ? null
                          : () async {
                              await _controller.onSpinPressed();
                              if (_controller.spinState.value == SpinState.spinning) {
                                _wheelController.add(_controller.selectedPrizeIdx.value);
                              }
                            },
                    ),
                    const SizedBox(height: 12),
                    if (isDone && !isSpinning)
                      RobinButton(
                        text: 'تأكيد هديتي ✅',
                        onPressed: isSpinning ? null : _controller.onConfirmPressed,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
