import '../../../auth/login/domain/entities/login_entity.dart';

abstract class MenuState {}

class MenuInitial extends MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final LoginDataEntity? userData;
  MenuLoaded(this.userData);
}

class MenuError extends MenuState {
  final String message;
  MenuError(this.message);
}

class MenuLogoutSuccess extends MenuState {}
