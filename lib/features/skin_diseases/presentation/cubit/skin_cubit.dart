import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/features/skin_diseases/domain/usecases/predict_disease_usecase.dart';
import 'package:skin_disease_detect/features/skin_diseases/presentation/cubit/skin_state.dart';

@injectable
class SkinCubit extends Cubit<SkinState> {
  final PredictDiseaseUseCase predictDiseaseUseCase;

  SkinCubit(this.predictDiseaseUseCase) : super(SkinInitial());

  Future<void> predict(File imageFile) async {
    emit(SkinLoading());
    final result = await predictDiseaseUseCase(imageFile);
    result.fold(
      (failure) => emit(SkinError(failure.message)),
      (disease) => emit(SkinSuccess(disease)),
    );
  }

  void reset() {
    emit(SkinInitial());
  }
}
