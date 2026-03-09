abstract class TasbihState {
  final int counter;
  final bool isFreeMode;
  final String? selectedDhikr;

  TasbihState(this.counter, {this.isFreeMode = false, this.selectedDhikr});
}

class TasbihInitial extends TasbihState {
  TasbihInitial() : super(0);
}

class TasbihUpdated extends TasbihState {
  TasbihUpdated(super.counter, {super.isFreeMode, super.selectedDhikr});
}
