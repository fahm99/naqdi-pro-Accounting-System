import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/auth_usecases.dart';

enum AuthStatus { uninitialized, unauthenticated, authenticated }

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;
  final String? error;

  const AuthState({this.status = AuthStatus.uninitialized, this.user, this.error});

  AuthState copyWith({AuthStatus? status, User? user, String? error}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, user, error];

  bool get isAdmin => user?.isAdmin ?? false;
}

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final IsLoggedInUseCase isLoggedInUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.isLoggedInUseCase,
  }) : super(const AuthState());

  Future<void> appStarted() async {
    final loggedIn = await isLoggedInUseCase();
    if (loggedIn) {
      final result = await getCurrentUserUseCase();
      result.fold(
        (_) => emit(const AuthState(status: AuthStatus.unauthenticated)),
        (user) => emit(AuthState(status: AuthStatus.authenticated, user: user)),
      );
    } else {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> login(String username, String password) async {
    emit(state.copyWith(error: null));
    final result = await loginUseCase(username, password);
    result.fold(
      (failure) => emit(state.copyWith(status: AuthStatus.unauthenticated, error: failure.message)),
      (user) => emit(AuthState(status: AuthStatus.authenticated, user: user)),
    );
  }

  Future<void> logout() async {
    await logoutUseCase();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
