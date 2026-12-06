import 'dart:collection';

import 'package:AdventOfCode/aoc_help/get.dart' as aoc;
import 'package:AdventOfCode/space.dart';
import 'package:AdventOfCode/string.dart';

int Function(Map<int, Set<int>>, int, int) cacheFind() {
  Map<(int, int), int> cache = {};
  int find(Map<int, Set<int>> lights, int start, int goal) {
    if (cache.containsKey((start, goal))) {
      return cache[(start, goal)]!;
    }

    Queue<(int, int)> toVisit = Queue();
    toVisit.add((start, 0));
    Set<int> visited = Set();
    while (toVisit.isNotEmpty) {
      final (int cur, int steps) = toVisit.removeFirst();
      if (cur == goal) {
        return steps;
      }
      if (!visited.add(cur)) continue;
      for (int l in lights[cur]!) {
        if (!visited.contains(l)) {
          toVisit.add((l, steps + 1));
        }
      }
    }
    return -1;
  }
  return find;
}

void main() async {
  List<String> lines = await aoc.getInput();

  Map<int, Set<int>> lights = {};
  for (String line in lines) {
    List<int> numbers = line.numbers().map((n) => n.abs()).toList();
    List<int> connected = numbers.sublist(1);
    (lights[numbers[0]] ??= Set()).addAll(connected);
    for (int connection in connected) {
      (lights[connection] ??= Set()).add(numbers[0]);
    }
  }

  int Function(Map<int, Set<int>>, int, int) distance = cacheFind();

  List<int> corners = lights.keys.where((k) => lights[k]!.length == 2).toList();
  List<Map<int, int>> distanceFromCorner = [];
  for (int corner in corners) {
    distanceFromCorner.add({});
    for (int light in lights.keys) {
      distanceFromCorner.last[light] = distance(lights, corner, light);
    }
  }

  int center = -1;
  for (int light in lights.keys) {
    int steps = distanceFromCorner[0][light]!;
    if (distanceFromCorner.every((map) => map[light]! == steps)) {
      center = light;
      break;
    }
  }
  print('Part 1: $center');

  List<Point> triangulate(Map<int, Set<int>> lights, int position, List<(Point, int)> others) {
    List<Point> points = [];
    List<(Point, int)> known = [
      (Point(47, 30), distance(lights, 1, position)),
      (Point(29, 59), distance(lights, 2, position)),
      (Point(56, 35), distance(lights, 3, position)),
    ];
    others.forEach((e) => known.add((e.$1, distance(lights, e.$2, position))));

    for (int x = 0; x < 100; x++) {
      for (int y = 0; y < 100; y++) {
        Point cur = Point(x, y);
        if (known.every((e) => e.$1.manhattanDist(cur) == e.$2)) {
          points.add(cur);
        }
      }
    }
    return points;
  }

  List<(Point, int)> others = [];
  for (int light in lights.keys) {
    List<Point> options = triangulate(lights, light, others);
    if (options.length == 1) {
      others.add((options.first, light));
      break; // my input only needs a single extra
    }
  }
  print('Part 2: ${triangulate(lights, 2026, others).first.rawString()}');
}
