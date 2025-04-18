import 'package:ae_indent/src/models/api_models/products_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class AdjustPriceState{}

abstract class AdjustPriceActionState extends AdjustPriceState{}

class AdjustPriceInitialState extends AdjustPriceState{}

class UpdateProductPriceLoadingState extends AdjustPriceState{}

class UpdateProductPriceSuccessState extends AdjustPriceState{}

class UpdateProductPriceErrorState extends AdjustPriceState{

  final String message;

  UpdateProductPriceErrorState({required this.message});

}

class SuccessNavigationState extends AdjustPriceActionState{}

class FailureToastState extends AdjustPriceActionState{

  final String message;

  FailureToastState({required this.message});

}

class AdjustProductsInitialState extends AdjustPriceState{}

class AdjustProductsLoadingState extends AdjustPriceState{}

class AdjustProductsSuccessState extends AdjustPriceState{

  final ProductsDataModel items;

  AdjustProductsSuccessState({required this.items});

}

class AdjustProductsErrorState extends AdjustPriceState{

  final String message;

  AdjustProductsErrorState({required this.message});

}