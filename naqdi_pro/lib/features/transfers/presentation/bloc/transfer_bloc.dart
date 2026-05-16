import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/transfer_entity.dart';
import '../../domain/usecases/transfer_usecases.dart';

abstract class TransferState extends Equatable {
  const TransferState();
  @override
  List<Object?> get props => [];
}
class TransferInitial extends TransferState {}
class TransferLoading extends TransferState {}
class TransferLoaded extends TransferState {
  final List<TransferEntity> transfers;
  const TransferLoaded(this.transfers);
  @override
  List<Object?> get props => [transfers];
}
class TransferError extends TransferState {
  final String message;
  const TransferError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class TransferEvent extends Equatable {
  const TransferEvent();
  @override
  List<Object?> get props => [];
}
class LoadTransfersEvent extends TransferEvent {}
class CreateTransferEvent extends TransferEvent {
  final TransferEntity entity;
  const CreateTransferEvent(this.entity);
}
class DeleteTransferEvent extends TransferEvent {
  final String id;
  const DeleteTransferEvent(this.id);
}

class TransferBloc extends Bloc<TransferEvent, TransferState> {
  final GetAllTransfersUseCase getAll;
  final CreateTransferUseCase create;
  final DeleteTransferUseCase delete;

  TransferBloc({required this.getAll, required this.create, required this.delete}) : super(TransferInitial()) {
    on<LoadTransfersEvent>((_, emit) async {
      emit(TransferLoading());
      final result = await getAll();
      result.fold((l) => emit(TransferError(l.message)), (r) => emit(TransferLoaded(r)));
    });
    on<CreateTransferEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(TransferError(l.message)), (_) => add(LoadTransfersEvent()));
    });
    on<DeleteTransferEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(TransferError(l.message)), (_) => add(LoadTransfersEvent()));
    });
  }
}
