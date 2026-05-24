import 'package:flutter_test/flutter_test.dart';

import 'package:eid_spinwheel/models/prize.dart';

void main() {
  test('مجموع الأوزان يساوي 100', () {
    final totalWeight = kPrizes.fold<int>(0, (sum, prize) => sum + prize.weight);
    expect(totalWeight, 100);
  });
}
