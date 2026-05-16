import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/dashboard_data.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardDataUseCase {
  final DashboardRepository repository;
  GetDashboardDataUseCase(this.repository);

  Future<Either<Failure, DashboardData>> call() => repository.getDashboardData();
}
