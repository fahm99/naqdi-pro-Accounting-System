import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/product_usecases.dart';

abstract class ProductState extends Equatable {
  const ProductState();
  @override
  List<Object?> get props => [];
}
class ProductInitial extends ProductState {}
class ProductLoading extends ProductState {}
class ProductLoaded extends ProductState {
  final List<ProductEntity> products;
  const ProductLoaded(this.products);
  @override
  List<Object?> get props => [products];
}
class ProductError extends ProductState {
  final String message;
  const ProductError(this.message);
  @override
  List<Object?> get props => [message];
}

abstract class ProductEvent extends Equatable {
  const ProductEvent();
  @override
  List<Object?> get props => [];
}
class LoadProductsEvent extends ProductEvent {}
class CreateProductEvent extends ProductEvent {
  final ProductEntity entity;
  const CreateProductEvent(this.entity);
}
class UpdateProductEvent extends ProductEvent {
  final ProductEntity entity;
  const UpdateProductEvent(this.entity);
}
class DeleteProductEvent extends ProductEvent {
  final String id;
  const DeleteProductEvent(this.id);
}
class SearchProductsEvent extends ProductEvent {
  final String query;
  const SearchProductsEvent(this.query);
}

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetAllProductsUseCase getAll;
  final CreateProductUseCase create;
  final UpdateProductUseCase update;
  final DeleteProductUseCase delete;
  final SearchProductsUseCase search;
  List<ProductEntity> _allProducts = [];

  ProductBloc({required this.getAll, required this.create, required this.update, required this.delete, required this.search}) : super(ProductInitial()) {
    on<LoadProductsEvent>((_, emit) async {
      emit(ProductLoading());
      final result = await getAll();
      result.fold((l) => emit(ProductError(l.message)), (r) { _allProducts = r; emit(ProductLoaded(r)); });
    });
    on<CreateProductEvent>((event, emit) async {
      final result = await create(event.entity);
      result.fold((l) => emit(ProductError(l.message)), (_) => add(LoadProductsEvent()));
    });
    on<UpdateProductEvent>((event, emit) async {
      final result = await update(event.entity);
      result.fold((l) => emit(ProductError(l.message)), (_) => add(LoadProductsEvent()));
    });
    on<DeleteProductEvent>((event, emit) async {
      final result = await delete(event.id);
      result.fold((l) => emit(ProductError(l.message)), (_) => add(LoadProductsEvent()));
    });
    on<SearchProductsEvent>((event, emit) async {
      final q = event.query.trim();
      if (q.isEmpty) { emit(ProductLoaded(_allProducts)); return; }
      final result = await search(q);
      result.fold((l) => emit(ProductError(l.message)), (r) => emit(ProductLoaded(r)));
    });
  }
}
