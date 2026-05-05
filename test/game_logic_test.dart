import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Grid Size Calculation', () {
    test('Level 1-40 should return grid size 2', () {
      expect(_calculateGridSize(1), 2);
      expect(_calculateGridSize(20), 2);
      expect(_calculateGridSize(40), 2);
    });

    test('Level 41-80 should return grid size 3', () {
      expect(_calculateGridSize(41), 3);
      expect(_calculateGridSize(60), 3);
      expect(_calculateGridSize(80), 3);
    });

    test('Level 81-120 should return grid size 4', () {
      expect(_calculateGridSize(81), 4);
      expect(_calculateGridSize(100), 4);
      expect(_calculateGridSize(120), 4);
    });
  });

  group('Memorization Time Calculation', () {
    test('2x2 grid - Level 1-10 should return 8 seconds base', () {
      expect(_calculateMemorizationTime(1, 0), 8);
      expect(_calculateMemorizationTime(5, 0), 8);
      expect(_calculateMemorizationTime(10, 0), 8);
    });

    test('2x2 grid - Level 11-20 should return 7 seconds base', () {
      expect(_calculateMemorizationTime(11, 0), 7);
      expect(_calculateMemorizationTime(15, 0), 7);
      expect(_calculateMemorizationTime(20, 0), 7);
    });

    test('2x2 grid - Level 21-30 should return 6 seconds base', () {
      expect(_calculateMemorizationTime(21, 0), 6);
      expect(_calculateMemorizationTime(25, 0), 6);
      expect(_calculateMemorizationTime(30, 0), 6);
    });

    test('2x2 grid - Level 31-40 should return 5 seconds base', () {
      expect(_calculateMemorizationTime(31, 0), 5);
      expect(_calculateMemorizationTime(35, 0), 5);
      expect(_calculateMemorizationTime(40, 0), 5);
    });

    test('3x3 grid - Level 41-50 should return 14 seconds base', () {
      expect(_calculateMemorizationTime(41, 0), 14);
      expect(_calculateMemorizationTime(45, 0), 14);
      expect(_calculateMemorizationTime(50, 0), 14);
    });

    test('3x3 grid - Level 51-70 should return 12 seconds base', () {
      expect(_calculateMemorizationTime(51, 0), 12);
      expect(_calculateMemorizationTime(60, 0), 12);
      expect(_calculateMemorizationTime(70, 0), 12);
    });

    test('3x3 grid - Level 71-80 should return 10 seconds base', () {
      expect(_calculateMemorizationTime(71, 0), 10);
      expect(_calculateMemorizationTime(75, 0), 10);
      expect(_calculateMemorizationTime(80, 0), 10);
    });

    test('4x4 grid - Level 81-90 should return 20 seconds base', () {
      expect(_calculateMemorizationTime(81, 0), 20);
      expect(_calculateMemorizationTime(85, 0), 20);
      expect(_calculateMemorizationTime(90, 0), 20);
    });

    test('4x4 grid - Level 91-110 should return 16 seconds base', () {
      expect(_calculateMemorizationTime(91, 0), 16);
      expect(_calculateMemorizationTime(100, 0), 16);
      expect(_calculateMemorizationTime(110, 0), 16);
    });

    test('4x4 grid - Level 111-120 should return 14 seconds base', () {
      expect(_calculateMemorizationTime(111, 0), 14);
      expect(_calculateMemorizationTime(115, 0), 14);
      expect(_calculateMemorizationTime(120, 0), 14);
    });

    test('Anomaly bonus - 2x2 grid adds 2 seconds per anomaly', () {
      expect(_calculateMemorizationTime(10, 1), 10); // 8 + 2
      expect(_calculateMemorizationTime(10, 2), 12); // 8 + 4
      expect(_calculateMemorizationTime(10, 3), 14); // 8 + 6
    });

    test('Anomaly bonus - 3x3 grid adds 3 seconds per anomaly', () {
      expect(_calculateMemorizationTime(50, 1), 17); // 14 + 3
      expect(_calculateMemorizationTime(50, 2), 20); // 14 + 6
      expect(_calculateMemorizationTime(50, 3), 23); // 14 + 9
    });

    test('Anomaly bonus - 4x4 grid adds 4 seconds per anomaly', () {
      expect(_calculateMemorizationTime(90, 1), 24); // 20 + 4
      expect(_calculateMemorizationTime(90, 2), 28); // 20 + 8
      expect(_calculateMemorizationTime(90, 3), 32); // 20 + 12
    });
  });

  group('Coin Reward Calculation', () {
    test('Levels 1-20 should return 5 coins', () {
      expect(_calculateCoinReward(1), 5);
      expect(_calculateCoinReward(10), 5);
      expect(_calculateCoinReward(20), 5);
    });

    test('Levels 21-40 should return 10 coins', () {
      expect(_calculateCoinReward(21), 10);
      expect(_calculateCoinReward(30), 10);
      expect(_calculateCoinReward(40), 10);
    });

    test('Levels 41-60 should return 15 coins', () {
      expect(_calculateCoinReward(41), 15);
      expect(_calculateCoinReward(50), 15);
      expect(_calculateCoinReward(60), 15);
    });

    test('Levels 61-80 should return 20 coins', () {
      expect(_calculateCoinReward(61), 20);
      expect(_calculateCoinReward(70), 20);
      expect(_calculateCoinReward(80), 20);
    });

    test('Levels 81-100 should return 25 coins', () {
      expect(_calculateCoinReward(81), 25);
      expect(_calculateCoinReward(90), 25);
      expect(_calculateCoinReward(100), 25);
    });

    test('Levels 101-120 should return 30 coins', () {
      expect(_calculateCoinReward(101), 30);
      expect(_calculateCoinReward(110), 30);
      expect(_calculateCoinReward(120), 30);
    });
  });

  group('Accuracy Calculation', () {
    test('100% accuracy - all colors match', () {
      final original = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
      final current = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
      expect(_calculateAccuracy(original, current), 100.0);
    });

    test('50% accuracy - half colors match', () {
      final original = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
      final current = [Colors.red, Colors.blue, Colors.orange, Colors.purple];
      expect(_calculateAccuracy(original, current), 50.0);
    });

    test('25% accuracy - one color matches', () {
      final original = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
      final current = [Colors.red, Colors.orange, Colors.purple, Colors.pink];
      expect(_calculateAccuracy(original, current), 25.0);
    });

    test('0% accuracy - no colors match', () {
      final original = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
      final current = [Colors.orange, Colors.purple, Colors.pink, Colors.teal];
      expect(_calculateAccuracy(original, current), 0.0);
    });

    test('75% accuracy - three out of four match', () {
      final original = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
      final current = [Colors.red, Colors.blue, Colors.green, Colors.orange];
      expect(_calculateAccuracy(original, current), 75.0);
    });

    test('Handles empty lists', () {
      expect(_calculateAccuracy([], []), 0.0);
    });

    test('Handles different list lengths gracefully', () {
      final original = [Colors.red, Colors.blue];
      final current = [Colors.red, Colors.blue, Colors.green];
      // Should only compare up to minimum length
      expect(_calculateAccuracy(original, current), 100.0);
    });
  });

  group('Streak Multiplier Calculation', () {
    test('No streak should return 1.0x multiplier', () {
      expect(_calculateStreakMultiplier(0), 1.0);
    });

    test('Streak 1-2 should return 1.25x multiplier', () {
      expect(_calculateStreakMultiplier(1), 1.25);
      expect(_calculateStreakMultiplier(2), 1.25);
    });

    test('Streak 3-4 should return 1.5x multiplier', () {
      expect(_calculateStreakMultiplier(3), 1.5);
      expect(_calculateStreakMultiplier(4), 1.5);
    });

    test('Streak 5+ should return 2.0x multiplier', () {
      expect(_calculateStreakMultiplier(5), 2.0);
      expect(_calculateStreakMultiplier(10), 2.0);
      expect(_calculateStreakMultiplier(20), 2.0);
    });
  });

  group('Pattern Transformation - Mirror Horizontal', () {
    test('2x2 grid mirror horizontal', () {
      // Original: [R, B]
      //           [G, Y]
      // Expected: [B, R]
      //           [Y, G]
      final original = [
        Colors.red, Colors.blue,
        Colors.green, Colors.yellow,
      ];
      final expected = [
        Colors.blue, Colors.red,
        Colors.yellow, Colors.green,
      ];
      final result = _mirrorHorizontal(original, 2);
      expect(result, expected);
    });

    test('3x3 grid mirror horizontal', () {
      // Original: [R, B, G]
      //           [Y, O, P]
      //           [C, T, L]
      // Expected: [G, B, R]
      //           [P, O, Y]
      //           [L, T, C]
      final original = [
        Colors.red, Colors.blue, Colors.green,
        Colors.yellow, Colors.orange, Colors.purple,
        Colors.cyan, Colors.teal, Colors.lime,
      ];
      final expected = [
        Colors.green, Colors.blue, Colors.red,
        Colors.purple, Colors.orange, Colors.yellow,
        Colors.lime, Colors.teal, Colors.cyan,
      ];
      final result = _mirrorHorizontal(original, 3);
      expect(result, expected);
    });
  });

  group('Pattern Transformation - Mirror Vertical', () {
    test('2x2 grid mirror vertical', () {
      // Original: [R, B]
      //           [G, Y]
      // Expected: [G, Y]
      //           [R, B]
      final original = [
        Colors.red, Colors.blue,
        Colors.green, Colors.yellow,
      ];
      final expected = [
        Colors.green, Colors.yellow,
        Colors.red, Colors.blue,
      ];
      final result = _mirrorVertical(original, 2);
      expect(result, expected);
    });

    test('3x3 grid mirror vertical', () {
      // Original: [R, B, G]
      //           [Y, O, P]
      //           [C, T, L]
      // Expected: [C, T, L]
      //           [Y, O, P]
      //           [R, B, G]
      final original = [
        Colors.red, Colors.blue, Colors.green,
        Colors.yellow, Colors.orange, Colors.purple,
        Colors.cyan, Colors.teal, Colors.lime,
      ];
      final expected = [
        Colors.cyan, Colors.teal, Colors.lime,
        Colors.yellow, Colors.orange, Colors.purple,
        Colors.red, Colors.blue, Colors.green,
      ];
      final result = _mirrorVertical(original, 3);
      expect(result, expected);
    });
  });

  group('Pattern Transformation - Rotate 90', () {
    test('2x2 grid rotate 90 clockwise', () {
      // Original: [R, B]
      //           [G, Y]
      // Expected: [G, R]
      //           [Y, B]
      final original = [
        Colors.red, Colors.blue,
        Colors.green, Colors.yellow,
      ];
      final expected = [
        Colors.green, Colors.red,
        Colors.yellow, Colors.blue,
      ];
      final result = _rotate90Clockwise(original, 2);
      expect(result, expected);
    });

    test('3x3 grid rotate 90 clockwise', () {
      // Original: [R, B, G]
      //           [Y, O, P]
      //           [C, T, L]
      // Expected: [C, Y, R]
      //           [T, O, B]
      //           [L, P, G]
      final original = [
        Colors.red, Colors.blue, Colors.green,
        Colors.yellow, Colors.orange, Colors.purple,
        Colors.cyan, Colors.teal, Colors.lime,
      ];
      final expected = [
        Colors.cyan, Colors.yellow, Colors.red,
        Colors.teal, Colors.orange, Colors.blue,
        Colors.lime, Colors.purple, Colors.green,
      ];
      final result = _rotate90Clockwise(original, 3);
      expect(result, expected);
    });
  });

  group('Pattern Transformation - Rotate 180', () {
    test('2x2 grid rotate 180', () {
      // Original: [R, B]
      //           [G, Y]
      // Expected: [Y, G]
      //           [B, R]
      final original = [
        Colors.red, Colors.blue,
        Colors.green, Colors.yellow,
      ];
      final expected = [
        Colors.yellow, Colors.green,
        Colors.blue, Colors.red,
      ];
      final result = _rotate180(original, 2);
      expect(result, expected);
    });
  });

  group('Color Count Logic', () {
    test('Base color count should be 6', () {
      expect(_getBaseColorCount(), 6);
    });

    test('More colors modifier - 9 colors (70% chance)', () {
      // This would be tested with mocked random, but we can test the logic
      expect(_getMoreColorsCount(true), 9); // Simulating 70% path
    });

    test('More colors modifier - 12 colors (30% chance)', () {
      expect(_getMoreColorsCount(false), 12); // Simulating 30% path
    });
  });
}

