import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/int.dart';

Set<String> letters(String code, int start, int size) {
  Set<String> chars = Set();
  for (int i in start.to(code.length, step: size)) {
    if (i >= code.length) break;
    chars.add(code[i]);
  }
  return chars;
}

int shortestSubstring(String code) {
 for (int size in 1.to(code.length)) {
    bool ideal = false;
    for (int pos = 0; pos < size; pos++) {
      if ((letters(code, pos, size)..remove('?')).length > 1) {
        ideal = true;
        break;
      }
    }
    if (!ideal) {
      return size;
    }
  }
  return -1;
}

void main() async {
  List<String> lines = await aoc.getInput();

  print('Part 1: ${lines.fold(0, (shortest, code) => shortest += shortestSubstring(code))}');
  print('Part 2: ${shortestSubstring(lines.join(''))}');
}
