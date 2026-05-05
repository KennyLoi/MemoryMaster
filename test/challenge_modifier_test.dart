import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Challenge Modifier Tests', () {
    group('Mirror Horizontal Transformation', () {
      test('2x2 grid - simple mirror', () {
        final pattern = [
          Colors.red, Colors.blue,
          Colors.green, Colors.yellow,
        ];
        final expected = [
          Colors.blue, Colors.red,
          Colors.yellow, Colors.green,
        ];
        final result = mirrorHorizontal(pattern, 2);
        expect(result, expected);
      });

      test('3x3 grid - mirror preserves center column', () {
        final pattern = [
          Colors.red, Colors.blue, Colors.green,
          Colors.yellow, Colors.orange, Colors.purple,
          Colors.cyan, Colors.teal, Colors.lime,
        ];
        final result = mirrorHorizontal(pattern, 3);
        
        // Center column should remain unchanged
        expect(result[1], Colors.blue);
        expect(result[4], Colors.orange);
        expect(result[7], Colors.teal);
        
        // Corners should swap
        expect(result[0], Colors.green);
        expect(result[2], Colors.red);
      });

      test('4x4 grid - mirror horizontal', () {
        final colors = [
          Colors.red, Colors.blue, Colors.green, Colors.yellow,
          Colors.orange, Colors.purple, Colors.pink, Colors.teal,
          Colors.cyan, Colors.lime, Colors.indigo, Colors.amber,
          Colors.brown, Colors.grey, Colors.deepOrange, Colors.deepPurple,
        ];
        final pattern = List.generate(16, (i) => colors[i % colors.length]);
        final result = mirrorHorizontal(pattern, 4);
        
        // Verify symmetry
        for (int row = 0; row < 4; row++) {
          expect(result[row * 4 + 0], pattern[row * 4 + 3]);
          expect(result[row * 4 + 3], pattern[row * 4 + 0]);
        }
      });
    });

    group('Mirror Vertical Transformation', () {
      test('2x2 grid - simple vertical mirror', () {
        final pattern = [
          Colors.red, Colors.blue,
          Colors.green, Colors.yellow,
        ];
        final expected = [
          Colors.green, Colors.yellow,
          Colors.red, Colors.blue,
        ];
        final result = mirrorVertical(pattern, 2);
        expect(result, expected);
      });

      test('3x3 grid - mirror preserves center row', () {
        final pattern = [
          Colors.red, Colors.blue, Colors.green,
          Colors.yellow, Colors.orange, Colors.purple,
          Colors.cyan, Colors.teal, Colors.lime,
        ];
        final result = mirrorVertical(pattern, 3);
        
        // Center row should remain unchanged
        expect(result[3], Colors.yellow);
        expect(result[4], Colors.orange);
        expect(result[5], Colors.purple);
        
        // Top and bottom rows should swap
        expect(result[0], Colors.cyan);
        expect(result[6], Colors.red);
      });
    });

    group('Rotate 90 Clockwise', () {
      test('2x2 grid - rotate 90 clockwise', () {
        final pattern = [
          Colors.red, Colors.blue,
          Colors.green, Colors.yellow,
        ];
        final expected = [
          Colors.green, Colors.red,
          Colors.yellow, Colors.blue,
        ];
        final result = rotate90Clockwise(pattern, 2);
        expect(result, expected);
      });

      test('3x3 grid - rotate 90 clockwise', () {
        final pattern = [
          Colors.red, Colors.blue, Colors.green,
          Colors.yellow, Colors.orange, Colors.purple,
          Colors.cyan, Colors.teal, Colors.lime,
        ];
        final result = rotate90Clockwise(pattern, 3);
        
        // After clockwise rotation:
        // Original:     Result:
        // R B G         C Y R
        // Y O P    ->   T O B
        // C T L         L P G
        
        // Top-left (C) should become top-left
        expect(result[0], Colors.cyan);
        // Top-right (R) should be at top-right
        expect(result[2], Colors.red);
        // Bottom-left (L) should be at bottom-left
        expect(result[6], Colors.lime);
        // Bottom-right (G) should be at bottom-right
        expect(result[8], Colors.green);
      });

      test('Rotate 90 four times returns to original', () {
        final List<Color> pattern = [
          Colors.red, Colors.blue, Colors.green,
          Colors.yellow, Colors.orange, Colors.purple,
          Colors.cyan, Colors.teal, Colors.lime,
        ];
        
        List<Color> result = List.from(pattern);
        for (int i = 0; i < 4; i++) {
          result = rotate90Clockwise(result, 3);
        }
        
        expect(result, pattern);
      });
    });

    group('Rotate 180', () {
      test('2x2 grid - rotate 180', () {
        final pattern = [
          Colors.red, Colors.blue,
          Colors.green, Colors.yellow,
        ];
        final expected = [
          Colors.yellow, Colors.green,
          Colors.blue, Colors.red,
        ];
        final result = rotate180(pattern, 2);
        expect(result, expected);
      });

      test('Rotate 180 twice returns to original', () {
        final pattern = [
          Colors.red, Colors.blue, Colors.green,
          Colors.yellow, Colors.orange, Colors.purple,
          Colors.cyan, Colors.teal, Colors.lime,
        ];
        
        var result = rotate180(pattern, 3);
        result = rotate180(result, 3);
        
        expect(result, pattern);
      });
    });

    group('Multiple Transformations', () {
      test('Mirror horizontal then vertical equals rotate 180', () {
        final pattern = [
          Colors.red, Colors.blue,
          Colors.green, Colors.yellow,
        ];
        
        final mirrorH = mirrorHorizontal(pattern, 2);
        final mirrorHV = mirrorVertical(mirrorH, 2);
        final rotate = rotate180(pattern, 2);
        
        expect(mirrorHV, rotate);
      });

      test('Rotate 90 clockwise then anticlockwise returns original', () {
        final pattern = [
          Colors.red, Colors.blue, Colors.green,
          Colors.yellow, Colors.orange, Colors.purple,
          Colors.cyan, Colors.teal, Colors.lime,
        ];
        
        var result = rotate90Clockwise(pattern, 3);
        result = rotate90Anticlockwise(result, 3);
        
        expect(result, pattern);
      });
    });
  });
}

// Helper functions for transformations

List<Color> mirrorHorizontal(List<Color> pattern, int gridSize) {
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

List<Color> mirrorVertical(List<Color> pattern, int gridSize) {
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

List<Color> rotate90Clockwise(List<Color> pattern, int gridSize) {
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

List<Color> rotate90Anticlockwise(List<Color> pattern, int gridSize) {
  // Anticlockwise = 3 clockwise rotations
  List<Color> result = pattern;
  for (int i = 0; i < 3; i++) {
    result = rotate90Clockwise(result, gridSize);
  }
  return result;
}

List<Color> rotate180(List<Color> pattern, int gridSize) {
  return rotate90Clockwise(rotate90Clockwise(pattern, gridSize), gridSize);
}

