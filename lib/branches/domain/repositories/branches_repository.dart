import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../entities/branch_entity.dart';

abstract class BranchesRepository {
  Future<Either<FailureEntity, List<BranchEntity>>> getBranches();
}
