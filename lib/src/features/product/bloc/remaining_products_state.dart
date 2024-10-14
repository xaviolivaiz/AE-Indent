import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class RemainingProductsState{}

abstract class RemainingProductsActionState extends RemainingProductsState{}

class RemainingProductsInitialState extends RemainingProductsState{}

class RemainingProductsFetchState extends RemainingProductsState{}

class RemainingProductsLoadingState extends RemainingProductsState{}

class RemainingProductsSuccessState extends RemainingProductsState{

  final RemainingProductsDataModel items;

  RemainingProductsSuccessState({required this.items});

}

class RemainingProductsErrorState extends RemainingProductsState{

  final String message;

  RemainingProductsErrorState({required this.message});

}

class DateSelectedState extends RemainingProductsState{}