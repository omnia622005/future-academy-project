import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/use_case/get_branches_use_case.dart';
import 'branches_state.dart';

class BranchesCubit extends Cubit<BranchesState> {
  final GetBranchesUseCase getBranchesUseCase;

  BranchesCubit({required this.getBranchesUseCase}) : super(BranchesInitial());

  Future<void> getBranches() async {
    emit(BranchesLoading());
    final result = await getBranchesUseCase.call();
    result.fold(
      (failure) => emit(BranchesError("Error fetching branches")),
      (branches) => emit(BranchesSuccess(branches)),
    );
  }
}
