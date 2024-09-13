import 'package:ae_indent/src/models/remaining_products_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class RemainingProductState{}

class RemainingProductInitialState extends RemainingProductState{}

class RemainingProductFetchState extends RemainingProductState{}

class RemainingProductLoadingState extends RemainingProductState{}

class RemainingProductSuccessState extends RemainingProductState{

  final RemainingProductsModel items;

  RemainingProductSuccessState({required this.items});

}

class RemainingProductErrorState extends RemainingProductState{

  final String message;

  RemainingProductErrorState({required this.message});

}