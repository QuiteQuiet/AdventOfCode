import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/string.dart';

List<int> passDays(List<int> fish, int dayCount) {
  for (int days = 0; days < dayCount; days++) {

    List<int> newFish = List.filled(fish.length, 0);
    for (final (int i, int fishCount) in fish.indexed) {
      if (i == 0) {
        newFish[8] += fishCount;
        newFish[6] += fishCount;
      } else {
        newFish[i - 1] += fishCount;
      }
    }
    fish = newFish;
  }
  return fish;
}

void main() async {
  List<int> lanternfish = (await aoc.getInputString()).numbers();

  List<int> typesOfFish = List.filled(9, 0);
  lanternfish.forEach((fish) => typesOfFish[fish]++);


  typesOfFish = passDays(typesOfFish, 80);
  print("Part 1: ${typesOfFish.reduce((a, b) => a + b)}");
  typesOfFish = passDays(typesOfFish, 176);
  print("Part 2: ${typesOfFish.reduce((a, b) => a + b)}");
}
