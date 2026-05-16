import 'package:equatable/equatable.dart';

class JournalEntryModel extends Equatable {
  final String id;
  final String entryNumber;
  final String description;
  final String type; // 'income', 'expense', 'transfer', 'adjustment'
  final double debit;
  final double credit;
  final String? accountId;
  final String? referenceType; // 'sale', 'purchase', 'bond', 'transfer', 'expense'
  final String? referenceId;
  final String createdBy;
  final DateTime createdAt;

  const JournalEntryModel({
    required this.id,
    required this.entryNumber,
    required this.description,
    required this.type,
    required this.debit,
    required this.credit,
    this.accountId,
    this.referenceType,
    this.referenceId,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'entryNumber': entryNumber,
    'description': description,
    'type': type,
    'debit': debit,
    'credit': credit,
    'accountId': accountId,
    'referenceType': referenceType,
    'referenceId': referenceId,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory JournalEntryModel.fromMap(Map<String, dynamic> map) => JournalEntryModel(
    id: map['id'] as String,
    entryNumber: map['entryNumber'] as String,
    description: map['description'] as String,
    type: map['type'] as String,
    debit: (map['debit'] as num).toDouble(),
    credit: (map['credit'] as num).toDouble(),
    accountId: map['accountId'] as String?,
    referenceType: map['referenceType'] as String?,
    referenceId: map['referenceId'] as String?,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  JournalEntryModel copyWith({
    String? id,
    String? entryNumber,
    String? description,
    String? type,
    double? debit,
    double? credit,
    String? accountId,
    String? referenceType,
    String? referenceId,
    String? createdBy,
    DateTime? createdAt,
  }) => JournalEntryModel(
    id: id ?? this.id,
    entryNumber: entryNumber ?? this.entryNumber,
    description: description ?? this.description,
    type: type ?? this.type,
    debit: debit ?? this.debit,
    credit: credit ?? this.credit,
    accountId: accountId ?? this.accountId,
    referenceType: referenceType ?? this.referenceType,
    referenceId: referenceId ?? this.referenceId,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, entryNumber, type, debit, credit];
}
