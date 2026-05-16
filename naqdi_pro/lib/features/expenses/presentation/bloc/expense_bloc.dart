import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/usecases/expense_usecases.dart';

abstract class ExpenseState extends Equatable {
  const ExpenseState();
  @override
  List<Object?> get props => [];
}
class ExpenseInitial extends ExpenseState {}
class ExpenseLoading extends ExpenseState {}
class ExpenseLoaded extends ExpenseState {
  final List<ExpenseEntity> expenses;
  const ExpenseLoaded(this.expenses);
  @override
  List<Object?> get props => [expenses];
}
class ExpenseError extends ExpenseState {
  final String message;
  const ExpenseError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class ExpenseEvent extends Equatable {
  const ExpenseEvent();
  @override
  List<Object?> get props => [];
}
class LoadExpensesEvent extends ExpenseEvent {}
class CreateExpenseEvent extends ExpenseEvent {
  final ExpenseEntity entity;
  const CreateExpenseEvent(this.entity);
}
class UpdateExpenseEvent extends ExpenseEvent {
  final ExpenseEntity entity;
  const UpdateExpenseEvent(this.entity);
}
class DeleteExpenseEvent extends ExpenseEvent {
  final String id;
  const DeleteExpenseEvent(this.id);
}

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final GetAllExpensesUseCase getAll;
  final CreateExpenseUseCase create;
  final UpdateExpenseUseCase update;
  final DeleteExpenseUseCase delete;

  ExpenseBloc({required this.getAll, required this.create, required this.update, required this.delete}) : super(ExpenseInitial()) {
    on<LoadExpensesEvent>((_, emit) async {
      emit(ExpenseLoading());
      final result = await getAll();
      result.fold((l) => emit(ExpenseError(l.message)), (r) => emit(ExpenseLoaded(r)));
    });
    on<CreateExpenseEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(ExpenseError(l.message)), (_) => add(LoadExpensesEvent()));
    });
    on<UpdateExpenseEvent>((event, emit) async {
      final result = await update(event.entity);
      result.fold((l) => emit(ExpenseError(l.message)), (_) => add(LoadExpensesEvent()));
    });
    on<DeleteExpenseEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(ExpenseError(l.message)), (_) => add(LoadExpensesEvent()));
    });
  }
}
