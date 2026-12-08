import 'dart:math';

import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/int.dart';

int triangularNum(int s) => s * (s + 1) ~/ 2;
int triangularRoot(int p) => (sqrt(8 * p + 1) - 1) ~/ 2;

String getCharacter(String seed, int index) {
  if (seed.length > index) {
    return seed[index];
  }

  int offset = index - seed.length,
      root = triangularRoot(offset),
      step = root + 1,
      within = offset - triangularNum(root);
  return getCharacter(seed, 2 * step - 2 - within);
}

String password(String seed, int start, int length) =>
  0.to(length - 1).map((i) => getCharacter(seed, start + i)).join('');

void main() async {
  List<String> lines = await aoc.getInput();

  String seed = lines[0].split(' ')[1];
  int start = int.parse(lines[1].split(' ')[2]),
      length = int.parse(lines[2].split(' ')[2]);

  print('Part 1: ${password(seed, start - 1, length)}');
  print('Part 2: ${password(seed, start - 1 + 100000000000000, length)}');
}
