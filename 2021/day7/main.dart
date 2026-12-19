import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/string.dart';

int sum(int n) => (n * (n + 1) / 2).toInt();

int getFuel(List<int> crabs, int start, int end, int Function(int) consumption) {
  int best = 0xFFFFFFF;
  for (int i = start; i < end; i++) {
    int fuelRequired = crabs.fold(0, (s, c) => s + consumption((c - i).abs()));
    if (fuelRequired < best) {
      best = fuelRequired;
    }
  }
  return best;
}

void main() async {
  List<int> crabs = (await aoc.getInputString()).numbers()..sort();

  int middle = crabs[crabs.length ~/ 2];
  print('Part 1: ${getFuel(crabs, middle ~/ 2, middle * 2, (n) => n)}');
  print('Part 2: ${getFuel(crabs, middle ~/ 2, middle * 2, sum)}');
}
