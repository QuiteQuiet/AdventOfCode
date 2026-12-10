import 'dart:collection';
import 'dart:math';

import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/grid.dart';
import 'package:AdventOfCode/space.dart';
import 'package:collection/collection.dart';

int instructionFinder(Grid<String> maze, List<Point> robots, List<Map<Point, int>> weights) {
  int value(List<Point> r) => r.indexed.fold(0, (s, e) => max(s, weights[e.$1][e.$2]!));

  Map<String, int> shortestPath = {robots.toString(): 0};
  int getShortest(String path) => shortestPath[path] ?? 1000000;

  PriorityQueue<(List<Point>, int)> toWalk = PriorityQueue((a, b) => a.$2 - b.$2)
    ..add((robots, value(robots)));

  while (toWalk.isNotEmpty) {
    final (List<Point> next, int val) = toWalk.removeFirst();

    String path = next.toString();
    int shortest = getShortest(path);
    if (shortest + value(next) < val) {
      continue;
    }
    if (next.every((r) => maze.atPoint(r) == 'S')) {
      return val;
    }

    for (Point d in [Point(-1, 0), Point(1, 0), Point(0, -1), Point(0, 1)]) {
      List<Point> newRobots = [];
      for (Point robot in next) {
        Point newRobot = robot + d;
        newRobots.add(maze.atPoint(newRobot) == '#' ? robot : newRobot);
      }
      int tentativeScore = shortest + 1;
      String tmp = newRobots.toString();
      if (tentativeScore < getShortest(tmp)) {
        shortestPath[tmp] = tentativeScore;
        toWalk.add((newRobots, tentativeScore + value(newRobots)));
      }
    }
  }
  return -1;
}

(Point, Map<Point, int>) floodfill(Grid<String> maze, Point target) {
  Map<Point, int> weights = {};
  Point robot = Point(0, 0);
  Queue<(Point, int)> queue = Queue()..add((target, 0));
  while (queue.isNotEmpty) {
    final (Point next, int steps) = queue.removeFirst();

    if (weights.containsKey(next)) continue;
    if (maze.atPoint(next) == '@') robot = next;
    weights[next] = steps;

    maze.adjacent(next.xi, next.yi, (x, y, e) {
      if (e != '#') {
        queue.add((Point(x, y), steps + 1));
      }
    });
  }
  return (robot, weights);
}

void main() async {
  List<String> input = await aoc.getInput();

  List<Grid<String>> grids = [];
  List<String> tmp = [];
  for (String l in [...input, '']) {
    if (l.isNotEmpty) {
      tmp.add(l);
    } else {
      grids.add(Grid.string(tmp.join('\n'), (e) => e));
      tmp.clear();
    }
  }

  int part1 = 1, part2 = 1;
  for (Grid<String> maze in grids) {
    List<Point> robots = [], targets = [];
    List<Map<Point, int>> weights = [];

    maze.every((x, y, e) {
      if (e == 'S')
        targets.add(Point(x, y));
    });

    int stepsForMaze = 0;
    for (Point target in targets) {
      final (Point, Map<Point, int>) output = floodfill(maze, target);
      robots.add(output.$1);
      weights.add(output.$2);
      stepsForMaze += output.$2[output.$1]!;
    }
    part1 *= stepsForMaze;
    part2 *= instructionFinder(maze, robots, weights);
  }
  print('Part 1: $part1');
  print('Part 2: $part2');
}
