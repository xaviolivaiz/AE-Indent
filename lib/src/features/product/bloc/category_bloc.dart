import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/category_event.dart';
import 'package:ae_indent/src/features/product/bloc/category_state.dart';
import 'package:ae_indent/src/features/product/repository/product_repository.dart';
import 'package:ae_indent/src/models/api_models/category_data_model.dart';
import 'package:bloc/bloc.dart';

class CategoryBloc extends Bloc<CategoryEvent,CategoryState>{

  final ProductRepository _productRepository = ProductRepository();

  CategoryBloc() : super(CategoryInitialState()){
    on<CategoryInitialFetchEvent>(_categoryInitialFetchEvent);
  }

  FutureOr<void> _categoryInitialFetchEvent(CategoryInitialFetchEvent event, Emitter<CategoryState> emit) async {

    emit(CategoryLoadingState());

    final CategoryDataModel items = await _productRepository.fetchCategories();

    emit(CategorySuccessState(
        items: items
    ));

  }

}