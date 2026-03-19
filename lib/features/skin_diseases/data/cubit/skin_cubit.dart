import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skin_disease_detect/features/history/data/cubit/history_cubit.dart';
import 'package:skin_disease_detect/features/skin_diseases/data/cubit/skin_state.dart';
import '../../domain/usecases/predict_disease_usecase.dart';
class SkinCubit extends Cubit<SkinState>
{
  final PredictDiseaseUseCase predictDiseaseUseCase;
  final HistoryCubit historyCubit;
  SkinCubit({
    required this.predictDiseaseUseCase,
    required this.historyCubit,
  }) : super(SkinInitial());
  Future<void> predict(File imageFile, String userId) async {
    if (state is SkinLoading) return;
    emit(SkinLoading());
    try
    {
      final result = await predictDiseaseUseCase(imageFile);
      if (result.containsKey("error"))
      {
        emit(SkinError(error: result["error"]));
      } else
      {
        final prediction = result["prediction"] ?? "Unknown";
        final confidence = (result["confidence"] ?? 0.0).toDouble();
        await historyCubit.saveAnalysisResult(
          imageFile: imageFile,
          diseaseName: prediction,
          confidence: confidence,
          userId: userId,
        );
        emit(SkinSuccess(
          prediction: prediction,
          confidence: confidence,
        ));
      }
    } catch (e)
    {
      emit(SkinError(error: "Application error: $e"));
    }
  }
  void reset()
  {
    emit(SkinInitial());
  }
}