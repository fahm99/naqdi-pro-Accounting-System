import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/account_entity.dart';
import '../../domain/usecases/account_usecases.dart';

abstract class AccountState extends Equatable {
  const AccountState();
  @override
  List<Object?> get props => [];
}
class AccountInitial extends AccountState {}
class AccountLoading extends AccountState {}
class AccountLoaded extends AccountState {
  final List<AccountEntity> accounts;
  const AccountLoaded(this.accounts);
  @override
  List<Object?> get props => [accounts];
}
class AccountError extends AccountState {
  final String message;
  const AccountError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class AccountEvent extends Equatable {
  const AccountEvent();
  @override
  List<Object?> get props => [];
}
class LoadAccountsEvent extends AccountEvent {}
class CreateAccountEvent extends AccountEvent {
  final AccountEntity entity;
  const CreateAccountEvent(this.entity);
}
class UpdateAccountEvent extends AccountEvent {
  final AccountEntity entity;
  const UpdateAccountEvent(this.entity);
}
class DeleteAccountEvent extends AccountEvent {
  final String id;
  const DeleteAccountEvent(this.id);
}

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final GetAllAccountsUseCase getAll;
  final CreateAccountUseCase create;
  final UpdateAccountUseCase update;
  final DeleteAccountUseCase delete;

  AccountBloc({required this.getAll, required this.create, required this.update, required this.delete}) : super(AccountInitial()) {
    on<LoadAccountsEvent>((_, emit) async {
      emit(AccountLoading());
      final result = await getAll();
      result.fold((l) => emit(AccountError(l.message)), (r) => emit(AccountLoaded(r)));
    });
    on<CreateAccountEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(AccountError(l.message)), (_) => add(LoadAccountsEvent()));
    });
    on<UpdateAccountEvent>((event, emit) async {
      final result = await update(event.entity);
      result.fold((l) => emit(AccountError(l.message)), (_) => add(LoadAccountsEvent()));
    });
    on<DeleteAccountEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(AccountError(l.message)), (_) => add(LoadAccountsEvent()));
    });
  }
}