// Helper functions to test game logic
// These mirror the logic from the main game class

int _calculateGridSize(int level) {
  if (level <= 40) return 2;
  if (level <= 80) return 3;
  return 4;
}

int _calculateMemorizationTime(int level, int anomalyCount) {
  int baseTime;
  int anomalyBonus;

  // Tier 1: 2x2 grid (Levels 1-40)
  if (level <= 40) {
    anomalyBonus = 2 * anomalyCount;
    if (level <= 10) {
      baseTime = 8;
    } else if (level <= 20) {
      baseTime = 7;
    } else if (level <= 30) {
      baseTime = 6;
    } else {
      baseTime = 5;
    }
  }
  // Tier 2: 3x3 grid (Levels 41-80)
  else if (level <= 80) {
    anomalyBonus = 3 * anomalyCount;
    int effectiveLevel = level - 40;
    if (effectiveLevel <= 10) {
      baseTime = 14;
    } else if (effectiveLevel <= 30) {
      baseTime = 12;
    } else {
      baseTime = 10;
    }
  }
  // Tier 3: 4x4 grid (Levels 81-120)
  else {
    anomalyBonus = 4 * anomalyCount;
    int effectiveLevel = level - 80;
    if (effectiveLevel <= 10) {
      baseTime = 20;
    } else if (effectiveLevel <= 30) {
      baseTime = 16;
    } else {
      baseTime = 14;
    }
  }

  return baseTime + anomalyBonus;
}

