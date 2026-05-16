import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/damaged_entity.dart';
import '../../domain/usecases/damaged_usecases.dart';

abstract class DamagedState extends Equatable {
  const DamagedState();
  @override
  List<Object?> get props => [];
}
class DamagedInitial extends DamagedState {}
class DamagedLoading extends DamagedState {}
class DamagedLoaded extends DamagedState {
  final List<DamagedEntity> items;
  const DamagedLoaded(this.items);
  @override
  List<Object?> get props => [items];
}
class DamagedError extends DamagedState {
  final String message;
  const DamagedError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class DamagedEvent extends Equatable {
  const DamagedEvent();
  @override
  List<Object?> get props => [];
}
class LoadDamagedEvent extends DamagedEvent {}
class CreateDamagedEvent extends DamagedEvent {
  final DamagedEntity entity;
  const CreateDamagedEvent(this.entity);
}
class DeleteDamagedEvent extends DamagedEvent {
  final String id;
  const DeleteDamagedEvent(this.id);
}

class DamagedBloc extends Bloc<DamagedEvent, DamagedState> {
  final GetAllDamagedUseCase getAll;
  final CreateDamagedUseCase create;
  final DeleteDamagedUseCase delete;

  DamagedBloc({required this.getAll, required this.create, required this.delete}) : super(DamagedInitial()) {
    on<LoadDamagedEvent>((_, emit) async {
      emit(DamagedLoading());
      final result = await getAll();
      result.fold((l) => emit(DamagedError(l.message)), (r) => emit(DamagedLoaded(r)));
    });
    on<CreateDamagedEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(DamagedError(l.message)), (_) => add(LoadDamagedEvent()));
    });
    on<DeleteDamagedEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(DamagedError(l.message)), (_) => add(LoadDamagedEvent()));
    });
  }
}
