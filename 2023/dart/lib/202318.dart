import 'challenges.dart';
import 'tuple.dart';

class Challenge2023Day18 implements Challenge {

  late Set<Pair<int, int>> lagoon;
  int minA = 0;
  int maxA = 0;
  int minB = 0;
  int maxB = 0;

  @override
  String partOne(List<String> lines) {


    return '1';
  }

  @override
  String partTwo(List<String> lines) {
    return '2';
  }

  void parseInput(List<String> lines) {

    lagoon = {};
    minA = 0;
    maxA = 0;
    minB = 0;
    maxB = 0;



    for (final l in lines) {
      print(l);
    }
  }
}