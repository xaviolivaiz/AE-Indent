import 'package:ae_indent/src/models/api_models/category_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class CategoryState{}

abstract class CategoryActionState extends CategoryState{}

class CategoryInitialState extends CategoryState{}

class CategoryFetchState extends CategoryState{}

class CategoryLoadingState extends CategoryState{}

class CategorySuccessState extends CategoryState{

  final CategoryDataModel items;

  CategorySuccessState({required this.items});

}

class CategoryErrorState extends CategoryState{

  final String message;

  CategoryErrorState({required this.message});

}