import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  void _onLoginSubmitted(LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(LoginLoading());
    await Future.delayed(const Duration(seconds: 1));
    // Simple validation
    final emailValid = RegExp(r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}").hasMatch(event.email);
    final passwordValid = RegExp(r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$").hasMatch(event.password);
    if (!emailValid) {
      emit(LoginFailure("Invalid email format"));
    } else if (!passwordValid) {
      emit(LoginFailure("Password must be 8+ chars, include upper, lower, digit, symbol"));
    } else {
      // Simulate API success
      emit(LoginSuccess());
    }
  }
}
