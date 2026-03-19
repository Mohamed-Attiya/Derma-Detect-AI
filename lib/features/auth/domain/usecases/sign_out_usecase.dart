import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class SignOutUseCase implements UseCase<void, NoParams> {
  final AuthRepository repository;

  SignOutUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.signOut();
  }
}
