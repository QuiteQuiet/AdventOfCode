import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/grid.dart';

void main() async {
  Grid<String> trees = new Grid.string(await aoc.getInputString(), (e) => e);

  Stopwatch time = Stopwatch()..start();
  List<int> squares = [0, 0];
  trees.every((int x, int y, String t) {
    if (t == '.') return;

    for (int side = 1; x + side < trees.width && y + side < trees.height; side++) {
      int nx = x + side, ny = y + side;
      for (int rotation = 0; x - rotation >= 0 && ny + rotation < trees.height; rotation++) {
        if (trees.at(nx, y + rotation) == '#' &&
            trees.at(x - rotation, ny) == '#' &&
            trees.at(nx - rotation, ny + rotation) == '#' ) {
          squares[rotation == 0 ? 0 : 1]++;
        }
      }
    }
  });
  print('Part 1: ${squares[0]}');
  print('Part 2: ${squares[0] + squares[1]}');
  print(time.elapsed);
}
