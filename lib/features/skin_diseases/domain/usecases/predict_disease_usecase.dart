import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../entities/disease_entity.dart';
import '../repositories/skin_repository.dart';

@lazySingleton
class PredictDiseaseUseCase implements UseCase<DiseaseEntity, File> {
  final SkinRepository repository;

  PredictDiseaseUseCase(this.repository);

  @override
  Future<Either<Failure, DiseaseEntity>> call(File params) async {
    return await repository.predictDisease(params);
  }
}