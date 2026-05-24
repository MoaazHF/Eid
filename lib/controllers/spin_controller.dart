import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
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
  final AudioPlayer _spinningPlayer = AudioPlayer();
  final AudioPlayer _resultPlayer = AudioPlayer();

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
      await _playSpinningSound();
    } catch (_) {}
  }

  Future<void> onAnimationEnd() async {
    try {
      spinState.value = SpinState.done;
      await _stopSpinningSound();
      await _playResultSound();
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

  Future<void> _playSpinningSound() async {
    try {
      await _spinningPlayer.stop();
      await _spinningPlayer.setReleaseMode(ReleaseMode.loop);
      await _spinningPlayer.play(AssetSource('sounds/spinning.mp3'));
    } catch (_) {}
  }

  Future<void> _stopSpinningSound() async {
    try {
      await _spinningPlayer.stop();
    } catch (_) {}
  }

  Future<void> _playResultSound() async {
    try {
      await _resultPlayer.stop();
      await _resultPlayer.setReleaseMode(ReleaseMode.release);
      await _resultPlayer.play(AssetSource('sounds/result.mp3'));
    } catch (_) {}
  }

  @override
  void onClose() {
    _spinningPlayer.dispose();
    _resultPlayer.dispose();
    super.onClose();
  }
}
