import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import '../entities/disease_entity.dart';

abstract class SkinRepository {
  Future<Either<Failure, DiseaseEntity>> predictDisease(File imageFile);
}