
import 'package:either_dart/either.dart';

import '../../../../core/network/dio/error/failure_intite.dart';
import '../entities/branch_entity.dart';
import '../repositories/branches_repository.dart';

class GetBranchesUseCase {
  final BranchesRepository repository;

  GetBranchesUseCase({required this.repository});

  Future<Either<FailureEntity, List<BranchEntity>>> call() async {
    return await repository.getBranches();
  }
}