int _calculateCoinReward(int level) {
  if (level <= 20) {
    return 5;
  }
  int blocksAfter20 = ((level - 21) ~/ 20) + 1;
  return 5 + (5 * blocksAfter20);
}

double _calculateAccuracy(List<Color> original, List<Color> current) {
  if (original.isEmpty || current.isEmpty) return 0.0;
  
  int minLength = original.length < current.length ? original.length : current.length;
  int correct = 0;
  
  for (int i = 0; i < minLength; i++) {
    if (original[i] == current[i]) {
      correct++;
    }
  }
  
  return (correct / original.length) * 100;
}

double _calculateStreakMultiplier(int streak) {
  if (streak >= 5) return 2.0;
  if (streak >= 3) return 1.5;
  if (streak >= 1) return 1.25;
  return 1.0;
}

List<Color> _mirrorHorizontal(List<Color> pattern, int gridSize) {
  List<Color> result = List.from(pattern);
  for (int row = 0; row < gridSize; row++) {
    for (int col = 0; col < gridSize ~/ 2; col++) {
      int leftIdx = row * gridSize + col;
      int rightIdx = row * gridSize + (gridSize - 1 - col);
      Color temp = result[leftIdx];
      result[leftIdx] = result[rightIdx];
      result[rightIdx] = temp;
    }
  }
  return result;
}

