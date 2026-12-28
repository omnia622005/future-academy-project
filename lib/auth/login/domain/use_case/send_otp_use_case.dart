import 'package:either_dart/either.dart';
import '../../../../../core/network/dio/error/failure_intite.dart';
import '../entities/login_entity.dart';
import '../repositories/login_repository.dart';

class SendOtpUseCase {
  final LoginRepository repository;

  SendOtpUseCase({required this.repository});

  Future<Either<FailureEntity, LoginResponseEntity>> call(String phone) {
    return repository.sendOtp(phone);
  }
}
