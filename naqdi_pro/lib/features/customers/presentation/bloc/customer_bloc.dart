import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/customer_entity.dart';
import '../../domain/usecases/customer_usecases.dart';

abstract class CustomerState extends Equatable {
  const CustomerState();
  @override
  List<Object?> get props => [];
}
class CustomerInitial extends CustomerState {}
class CustomerLoading extends CustomerState {}
class CustomerLoaded extends CustomerState {
  final List<CustomerEntity> customers;
  const CustomerLoaded(this.customers);
  @override
  List<Object?> get props => [customers];
}
class CustomerError extends CustomerState {
  final String message;
  const CustomerError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class CustomerEvent extends Equatable {
  const CustomerEvent();
  @override
  List<Object?> get props => [];
}
class LoadCustomersEvent extends CustomerEvent {}
class CreateCustomerEvent extends CustomerEvent {
  final CustomerEntity entity;
  const CreateCustomerEvent(this.entity);
}
class UpdateCustomerEvent extends CustomerEvent {
  final CustomerEntity entity;
  const UpdateCustomerEvent(this.entity);
}
class DeleteCustomerEvent extends CustomerEvent {
  final String id;
  const DeleteCustomerEvent(this.id);
}
class SearchCustomersEvent extends CustomerEvent {
  final String query;
  const SearchCustomersEvent(this.query);
}

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final GetAllCustomersUseCase getAll;
  final CreateCustomerUseCase create;
  final UpdateCustomerUseCase update;
  final DeleteCustomerUseCase delete;
  final SearchCustomersUseCase search;
  List<CustomerEntity> _allCustomers = [];

  CustomerBloc({required this.getAll, required this.create, required this.update, required this.delete, required this.search}) : super(CustomerInitial()) {
    on<LoadCustomersEvent>((_, emit) async {
      emit(CustomerLoading());
      final result = await getAll();
      result.fold((l) => emit(CustomerError(l.message)), (r) { _allCustomers = r; emit(CustomerLoaded(r)); });
    });
    on<CreateCustomerEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(CustomerError(l.message)), (_) => add(LoadCustomersEvent()));
    });
    on<UpdateCustomerEvent>((event, emit) async {
      final result = await update(event.entity);
      result.fold((l) => emit(CustomerError(l.message)), (_) => add(LoadCustomersEvent()));
    });
    on<DeleteCustomerEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(CustomerError(l.message)), (_) => add(LoadCustomersEvent()));
    });
    on<SearchCustomersEvent>((event, emit) async {
      final q = event.query.trim();
      if (q.isEmpty) { emit(CustomerLoaded(_allCustomers)); return; }
      final result = await search(q);
      result.fold((l) => emit(CustomerError(l.message)), (r) => emit(CustomerLoaded(r)));
    });
  }
}
