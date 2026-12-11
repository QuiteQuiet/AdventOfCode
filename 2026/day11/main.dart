import 'dart:math';

import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/string.dart';

void main() async {
  List<String> input = await aoc.getInput();

  List<(int Function(int), int, String)> program = [], inverse = [];
  for (String instruction in input) {
    List<String> line = instruction.split(' ');
    if (line[3] == '+') {
      int a = line[4].toInt(),
          b = line.length > 5 ? line[8].toInt() : 0;
      String cmp = line.length > 5 ? line[7] : '';

      program.add(((int n) => a + n, b, cmp));
      inverse.add(((int n) => n - a, b, cmp));
    } else {
      int a = line[2].toInt(),
          b = line.length > 5 ? line[8].toInt() : 0;
      String cmp = line.length > 5 ? line[7] : '';

      program.add(((int n) => a - n, b, cmp));
      inverse.add(((int n) => a - n, b, cmp));
    }
  }

  int acc = 2026;

  program.forEach((f) {
    switch (f.$3) {
      case '<': if (acc < f.$2) acc = f.$1(acc);
      case '>': if (acc > f.$2)  acc = f.$1(acc);
      default: acc = f.$1(acc);
    }
  });
  print('Part 1: $acc');

  List<(int, int)> ranges = [(2026, 2026)];
  for (final instr in inverse.reversed) {
    List<(int, int)> newRanges = [];

    for (final (int, int) range in ranges) {
      List<int> newValues = [instr.$1(range.$1), instr.$1(range.$2)]..sort();
      switch (instr.$3) {
        case '<':
          int divider = instr.$2!;
          newRanges.add((newValues.first, min(newValues.last, divider - 1)));
          newRanges.add((max(range.$1, divider), range.$2));

        case '>':
          int divider = instr.$2!;
          newRanges.add((max(newValues.first, divider + 1), newValues.last));
          newRanges.add((range.$1, min(range.$2, divider)));

        default:
          newRanges.add((newValues.first, newValues.last));
      }
    }
    newRanges..sort((a, b) => a.$1 - b.$1);
    ranges..clear()..add(newRanges.first);
    for (final (int, int) range in newRanges.skip(1)) {
      if (range.$1 > range.$2) continue;

      (int, int) prev = ranges.last;

      if (range.$1 <= ranges.last.$2 + 1 && range.$2 >= prev.$1 - 1) {
        ranges.last = (min(range.$1, prev.$1), max(range.$2, prev.$2));
      } else {
        ranges.add(range);
      }
    }
  }

  print('Part 2: ${ranges.fold(0, (s,  r) => s + 1 + r.$2 - r.$1)}');
}
