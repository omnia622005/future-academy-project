import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/home/data/models/company_model.dart';

class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0);
CompanyModel ?companyModel;
  void changeIndex(int index) => emit(index);

}
