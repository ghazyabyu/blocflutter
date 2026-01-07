import 'package:flutter_bloc/flutter_bloc.dart';
import '/event/bangundatar_event.dart';
import '/state/bangundatar_state.dart';

class BangundatarBloc
    extends Bloc<BangunDatarEvent, BangundatarState> {
  BangundatarBloc() : super(BangundatarInitial()) {
    
    on<HitungLuasEvent>((event, emit) {
      final luas = event.panjang * event.lebar;
      emit(BangundatarResult(luas));
    });

    on<HitungKelilingEvent>((event, emit) {
      final keliling = 2 * (event.panjang + event.lebar);
      emit(BangundatarResult(keliling));
    });

    on<ResetEvent>((event, emit) {
      emit(BangundatarInitial());
    });
  }
}