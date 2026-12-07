

import 'dart:math';

/// Package for helper classes relates to 2d and 3d calculations
/// like distance and relative positions.

class Point {
  num _x, _y;
  late int _hash;

  num get xn => _x;
  num get yn => _y;
  int get xi => _x.toInt();
  int get yi => _y.toInt();

  /// A point in space. Can be either be discrete point or floating
  /// points.
  Point(this._x, this._y) {
    _hash = Object.hash(_x, _y);
  }

  @override
  bool operator==(Object o) => o is Point && _x == o._x && _y == o._y;
  @override
  int get hashCode => _hash;
  @override
  String toString() => 'P($_x, $_y)';
  String rawString() => '$_x,$_y';

  Point operator+(dynamic o) {
    if (o is Point) return Point(_x + o._x, _y + o._y);
    if (o is num) return Point(_x + o, _y + o);
    throw TypeError();
  }
  Point operator-(dynamic o) {
    if (o is Point) return Point(_x - o._x, _y - o._y);
    if (o is num) return Point(_x - o, _y - o);
    throw TypeError();
  }
  Point operator*(num o) => Point(_x * o, _y * o);
  Point operator/(num o) => Point(_x / o, _y / o);

  /// Euclidian distance between two points.
  num euclidianDist(Point o) => sqrt(pow(_x- o._x, 2) + pow(_y - o._y, 2));

  /// Manhattan distance between two points.
  int manhattanDist(Point o) => ((_x - o._x).abs() + (_y - o._y).abs()).toInt();

  /// Area of the rectangle the two points define.
  int area(Point o) => (((_x - o._x).abs() + 1) * ((_y - o._y).abs() + 1)).toInt();
}

class Line {
  Point _a, _b;

  /// The f(x) => y = mx + b function that defines the line.
  /// Call to get the y coordinate on the line for a given x.
  late num Function(num x) findY;

  Line(this._a, this._b) {
    num m = (_a._y - _b._y) / (_a._x - _b._x);
    num b = _a._y - m * _a._x;
    findY = (num x) => x * m + b;
  }

  /// Returns true if the point is on the line
  bool contains(Point p) => p._y == findY(p._x);
}

class Vector {
  late List<num> origin, direction;
  Vector(or, dir) {
    this.origin = List.from(or);
    this.direction = List.from(dir);
    assert(origin.length == direction.length);
  }

  Vector operator*(num t) {
    List<num> or = List.generate(origin.length, (i) => origin[i] + t * direction[i]);
    return Vector(or, direction);
  }

  Vector once() {
    List<num> or = List.generate(origin.length, (i) => origin[i] + direction[i]);
    return Vector(or, direction);
  }

  @override
  String toString() => 'V([${origin.join(', ')}] + t * [${direction.join(', ')}])';
}