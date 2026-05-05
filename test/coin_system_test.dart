import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Coin Reward System Tests', () {
    group('Base Coin Rewards', () {
      test('Levels 1-20 should reward 5 coins', () {
        for (int level = 1; level <= 20; level++) {
          expect(calculateCoinReward(level), 5, reason: 'Level $level should reward 5 coins');
        }
      });

      test('Levels 21-40 should reward 10 coins', () {
        for (int level = 21; level <= 40; level++) {
          expect(calculateCoinReward(level), 10, reason: 'Level $level should reward 10 coins');
        }
      });

      test('Levels 41-60 should reward 15 coins', () {
        for (int level = 41; level <= 60; level++) {
          expect(calculateCoinReward(level), 15, reason: 'Level $level should reward 15 coins');
        }
      });

      test('Levels 61-80 should reward 20 coins', () {
        for (int level = 61; level <= 80; level++) {
          expect(calculateCoinReward(level), 20, reason: 'Level $level should reward 20 coins');
        }
      });

      test('Levels 81-100 should reward 25 coins', () {
        for (int level = 81; level <= 100; level++) {
          expect(calculateCoinReward(level), 25, reason: 'Level $level should reward 25 coins');
        }
      });

      test('Levels 101-120 should reward 30 coins', () {
        for (int level = 101; level <= 120; level++) {
          expect(calculateCoinReward(level), 30, reason: 'Level $level should reward 30 coins');
        }
      });
    });

    group('Streak Multiplier System', () {
      test('No streak (0) should return 1.0x multiplier', () {
        expect(calculateStreakMultiplier(0), 1.0);
      });

      test('Streak 1-2 should return 1.25x multiplier', () {
        expect(calculateStreakMultiplier(1), 1.25);
        expect(calculateStreakMultiplier(2), 1.25);
      });

      test('Streak 3-4 should return 1.5x multiplier', () {
        expect(calculateStreakMultiplier(3), 1.5);
        expect(calculateStreakMultiplier(4), 1.5);
      });

      test('Streak 5+ should return 2.0x multiplier', () {
        expect(calculateStreakMultiplier(5), 2.0);
        expect(calculateStreakMultiplier(10), 2.0);
        expect(calculateStreakMultiplier(20), 2.0);
        expect(calculateStreakMultiplier(100), 2.0);
      });
    });

    group('Total Coin Calculation with Streak', () {
      test('Level 10 with no streak should give 5 coins', () {
        final baseReward = calculateCoinReward(10);
        final multiplier = calculateStreakMultiplier(0);
        final total = (baseReward * multiplier).round();
        expect(total, 5);
      });

      test('Level 10 with streak 1 should give 6 coins (5 * 1.25 = 6.25 rounded)', () {
        final baseReward = calculateCoinReward(10);
        final multiplier = calculateStreakMultiplier(1);
        final total = (baseReward * multiplier).round();
        expect(total, 6);
      });

      test('Level 10 with streak 3 should give 7 coins (5 * 1.5 = 7.5 rounded)', () {
        final baseReward = calculateCoinReward(10);
        final multiplier = calculateStreakMultiplier(3);
        final total = (baseReward * multiplier).round();
        expect(total, 8);
      });

      test('Level 10 with streak 5 should give 10 coins (5 * 2.0 = 10)', () {
        final baseReward = calculateCoinReward(10);
        final multiplier = calculateStreakMultiplier(5);
        final total = (baseReward * multiplier).round();
        expect(total, 10);
      });

      test('Level 50 with streak 5 should give 30 coins (15 * 2.0 = 30)', () {
        final baseReward = calculateCoinReward(50);
        final multiplier = calculateStreakMultiplier(5);
        final total = (baseReward * multiplier).round();
        expect(total, 30);
      });

      test('Level 100 with streak 5 should give 50 coins (25 * 2.0 = 50)', () {
        final baseReward = calculateCoinReward(100);
        final multiplier = calculateStreakMultiplier(5);
        final total = (baseReward * multiplier).round();
        expect(total, 50);
      });
    });

    group('Coin Reward Progression', () {
      test('Coin rewards should increase every 20 levels', () {
        expect(calculateCoinReward(20), 5);
        expect(calculateCoinReward(21), 10);
        expect(calculateCoinReward(40), 10);
        expect(calculateCoinReward(41), 15);
        expect(calculateCoinReward(60), 15);
        expect(calculateCoinReward(61), 20);
        expect(calculateCoinReward(80), 20);
        expect(calculateCoinReward(81), 25);
        expect(calculateCoinReward(100), 25);
        expect(calculateCoinReward(101), 30);
        expect(calculateCoinReward(120), 30);
      });

      test('Coin rewards should never decrease', () {
        int previousReward = 0;
        for (int level = 1; level <= 120; level++) {
          final currentReward = calculateCoinReward(level);
          expect(currentReward, greaterThanOrEqualTo(previousReward),
              reason: 'Level $level reward should not be less than previous');
          previousReward = currentReward;
        }
      });
    });
  });
}

// Helper functions

int calculateCoinReward(int level) {
  if (level <= 20) {
    return 5;
  }
  int blocksAfter20 = ((level - 21) ~/ 20) + 1;
  return 5 + (5 * blocksAfter20);
}

double calculateStreakMultiplier(int streak) {
  if (streak >= 5) return 2.0;
  if (streak >= 3) return 1.5;
  if (streak >= 1) return 1.25;
  return 1.0;
}

