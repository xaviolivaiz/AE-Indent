import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class ProductState{}

abstract class ProductActionState extends ProductState{}

class ProductInitialState extends ProductState{}

class ProductInitialFetchState extends ProductState{}

class ProductLoadingState extends ProductState{}

class ProductSuccessState extends ProductState{

  final List<ProductDataModel> items;

  ProductSuccessState({required this.items});

}

class ProductErrorState extends ProductState{}

class AddProductLoadingState extends ProductActionState{}

class AddProductSuccessState extends ProductActionState{}

class AddProductErrorState extends ProductActionState{}

class UpdateProductLoadingState extends ProductActionState{}

class UpdateProductSuccessState extends ProductActionState{}

class UpdateProductErrorState extends ProductActionState{}

class DeleteProductLoadingState extends ProductActionState{}

class DeleteProductSuccessState extends ProductActionState{}

class DeleteProductErrorState extends ProductActionState{}

class SearchedOutletProductLoadingState extends ProductState{}

class SearchedOutletProductSuccessState extends ProductState{

  final List<OutletProductsDataModel> items;

  SearchedOutletProductSuccessState({required this.items});

}

class SearchedOutletProductErrorState extends ProductState{}

class OneLitreValueLoadingState extends ProductState{}

class SearchedProductLoadingState extends ProductState{}

class SearchedProductSuccessState extends ProductState{

  final List<ProductDataModel> items;

  SearchedProductSuccessState({required this.items});

}

class SearchedProductErrorState extends ProductState{

  final String message;

  SearchedProductErrorState({required this.message});

}