import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/purchase_entity.dart';
import '../../domain/usecases/purchase_usecases.dart';

abstract class PurchaseState extends Equatable {
  const PurchaseState();
  @override
  List<Object?> get props => [];
}
class PurchaseInitial extends PurchaseState {}
class PurchaseLoading extends PurchaseState {}
class PurchaseLoaded extends PurchaseState {
  final List<PurchaseEntity> purchases;
  const PurchaseLoaded(this.purchases);
  @override
  List<Object?> get props => [purchases];
}
class PurchaseError extends PurchaseState {
  final String message;
  const PurchaseError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class PurchaseEvent extends Equatable {
  const PurchaseEvent();
  @override
  List<Object?> get props => [];
}
class LoadPurchasesEvent extends PurchaseEvent {}
class CreatePurchaseEvent extends PurchaseEvent {
  final PurchaseEntity entity;
  const CreatePurchaseEvent(this.entity);
}

class PurchaseBloc extends Bloc<PurchaseEvent, PurchaseState> {
  final GetAllPurchasesUseCase getAll;
  final CreatePurchaseUseCase create;

  PurchaseBloc({required this.getAll, required this.create}) : super(PurchaseInitial()) {
    on<LoadPurchasesEvent>((_, emit) async {
      emit(PurchaseLoading());
      final result = await getAll();
      result.fold((l) => emit(PurchaseError(l.message)), (r) => emit(PurchaseLoaded(r)));
    });
    on<CreatePurchaseEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(PurchaseError(l.message)), (_) => add(LoadPurchasesEvent()));
    });
  }
}
