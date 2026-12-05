import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/int.dart';
import 'package:AdventOfCode/string.dart';

import 'package:trotter/trotter.dart';

int execute(int display, (String, int, int?) op) {
  switch (op.$1) {
    case '+':
      return display * 10 + op.$2;
    case '*':
      return display * op.$2;
    case '/' || 'bksp':
      return display ~/ op.$2;
    case 'oct':
      return display.toRadixString(8).toInt();
    case '->':
      List<int> digits = [];
      while (display > 0) {
        int digit = display % 10;
        if (digit == op.$2) digit = op.$3!;
        digits.add(digit);
        display ~/= 10;
      }
      if (digits.isEmpty) {
        if (display == op.$2) display = op.$3!;
        digits.add(display);
      }
      display = digits.reversed.join('').toInt();
      return display < 0 ? 0 : display;
  }
  return -1;
}

void main() async {
  List<String> input = (await aoc.getInputString()).split(' ');
  List<(String, int, int?)> buttons = [];
  for (String b in input) {
    b = b.trim();
    if (b.contains('*') || b.contains('/')) {
      buttons.add((b[1], b[2].toInt(), null));
    } else if (b.contains('->')) {
      buttons.add(('->', b[1].toInt(), b[4].toInt()));
    } else if (b.contains('oct') || b.contains('bksp')) {
      buttons.add((b.substring(1, b.length - 1), 10, null));
    } else {
      buttons.add(('+', b[1].toInt(), null));
    }
  }

  Set<int> possible = {0};

  // Could be folded into the part 2 below but one number fails to
  // find and I can't bother to figure out why.
  for (int presses in 1.to(3)) {
    for (final sequence in Amalgams(presses, buttons)()) {
      int display = 0;
      for ((String, int, int?) button in sequence) {
        display = execute(display, button);
        possible.add(display);
      }
    }
  }
  print('Part 1: ${possible.reduce((a, b) => a + b)}');

  possible.clear();
  Map<int, List<(String, int, int?)>> options = {0: List.from(buttons)};
  int display = 0;
  while (true) {
    while (options[display] == null || options[display]!.isEmpty) {
      options.remove(display);
      if (options.isEmpty) break;
      display = options.keys.first;
    }
    if (options.isEmpty) break;

    (String, int, int?) next = options[display]!.removeLast();

    int result = execute(display, next);
    if (result < 10000) display = result;
    if (possible.add(display)) {
      options[display] = List.from(buttons);
    }
  }
  print('Part 2: ${possible.reduce((a, b) => a + b)}');
}
