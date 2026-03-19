import 'package:equatable/equatable.dart';
import 'package:skin_disease_detect/features/skin_diseases/domain/entities/disease_entity.dart';

abstract class SkinState extends Equatable {
  const SkinState();
  @override
  List<Object?> get props => [];
}

class SkinInitial extends SkinState {}

class SkinLoading extends SkinState {}

class SkinSuccess extends SkinState {
  final DiseaseEntity result;
  const SkinSuccess(this.result);
  @override
  List<Object?> get props => [result];
}

class SkinError extends SkinState {
  final String error;
  const SkinError(this.error);
  @override
  List<Object?> get props => [error];
}
