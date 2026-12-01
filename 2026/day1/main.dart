import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:collection/collection.dart';

void main() async {
  List<String> lines = await aoc.getInput();

  Map<int, int> counter = {};
  for (int thing in lines.map(int.parse)) {
    counter[thing] = (counter[thing] ?? 0) + 1;
  }

  List<int> order = counter.keys.sorted((a, b) => counter[b]! - counter[a]!);
  print('Part 1: ${order.sublist(0, 3).reduce((a, b) => a * b)}');
  print('Part 1: ${order.sublist(order.length - 3, order.length).reduce((a, b) => a * b)}');
}
