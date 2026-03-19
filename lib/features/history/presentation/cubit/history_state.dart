import 'package:equatable/equatable.dart';
import 'package:skin_disease_detect/features/history/domain/entities/history_entity.dart';

abstract class HistoryState extends Equatable {
  const HistoryState();
  @override
  List<Object?> get props => [];
}

class HistoryInitial extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryUploading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<HistoryEntity> histories;
  const HistoryLoaded(this.histories);
  @override
  List<Object?> get props => [histories];
}

class HistoryError extends HistoryState {
  final String error;
  const HistoryError(this.error);
  @override
  List<Object?> get props => [error];
}
