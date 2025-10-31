import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hopon_hopoff_app/features/home/bloc/open_modal_detail_event.dart';
import 'package:hopon_hopoff_app/features/home/bloc/open_modal_detail_state.dart';

class OpenModalDetailBloc
    extends Bloc<OpenModalDetailEvent, OpenModalDetailState> {
  OpenModalDetailBloc() : super(const OpenModalDetailState(isOpen: false)) {
    on<OpenModalDetailChanged>((event, emit) {
      emit(OpenModalDetailState(isOpen: event.isOpen));
    });
  }
}
