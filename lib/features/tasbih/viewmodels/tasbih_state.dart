abstract class TasbihState {
  final int counter;
  TasbihState(this.counter);
}

class TasbihInitial extends TasbihState {
  TasbihInitial() : super(0);
}

class TasbihUpdated extends TasbihState {
  TasbihUpdated(super.counter);
}
