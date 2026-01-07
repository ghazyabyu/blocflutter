abstract class BangundatarState {}

class BangundatarInitial extends BangundatarState {}

class BangundatarResult extends BangundatarState {
  final double hasil;

  BangundatarResult(this.hasil);
}
 