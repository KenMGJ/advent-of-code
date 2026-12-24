class Pair<T, U> {
  T a;
  U b;

  Pair(this.a, this.b);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Pair &&
          runtimeType == other.runtimeType &&
          a == other.a &&
          b == other.b;

  @override
  int get hashCode => a.hashCode ^ b.hashCode;

  @override
  String toString() {
    return 'Pair{a: $a, b: $b}';
  }
}

class Triple<T, U, V> {
  T left;
  U middle;
  V right;

  Triple(this.left, this.middle, this.right);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Triple &&
          runtimeType == other.runtimeType &&
          left == other.left &&
          middle == other.middle &&
          right == other.right;

  @override
  int get hashCode => left.hashCode ^ middle.hashCode ^ right.hashCode;

  @override
  String toString() {
    return 'Triple{left: $left, middle: $middle, right: $right}';
  }
}