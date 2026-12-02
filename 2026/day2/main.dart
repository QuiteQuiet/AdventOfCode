import 'package:AdventOfCode/aoc_help/get.dart' as aoc;

void main() async {
  String program = await aoc.getInputString();

  List<String> waypoints = List.generate(100000, (i) => 'roygbv'[i % 6]);

  int start = 0;
  for (int step in program.runes) {
    start = waypoints.indexOf(String.fromCharCode(step), start + 1);
  }
  print('Part 1: $start');
  print('Part 2: ${program.length * 6 - 5}');
}
