import 'package:equatable/equatable.dart';

class OpenModalDetailState extends Equatable {
  final bool isOpen;
  const OpenModalDetailState({required this.isOpen});
  @override
  List<Object> get props => [isOpen];
}
