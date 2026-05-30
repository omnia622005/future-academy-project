import '../../domain/entities/branch_entity.dart';

abstract class BranchesState {}

class BranchesInitial extends BranchesState {}

class BranchesLoading extends BranchesState {}

class BranchesSuccess extends BranchesState {
  final List<BranchEntity> branches;
  BranchesSuccess(this.branches);
}

class BranchesError extends BranchesState {
  final String message;
  BranchesError(this.message);
}
