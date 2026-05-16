import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/journal_entry_entity.dart';
import '../../domain/usecases/journal_entry_usecases.dart';

abstract class JournalEntryState extends Equatable {
  const JournalEntryState();
  @override
  List<Object?> get props => [];
}
class JournalEntryInitial extends JournalEntryState {}
class JournalEntryLoading extends JournalEntryState {}
class JournalEntryLoaded extends JournalEntryState {
  final List<JournalEntryEntity> entries;
  const JournalEntryLoaded(this.entries);
  @override
  List<Object?> get props => [entries];
}
class JournalEntryError extends JournalEntryState {
  final String message;
  const JournalEntryError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class JournalEntryEvent extends Equatable {
  const JournalEntryEvent();
  @override
  List<Object?> get props => [];
}
class LoadJournalEntriesEvent extends JournalEntryEvent {}
class CreateJournalEntryEvent extends JournalEntryEvent {
  final JournalEntryEntity entity;
  const CreateJournalEntryEvent(this.entity);
}

class JournalEntryBloc extends Bloc<JournalEntryEvent, JournalEntryState> {
  final GetAllJournalEntriesUseCase getAll;
  final CreateJournalEntryUseCase create;

  JournalEntryBloc({required this.getAll, required this.create}) : super(JournalEntryInitial()) {
    on<LoadJournalEntriesEvent>((_, emit) async {
      emit(JournalEntryLoading());
      final result = await getAll();
      result.fold((l) => emit(JournalEntryError(l.message)), (r) => emit(JournalEntryLoaded(r)));
    });
    on<CreateJournalEntryEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(JournalEntryError(l.message)), (_) => add(LoadJournalEntriesEvent()));
    });
  }
}
