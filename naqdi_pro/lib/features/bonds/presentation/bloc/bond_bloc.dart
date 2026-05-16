import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/bond_entity.dart';
import '../../domain/usecases/bond_usecases.dart';

abstract class BondState extends Equatable {
  const BondState();
  @override
  List<Object?> get props => [];
}
class BondInitial extends BondState {}
class BondLoading extends BondState {}
class BondLoaded extends BondState {
  final List<BondEntity> bonds;
  const BondLoaded(this.bonds);
  @override
  List<Object?> get props => [bonds];
}
class BondError extends BondState {
  final String message;
  const BondError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class BondEvent extends Equatable {
  const BondEvent();
  @override
  List<Object?> get props => [];
}
class LoadBondsEvent extends BondEvent {}
class CreateBondEvent extends BondEvent {
  final BondEntity entity;
  const CreateBondEvent(this.entity);
}
class UpdateBondEvent extends BondEvent {
  final BondEntity entity;
  const UpdateBondEvent(this.entity);
}
class DeleteBondEvent extends BondEvent {
  final String id;
  const DeleteBondEvent(this.id);
}

class BondBloc extends Bloc<BondEvent, BondState> {
  final GetAllBondsUseCase getAll;
  final CreateBondUseCase create;
  final UpdateBondUseCase update;
  final DeleteBondUseCase delete;

  BondBloc({required this.getAll, required this.create, required this.update, required this.delete}) : super(BondInitial()) {
    on<LoadBondsEvent>((_, emit) async {
      emit(BondLoading());
      final result = await getAll();
      result.fold((l) => emit(BondError(l.message)), (r) => emit(BondLoaded(r)));
    });
    on<CreateBondEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(BondError(l.message)), (_) => add(LoadBondsEvent()));
    });
    on<UpdateBondEvent>((event, emit) async {
      final result = await update(event.entity);
      result.fold((l) => emit(BondError(l.message)), (_) => add(LoadBondsEvent()));
    });
    on<DeleteBondEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(BondError(l.message)), (_) => add(LoadBondsEvent()));
    });
  }
}
