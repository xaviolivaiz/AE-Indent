import 'package:ae_indent/src/models/api_models/purchased_product_detail_model.dart';
import 'package:ae_indent/src/models/api_models/purchased_products_data_model.dart';
import 'package:ae_indent/src/models/api_models/purchased_stocks_data_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class PurchasedProductState{}

abstract class PurchasedProductActionState extends PurchasedProductState{}

class PurchasedProductInitialState extends PurchasedProductState{}

class PurchasedProductDetailFetchState extends PurchasedProductState{}

class PurchasedProductDetailLoadingState extends PurchasedProductState{}

class PurchasedProductDetailSuccessState extends PurchasedProductState{

  final PurchasedProductDetailModel items;

  PurchasedProductDetailSuccessState({required this.items});

}

class PurchasedProductDetailErrorState extends PurchasedProductState{

  final String message;

  PurchasedProductDetailErrorState({required this.message});

}

class PurchasedProductFetchState extends PurchasedProductState{}

class PurchasedProductLoadingState extends PurchasedProductState{}

class PurchasedProductSuccessState extends PurchasedProductState{

  final List<PurchasedProductsDataModel> items;

  PurchasedProductSuccessState({required this.items});

}

class PurchasedProductErrorState extends PurchasedProductState{

  final String message;

  PurchasedProductErrorState({required this.message});

}

class PurchasedStockDetailFetchState extends PurchasedProductState{}

class PurchasedStockDetailLoadingState extends PurchasedProductState{}

class PurchasedStockDetailSuccessState extends PurchasedProductState{

  final StocksSalesModel items;

  PurchasedStockDetailSuccessState({required this.items});

}

class PurchasedStockDetailErrorState extends PurchasedProductState{

  final String message;

  PurchasedStockDetailErrorState({required this.message});

}

class PurchasedStockFetchState extends PurchasedProductState{}

class PurchasedStockLoadingState extends PurchasedProductState{}

class PurchasedStockSuccessState extends PurchasedProductState{

  final List<PurchasedStocksDataModel> items;

  PurchasedStockSuccessState({required this.items});

}

class PurchasedStockErrorState extends PurchasedProductState{

  final String message;

  PurchasedStockErrorState({required this.message});

}