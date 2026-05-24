import 'dart:math';

import 'package:get/get.dart';

import '../constants/app_constants.dart';
import '../models/prize.dart';

enum SpinState { idle, spinning, done }

class SpinController extends GetxController {
  final userName = ''.obs;
  final userEmail = ''.obs;
  final attemptsLeft = kMaxAttempts.obs;
  final spinState = SpinState.idle.obs;
  final selectedPrizeIdx = 0.obs;
  final hasAlreadyPlayed = false.obs;
  final isSendingEmail = false.obs;
  final isEmailSent = false.obs;

  bool _emailFinalized = false;

  Prize get selectedPrize => kPrizes[selectedPrizeIdx.value];

  @override
  void onInit() {
    super.onInit();
    init();
  }

  Future<void> init() async {
    try {
      hasAlreadyPlayed.value = false;
    } catch (_) {}
  }

  int pickWeightedPrize() {
    final totalWeight = kPrizes.fold<int>(0, (sum, prize) => sum + prize.weight);
    final roll = Random().nextInt(totalWeight);

    var cumulative = 0;
    for (var i = 0; i < kPrizes.length; i++) {
      cumulative += kPrizes[i].weight;
      if (roll < cumulative) {
        return i;
      }
    }
    return 0;
  }

  Future<void> onSpinPressed() async {
    try {
      if (spinState.value == SpinState.spinning) {
        return;
      }
      if (attemptsLeft.value == 0) {
        return;
      }

      final targetIndex = pickWeightedPrize();
      selectedPrizeIdx.value = targetIndex;
      spinState.value = SpinState.spinning;
      attemptsLeft.value--;
    } catch (_) {}
  }

  Future<void> onAnimationEnd() async {
    try {
      spinState.value = SpinState.done;
      if (attemptsLeft.value == 0) {
        await Future<void>.delayed(const Duration(milliseconds: 1500));
        if (Get.currentRoute != '/result') {
          await Get.toNamed('/result');
        }
      }
    } catch (_) {}
  }

  Future<void> onConfirmPressed() async {
    try {
      await Get.toNamed('/result');
    } catch (_) {}
  }

  Future<void> sendEmailAndFinalize() async {
    try {
      if (_emailFinalized) {
        return;
      }
      _emailFinalized = true;
      isSendingEmail.value = true;

      isEmailSent.value = true;
    } catch (_) {
      isEmailSent.value = false;
    } finally {
      isSendingEmail.value = false;
    }
  }

  void resetForNewSpin() {
    spinState.value = SpinState.idle;
  }
}
