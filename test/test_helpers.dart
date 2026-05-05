import 'package:flutter/material.dart';

/// Test helper utilities for Memory Master game tests

/// Creates a test pattern for a given grid size
List<Color> createTestPattern(int gridSize, {Color? baseColor}) {
  final colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.cyan,
    Colors.lime,
    Colors.indigo,
    Colors.amber,
  ];
  
  final pattern = <Color>[];
  for (int i = 0; i < gridSize * gridSize; i++) {
    pattern.add(baseColor ?? colors[i % colors.length]);
  }
  return pattern;
}

/// Creates a pattern with all the same color
List<Color> createUniformPattern(int gridSize, Color color) {
  return List.filled(gridSize * gridSize, color);
}

/// Creates a checkerboard pattern
List<Color> createCheckerboardPattern(int gridSize, Color color1, Color color2) {
  final pattern = <Color>[];
  for (int row = 0; row < gridSize; row++) {
    for (int col = 0; col < gridSize; col++) {
      final isEven = (row + col) % 2 == 0;
      pattern.add(isEven ? color1 : color2);
    }
  }
  return pattern;
}

/// Calculates accuracy between two patterns
double calculateAccuracy(List<Color> original, List<Color> current) {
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

/// Verifies that a pattern transformation is reversible
bool isTransformationReversible(
  List<Color> original,
  List<Color> Function(List<Color>, int) transform,
  List<Color> Function(List<Color>, int) reverse,
  int gridSize,
) {
  final transformed = transform(original, gridSize);
  final reversed = reverse(transformed, gridSize);
  return listsEqual(original, reversed);
}

/// Checks if two color lists are equal
bool listsEqual(List<Color> list1, List<Color> list2) {
  if (list1.length != list2.length) return false;
  for (int i = 0; i < list1.length; i++) {
    if (list1[i] != list2[i]) return false;
  }
  return true;
}

/// Creates a test scenario for level testing
class TestLevelScenario {
  final int level;
  final int gridSize;
  final int memorizationTime;
  final List<Color> pattern;
  final List<String> modifiers;

  TestLevelScenario({
    required this.level,
    required this.gridSize,
    required this.memorizationTime,
    required this.pattern,
    required this.modifiers,
  });
}

/// Test data factory
class TestDataFactory {
  static TestLevelScenario createLevel1Scenario() {
    return TestLevelScenario(
      level: 1,
      gridSize: 2,
      memorizationTime: 8,
      pattern: createTestPattern(2),
      modifiers: [],
    );
  }

  static TestLevelScenario createLevel50Scenario() {
    return TestLevelScenario(
      level: 50,
      gridSize: 3,
      memorizationTime: 14,
      pattern: createTestPattern(3),
      modifiers: ['moreColors'],
    );
  }

  static TestLevelScenario createLevel100Scenario() {
    return TestLevelScenario(
      level: 100,
      gridSize: 4,
      memorizationTime: 16,
      pattern: createTestPattern(4),
      modifiers: ['mirrorHorizontal', 'rotate90'],
    );
  }
}

