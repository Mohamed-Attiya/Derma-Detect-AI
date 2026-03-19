import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/features/history/domain/entities/history_entity.dart';
import 'package:skin_disease_detect/features/history/domain/usecases/get_history_usecase.dart';
import 'package:skin_disease_detect/features/history/domain/usecases/save_history_usecase.dart';
import 'package:skin_disease_detect/features/history/domain/usecases/delete_history_usecase.dart';
import 'package:skin_disease_detect/features/history/domain/usecases/clear_history_usecase.dart';
import 'package:skin_disease_detect/features/history/presentation/cubit/history_state.dart';
import 'package:uuid/uuid.dart';

@injectable
class HistoryCubit extends Cubit<HistoryState> {
  final GetHistoryUseCase getHistoryUseCase;
  final SaveHistoryUseCase saveHistoryUseCase;
  final DeleteHistoryUseCase deleteHistoryUseCase;
  final ClearHistoryUseCase clearHistoryUseCase;

  HistoryCubit({
    required this.getHistoryUseCase,
    required this.saveHistoryUseCase,
    required this.deleteHistoryUseCase,
    required this.clearHistoryUseCase,
  }) : super(HistoryInitial());

  Future<void> loadHistory(String userId) async {
    emit(HistoryLoading());
    final result = await getHistoryUseCase(userId);
    result.fold(
      (failure) => emit(HistoryError(failure.message)),
      (histories) => emit(HistoryLoaded(histories)),
    );
  }

  Future<void> saveAnalysisResult({
    required File imageFile,
    required String diseaseName,
    required double confidence,
    required String userId,
  }) async {
    emit(HistoryUploading());
    final history = HistoryEntity(
      id: const Uuid().v4(),
      diseaseName: diseaseName,
      confidence: confidence,
      imagePath: imageFile.path,
      createdAt: DateTime.now(),
      userId: userId,
    );
    final result = await saveHistoryUseCase(history);
    result.fold(
      (failure) => emit(HistoryError(failure.message)),
      (_) {
         // Reload history to reflect changes
         loadHistory(userId);
      },
    );
  }

  Future<void> deleteAnalysis(String id, String userId) async {
    final result = await deleteHistoryUseCase(id, userId);
    result.fold(
      (failure) => emit(HistoryError(failure.message)),
      (_) => loadHistory(userId),
    );
  }

  Future<void> clearAllHistory(String userId) async {
    final result = await clearHistoryUseCase(userId);
    result.fold(
      (failure) => emit(HistoryError(failure.message)),
      (_) => loadHistory(userId),
    );
  }
}
