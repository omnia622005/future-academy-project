import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../repositories/menu_repository.dart';

class LogoutUseCase {
  final MenuRepository repository;

  LogoutUseCase({required this.repository});

  Future<Either<FailureEntity, void>> call() async {
    return await repository.logout();
  }
}
