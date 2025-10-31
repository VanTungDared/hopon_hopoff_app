import 'package:equatable/equatable.dart';

abstract class OpenModalDetailEvent extends Equatable {
  const OpenModalDetailEvent();

  @override
  List<Object?> get props => [];
}

class OpenModalDetailChanged extends OpenModalDetailEvent {
  final bool isOpen;

  const OpenModalDetailChanged(this.isOpen);

  @override
  List<Object?> get props => [isOpen];
}
