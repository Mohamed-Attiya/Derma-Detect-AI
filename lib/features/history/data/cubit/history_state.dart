import '../models/history_model.dart';
abstract class HistoryState {}
class HistoryInitial extends HistoryState {}
class HistoryLoading extends HistoryState {}
class HistoryLoaded extends HistoryState
{
  final List<AnalysisHistory> histories;
  HistoryLoaded({required this.histories});
}
class HistoryError extends HistoryState
{
  final String error;
  HistoryError({required this.error});
}
class HistoryUploading extends HistoryState {}
class HistoryUploadSuccess extends HistoryState
{
  final AnalysisHistory history;
  HistoryUploadSuccess({required this.history});
}
class HistoryUploadError extends HistoryState
{
  final String error;
  HistoryUploadError({required this.error});
}