import 'package:get_it/get_it.dart';
import '../core/data/hive_database.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/auth_usecases.dart';
import '../features/auth/presentation/cubit/auth_cubit.dart';
import '../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../features/dashboard/domain/repositories/dashboard_repository.dart';
import '../features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import '../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../features/users/data/repositories/user_repository_impl.dart';
import '../features/users/domain/repositories/user_repository.dart';
import '../features/users/domain/usecases/user_usecases.dart';
import '../features/users/presentation/bloc/user_bloc.dart';
import '../features/customers/data/repositories/customer_repository_impl.dart';
import '../features/customers/domain/repositories/customer_repository.dart';
import '../features/customers/domain/usecases/customer_usecases.dart';
import '../features/customers/presentation/bloc/customer_bloc.dart';
import '../features/products/data/repositories/product_repository_impl.dart';
import '../features/products/domain/repositories/product_repository.dart';
import '../features/products/domain/usecases/product_usecases.dart';
import '../features/products/presentation/bloc/product_bloc.dart';
import '../features/sales/data/repositories/sale_repository_impl.dart';
import '../features/sales/domain/repositories/sale_repository.dart';
import '../features/sales/domain/usecases/sale_usecases.dart';
import '../features/sales/presentation/bloc/sale_bloc.dart';
import '../features/purchases/data/repositories/purchase_repository_impl.dart';
import '../features/purchases/domain/repositories/purchase_repository.dart';
import '../features/purchases/domain/usecases/purchase_usecases.dart';
import '../features/purchases/presentation/bloc/purchase_bloc.dart';
import '../features/bonds/data/repositories/bond_repository_impl.dart';
import '../features/bonds/domain/repositories/bond_repository.dart';
import '../features/bonds/domain/usecases/bond_usecases.dart';
import '../features/bonds/presentation/bloc/bond_bloc.dart';
import '../features/transfers/data/repositories/transfer_repository_impl.dart';
import '../features/transfers/domain/repositories/transfer_repository.dart';
import '../features/transfers/domain/usecases/transfer_usecases.dart';
import '../features/transfers/presentation/bloc/transfer_bloc.dart';
import '../features/damaged/data/repositories/damaged_repository_impl.dart';
import '../features/damaged/domain/repositories/damaged_repository.dart';
import '../features/damaged/domain/usecases/damaged_usecases.dart';
import '../features/damaged/presentation/bloc/damaged_bloc.dart';
import '../features/expenses/data/repositories/expense_repository_impl.dart';
import '../features/expenses/domain/repositories/expense_repository.dart';
import '../features/expenses/domain/usecases/expense_usecases.dart';
import '../features/expenses/presentation/bloc/expense_bloc.dart';
import '../features/accounts/data/repositories/account_repository_impl.dart';
import '../features/accounts/domain/repositories/account_repository.dart';
import '../features/accounts/domain/usecases/account_usecases.dart';
import '../features/accounts/presentation/bloc/account_bloc.dart';
import '../features/general_accounts/data/repositories/journal_entry_repository_impl.dart';
import '../features/general_accounts/domain/repositories/journal_entry_repository.dart';
import '../features/general_accounts/domain/usecases/journal_entry_usecases.dart';
import '../features/general_accounts/presentation/bloc/journal_entry_bloc.dart';
import '../features/reports/data/repositories/report_repository_impl.dart';
import '../features/reports/domain/repositories/report_repository.dart';
import '../features/reports/domain/usecases/report_usecases.dart';
import '../features/reports/presentation/bloc/report_cubit.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  await HiveDatabase.init();

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());
  sl.registerLazySingleton<DashboardRepository>(() => DashboardRepositoryImpl());
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl());
  sl.registerLazySingleton<CustomerRepository>(() => CustomerRepositoryImpl());
  sl.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl());
  sl.registerLazySingleton<SaleRepository>(() => SaleRepositoryImpl());
  sl.registerLazySingleton<PurchaseRepository>(() => PurchaseRepositoryImpl());
  sl.registerLazySingleton<BondRepository>(() => BondRepositoryImpl());
  sl.registerLazySingleton<TransferRepository>(() => TransferRepositoryImpl());
  sl.registerLazySingleton<DamagedRepository>(() => DamagedRepositoryImpl());
  sl.registerLazySingleton<ExpenseRepository>(() => ExpenseRepositoryImpl());
  sl.registerLazySingleton<AccountRepository>(() => AccountRepositoryImpl());
  sl.registerLazySingleton<JournalEntryRepository>(() => JournalEntryRepositoryImpl());
  sl.registerLazySingleton<ReportRepository>(() => ReportRepositoryImpl());

  // Auth Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => IsLoggedInUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetDashboardDataUseCase(sl<DashboardRepository>()));

  // Feature Use Cases
  sl.registerLazySingleton(() => GetAllUsersUseCase(sl<UserRepository>()));
  sl.registerLazySingleton(() => CreateUserUseCase(sl<UserRepository>()));
  sl.registerLazySingleton(() => UpdateUserUseCase(sl<UserRepository>()));
  sl.registerLazySingleton(() => DeleteUserUseCase(sl<UserRepository>()));

  sl.registerLazySingleton(() => GetAllCustomersUseCase(sl<CustomerRepository>()));
  sl.registerLazySingleton(() => CreateCustomerUseCase(sl<CustomerRepository>()));
  sl.registerLazySingleton(() => UpdateCustomerUseCase(sl<CustomerRepository>()));
  sl.registerLazySingleton(() => DeleteCustomerUseCase(sl<CustomerRepository>()));
  sl.registerLazySingleton(() => SearchCustomersUseCase(sl<CustomerRepository>()));

  sl.registerLazySingleton(() => GetAllProductsUseCase(sl<ProductRepository>()));
  sl.registerLazySingleton(() => CreateProductUseCase(sl<ProductRepository>()));
  sl.registerLazySingleton(() => UpdateProductUseCase(sl<ProductRepository>()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl<ProductRepository>()));
  sl.registerLazySingleton(() => SearchProductsUseCase(sl<ProductRepository>()));

  sl.registerLazySingleton(() => GetAllSalesUseCase(sl<SaleRepository>()));
  sl.registerLazySingleton(() => CreateSaleUseCase(sl<SaleRepository>()));

  sl.registerLazySingleton(() => GetAllPurchasesUseCase(sl<PurchaseRepository>()));
  sl.registerLazySingleton(() => CreatePurchaseUseCase(sl<PurchaseRepository>()));

  sl.registerLazySingleton(() => GetAllBondsUseCase(sl<BondRepository>()));
  sl.registerLazySingleton(() => CreateBondUseCase(sl<BondRepository>()));
  sl.registerLazySingleton(() => UpdateBondUseCase(sl<BondRepository>()));
  sl.registerLazySingleton(() => DeleteBondUseCase(sl<BondRepository>()));

  sl.registerLazySingleton(() => GetAllTransfersUseCase(sl<TransferRepository>()));
  sl.registerLazySingleton(() => CreateTransferUseCase(sl<TransferRepository>()));
  sl.registerLazySingleton(() => DeleteTransferUseCase(sl<TransferRepository>()));

  sl.registerLazySingleton(() => GetAllDamagedUseCase(sl<DamagedRepository>()));
  sl.registerLazySingleton(() => CreateDamagedUseCase(sl<DamagedRepository>()));
  sl.registerLazySingleton(() => DeleteDamagedUseCase(sl<DamagedRepository>()));

  sl.registerLazySingleton(() => GetAllExpensesUseCase(sl<ExpenseRepository>()));
  sl.registerLazySingleton(() => CreateExpenseUseCase(sl<ExpenseRepository>()));
  sl.registerLazySingleton(() => UpdateExpenseUseCase(sl<ExpenseRepository>()));
  sl.registerLazySingleton(() => DeleteExpenseUseCase(sl<ExpenseRepository>()));

  sl.registerLazySingleton(() => GetAllAccountsUseCase(sl<AccountRepository>()));
  sl.registerLazySingleton(() => CreateAccountUseCase(sl<AccountRepository>()));
  sl.registerLazySingleton(() => UpdateAccountUseCase(sl<AccountRepository>()));
  sl.registerLazySingleton(() => DeleteAccountUseCase(sl<AccountRepository>()));

  sl.registerLazySingleton(() => GetAllJournalEntriesUseCase(sl<JournalEntryRepository>()));
  sl.registerLazySingleton(() => CreateJournalEntryUseCase(sl<JournalEntryRepository>()));

  sl.registerLazySingleton(() => GetReportSummaryUseCase(sl<ReportRepository>()));
  sl.registerLazySingleton(() => GetRecentSalesUseCase(sl<ReportRepository>()));
  sl.registerLazySingleton(() => GetRecentExpensesUseCase(sl<ReportRepository>()));

  // BLoCs / Cubits
  sl.registerFactory(() => AuthCubit(
    loginUseCase: sl(),
    logoutUseCase: sl(),
    getCurrentUserUseCase: sl(),
    isLoggedInUseCase: sl(),
  ));
  sl.registerFactory(() => DashboardCubit(sl()));
  sl.registerFactory(() => UserBloc(
    getAll: sl(), create: sl(), update: sl(), delete: sl(),
  ));
  sl.registerFactory(() => CustomerBloc(
    getAll: sl(), create: sl(), update: sl(), delete: sl(), search: sl(),
  ));
  sl.registerFactory(() => ProductBloc(
    getAll: sl(), create: sl(), update: sl(), delete: sl(), search: sl(),
  ));
  sl.registerFactory(() => SaleBloc(getAll: sl(), create: sl()));
  sl.registerFactory(() => PurchaseBloc(getAll: sl(), create: sl()));
  sl.registerFactory(() => BondBloc(getAll: sl(), create: sl(), update: sl(), delete: sl()));
  sl.registerFactory(() => TransferBloc(getAll: sl(), create: sl(), delete: sl()));
  sl.registerFactory(() => DamagedBloc(getAll: sl(), create: sl(), delete: sl()));
  sl.registerFactory(() => ExpenseBloc(getAll: sl(), create: sl(), update: sl(), delete: sl()));
  sl.registerFactory(() => AccountBloc(getAll: sl(), create: sl(), update: sl(), delete: sl()));
  sl.registerFactory(() => JournalEntryBloc(getAll: sl(), create: sl()));
  sl.registerFactory(() => ReportCubit(getSummary: sl(), getRecentSales: sl(), getRecentExpenses: sl()));
}
