import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../domain/usecases/get_dashboard_data_usecase.dart';

class DashboardState extends Equatable {
  final bool isLoading;
  final DashboardData? data;
  final String? error;

  const DashboardState({this.isLoading = true, this.data, this.error});

  DashboardState copyWith({bool? isLoading, DashboardData? data, String? error}) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, data, error];
}

class DashboardCubit extends Cubit<DashboardState> {
  final GetDashboardDataUseCase getDashboardDataUseCase;

  DashboardCubit(this.getDashboardDataUseCase) : super(const DashboardState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, error: null));
    final result = await getDashboardDataUseCase();
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
      (data) => emit(state.copyWith(isLoading: false, data: data)),
    );
  }
}
