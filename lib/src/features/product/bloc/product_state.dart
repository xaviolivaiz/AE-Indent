import 'package:ae_indent/src/models/category_data_model.dart';
import 'package:ae_indent/src/models/products_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class ProductState{}

abstract class ProductActionState extends ProductState{}

class ProductInitialState extends ProductState{}

class ProductFetchState extends ProductState{}

class ProductLoadingState extends ProductState{}

class ProductSuccessState extends ProductState{

  final ProductsDataModel items;

  ProductSuccessState({required this.items});

}

class ProductErrorState extends ProductState{

  final String message;

  ProductErrorState({required this.message});

}

class AddProductLoadingState extends ProductState{}

class AddProductSuccessState extends ProductState{}

class AddProductErrorState extends ProductState{}

class DeleteProductState extends ProductState{}

class DeleteProductLoadingState extends ProductState{}

class DeleteProductSuccessState extends ProductState{}

class DeleteProductErrorState extends ProductState{}

class SuccessNavigationState extends ProductActionState{}

class FailureToastState extends ProductActionState{}

class CategoryFetchState extends ProductState{}

class CategoryLoadingState extends ProductState{}

class CategorySuccessState extends ProductState{

  final CategoryDataModel items;

  CategorySuccessState({required this.items});

}

class CategoryErrorState extends ProductState{

  final String message;

  CategoryErrorState({required this.message});

}

class AddLoadProductLoadingState extends ProductState{}

class AddLoadProductSuccessState extends ProductState{}

class AddLoadProductErrorState extends ProductState{}

class DeleteLoadProductState extends ProductState{}

class DeleteLoadProductLoadingState extends ProductState{}

class DeleteLoadProductSuccessState extends ProductState{}

class DeleteLoadProductErrorState extends ProductState{}

class LoadProductInitialState extends ProductState{}

class LoadProductFetchState extends ProductState{}

class LoadProductLoadingState extends ProductState{}

class LoadProductSuccessState extends ProductState{

  final ProductsDataModel items;

  LoadProductSuccessState({required this.items});

}

class LoadProductErrorState extends ProductState{

  final String message;

  LoadProductErrorState({required this.message});

}