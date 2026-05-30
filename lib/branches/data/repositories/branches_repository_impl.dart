
import 'package:either_dart/either.dart';
import 'package:second_project/core/network/dio/error/failure_intite.dart';
import '../../domain/entities/branch_entity.dart';
import '../../domain/repositories/branches_repository.dart';
import '../data_source/branches_remote_data_source.dart';

class BranchesRepositoryImpl implements BranchesRepository {
  final BranchesRemoteDataSource branchesRemoteDataSource;

  BranchesRepositoryImpl({required this.branchesRemoteDataSource});

  @override
  Future<Either<FailureEntity, List<BranchEntity>>> getBranches() async {
    try {
      final result = await branchesRemoteDataSource.getBranches();
      return Right(result);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }
}
