import 'package:equatable/equatable.dart';

class JournalEntryEntity extends Equatable {
  final String id;
  final String entryNumber;
  final String description;
  final String type;
  final double debit;
  final double credit;
  final String? accountId;
  final String? referenceType;
  final String? referenceId;

  const JournalEntryEntity({
    required this.id,
    required this.entryNumber,
    required this.description,
    required this.type,
    required this.debit,
    required this.credit,
    this.accountId,
    this.referenceType,
    this.referenceId,
  });

  @override
  List<Object?> get props => [id, entryNumber, type, debit, credit];
}
