import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../sales/domain/entities/sale_entity.dart';
import '../../../expenses/domain/entities/expense_entity.dart';
import '../../domain/repositories/report_repository.dart';
import '../../domain/usecases/report_usecases.dart';

class ReportState extends Equatable {
  final bool isLoading;
  final ReportSummary? summary;
  final List<SaleEntity>? recentSales;
  final List<ExpenseEntity>? recentExpenses;
  final String? error;

  const ReportState({this.isLoading = true, this.summary, this.recentSales, this.recentExpenses, this.error});

  ReportState copyWith({bool? isLoading, ReportSummary? summary, List<SaleEntity>? recentSales, List<ExpenseEntity>? recentExpenses, String? error}) {
    return ReportState(isLoading: isLoading ?? this.isLoading, summary: summary ?? this.summary, recentSales: recentSales ?? this.recentSales, recentExpenses: recentExpenses ?? this.recentExpenses, error: error);
  }

  @override
  List<Object?> get props => [isLoading, summary, recentSales, recentExpenses, error];
}

class ReportCubit extends Cubit<ReportState> {
  final GetReportSummaryUseCase getSummary;
  final GetRecentSalesUseCase getRecentSales;
  final GetRecentExpensesUseCase getRecentExpenses;

  ReportCubit({required this.getSummary, required this.getRecentSales, required this.getRecentExpenses}) : super(const ReportState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, error: null));
    final summaryResult = await getSummary();
    final salesResult = await getRecentSales(10);
    final expensesResult = await getRecentExpenses(10);

    summaryResult.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l.message)),
      (summary) {
        emit(state.copyWith(
          isLoading: false,
          summary: summary,
          recentSales: salesResult.fold((_) => null, (r) => r),
          recentExpenses: expensesResult.fold((_) => null, (r) => r),
        ));
      },
    );
  }
}
