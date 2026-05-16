import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/user_usecases.dart';

abstract class UserState extends Equatable {
  const UserState();
  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final List<UserEntity> users;
  const UserLoaded(this.users);
  @override
  List<Object?> get props => [users];
}

class UserError extends UserState {
  final String message;
  const UserError(this.message);
  @override
  List<Object?> get props => [message];
}

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetAllUsersUseCase getAll;
  final CreateUserUseCase create;
  final UpdateUserUseCase update;
  final DeleteUserUseCase delete;

  UserBloc({required this.getAll, required this.create, required this.update, required this.delete}) : super(UserInitial()) {
    on<LoadUsersEvent>((_, emit) async {
      emit(UserLoading());
      final result = await getAll();
      result.fold((l) => emit(UserError(l.message)), (r) => emit(UserLoaded(r)));
    });
    on<CreateUserEvent>((event, emit) async {
      final result = await create(event.entity, event.password);
      result.fold((l) => emit(UserError(l.message)), (_) => add(LoadUsersEvent()));
    });
    on<UpdateUserEvent>((event, emit) async {
      final result = await update(event.entity, event.password);
      result.fold((l) => emit(UserError(l.message)), (_) => add(LoadUsersEvent()));
    });
    on<DeleteUserEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(UserError(l.message)), (_) => add(LoadUsersEvent()));
    });
  }
}

abstract class UserEvent extends Equatable {
  const UserEvent();
  @override
  List<Object?> get props => [];
}

class LoadUsersEvent extends UserEvent {}
class CreateUserEvent extends UserEvent {
  final UserEntity entity; final String password;
  const CreateUserEvent(this.entity, this.password);
}
class UpdateUserEvent extends UserEvent {
  final UserEntity entity; final String? password;
  const UpdateUserEvent(this.entity, this.password);
}
class DeleteUserEvent extends UserEvent {
  final String id;
  const DeleteUserEvent(this.id);
}