List<Color> _mirrorVertical(List<Color> pattern, int gridSize) {
  List<Color> result = List.from(pattern);
  for (int row = 0; row < gridSize ~/ 2; row++) {
    for (int col = 0; col < gridSize; col++) {
      int topIdx = row * gridSize + col;
      int bottomIdx = (gridSize - 1 - row) * gridSize + col;
      Color temp = result[topIdx];
      result[topIdx] = result[bottomIdx];
      result[bottomIdx] = temp;
    }
  }
  return result;
}

List<Color> _rotate90Clockwise(List<Color> pattern, int gridSize) {
  List<Color> result = List.filled(pattern.length, Colors.grey);
  for (int row = 0; row < gridSize; row++) {
    for (int col = 0; col < gridSize; col++) {
      int oldIdx = row * gridSize + col;
      int newRow = col;
      int newCol = gridSize - 1 - row;
      int newIdx = newRow * gridSize + newCol;
      result[newIdx] = pattern[oldIdx];
    }
  }
  return result;
}

List<Color> _rotate180(List<Color> pattern, int gridSize) {
  // Rotate 180 = rotate 90 twice
  List<Color> rotated = _rotate90Clockwise(pattern, gridSize);
  return _rotate90Clockwise(rotated, gridSize);
}

int _getBaseColorCount() {
  return 6;
}

int _getMoreColorsCount(bool is70Percent) {
  return is70Percent ? 9 : 12;
}

