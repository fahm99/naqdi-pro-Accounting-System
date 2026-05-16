import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/sale_entity.dart';
import '../../domain/usecases/sale_usecases.dart';

abstract class SaleState extends Equatable {
  const SaleState();
  @override
  List<Object?> get props => [];
}
class SaleInitial extends SaleState {}
class SaleLoading extends SaleState {}
class SaleLoaded extends SaleState {
  final List<SaleEntity> sales;
  const SaleLoaded(this.sales);
  @override
  List<Object?> get props => [sales];
}
class SaleError extends SaleState {
  final String message;
  const SaleError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class SaleEvent extends Equatable {
  const SaleEvent();
  @override
  List<Object?> get props => [];
}
class LoadSalesEvent extends SaleEvent {}
class CreateSaleEvent extends SaleEvent {
  final SaleEntity entity;
  const CreateSaleEvent(this.entity);
}

class SaleBloc extends Bloc<SaleEvent, SaleState> {
  final GetAllSalesUseCase getAll;
  final CreateSaleUseCase create;

  SaleBloc({required this.getAll, required this.create}) : super(SaleInitial()) {
    on<LoadSalesEvent>((_, emit) async {
      emit(SaleLoading());
      final result = await getAll();
      result.fold((l) => emit(SaleError(l.message)), (r) => emit(SaleLoaded(r)));
    });
    on<CreateSaleEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(SaleError(l.message)), (_) => add(LoadSalesEvent()));
    });
  }
}
