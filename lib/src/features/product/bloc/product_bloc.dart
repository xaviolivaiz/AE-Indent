import 'dart:async';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/product/repository/product_repository.dart';
import 'package:ae_indent/src/models/api_models/add_product_response.dart';
import 'package:ae_indent/src/models/api_models/delete_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart' as product_model;
import 'package:ae_indent/src/models/api_models/update_product_response_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:bloc/bloc.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{

  final ProductRepository _productRepository = ProductRepository();
  final AuthRepository _authRepository = AuthRepository();

  ProductBloc() : super(ProductInitialState()){
    on<ProductsInitialFetchEvent>(_productInitialFetchEvent);
    on<AddProductEvent>(_addProductEvent);
    on<DeleteProductEvent>(_deleteProductEvent);
    on<SearchProductsEvent>(_searchProductsEvent);
    on<PickImageEvent>(_pickImageEvent);
    on<SwitchedEvent>(_switchedEvent);
    on<UpdateLoadProductsValue>(_updateLoadProductsValue);
    on<UpdateProductEvent>(_updateProductEvent);
    on<UpdateProductsPrice>(_updateProductsPrice);
  }

  String _selectedImage = '';
  String _switchValue = 'Gram';
  final List<String> _ddList = <String>['Gram','Litre', 'Piece', 'Box'];
  final List<int> _selectedProductIds = <int>[];
  final List<int> _changedProductPriceIds = <int>[];
  String _ownerId = '';

  String get selectedImage => _selectedImage;
  String get switchValue => _switchValue;
  List<String> get ddList => _ddList;
  List<int> get selectedProductIds => _selectedProductIds;
  List<int> get changedProductPriceIds => _changedProductPriceIds;

  FutureOr<void> _productInitialFetchEvent(ProductsInitialFetchEvent event, Emitter<ProductState> emit) async {

    emit(ProductLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        _ownerId = value.empId.toString();

        final product_model.ProductsDataModel items = await _productRepository.fetchProducts(value.empId.toString());

        emit(ProductSuccessState(
            items: items
        ));

      }).onError((Object? err, StackTrace trace){

        emit(ProductErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(ProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchProductsEvent(SearchProductsEvent event, Emitter<ProductState> emit) async {

    emit(ProductLoadingState());

    await _productRepository.fetchProducts(_ownerId).then((product_model.ProductsDataModel value){

      value.data!.retainWhere((product_model.Data data){

        final String name = data.name!.toLowerCase();
        final bool nameMatches = name.contains(event.keyword);

        if (nameMatches == true) {

          return true;

        }

        if (event.keyword.isEmpty) {

          return false;

        }

        return false;

      });

      emit(ProductSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(ProductErrorState(
        message: error.toString()
      ));

    });

  }

  FutureOr<void> _addProductEvent(AddProductEvent event, Emitter<ProductState> emit) async {

    emit(AddProductLoadingState());

    final AddProductResponse response = await _productRepository.addProduct(
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      emit(AddProductSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(AddProductErrorState());
      emit(FailureToastState(
        message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _deleteProductEvent(DeleteProductEvent event, Emitter<ProductState> emit) async {

    emit(DeleteProductLoadingState());

    final DeleteProductResponseModel response = await _productRepository.deleteProduct(
        id: event.id
    );

    if(bool.parse(response.status.toString().toLowerCase()) == true){

    emit(DeleteProductSuccessState());
    emit(SuccessNavigationState());

    }else{

    emit(FailureToastState(
        message: response.message.toString()
    ));

    }

  }

  FutureOr<void> _pickImageEvent(PickImageEvent event, Emitter<ProductState> emit) async {

    _selectedImage = event.image;

    emit(PickedImageState());

  }

  FutureOr<void> _switchedEvent(SwitchedEvent event, Emitter<ProductState> emit) async {

    _switchValue = event.value;

    emit(SwitchedState());

  }

  FutureOr<void> _updateLoadProductsValue(UpdateLoadProductsValue event, Emitter<ProductState> emit) async {

    if (state is ProductSuccessState) {

      final ProductSuccessState currentState = state as ProductSuccessState;
      final List<product_model.Data> updatedItems = currentState.items.data!.map((product_model.Data item) {

        if (item.id == event.itemId) {

          if(!_selectedProductIds.contains(event.itemId)){

            _selectedProductIds.add(item.id!.toInt());

          }

          return product_model.Data(
              id: item.id,
              name: item.name,
              details: item.details,
              price: item.price,
              category: item.category,
              image: item.image,
              quantity: event.newQuantity,
            updated: item.updated,
            created: item.created
          );

        }

        return item;

      }).toList();

      emit(ProductSuccessState(
          items: product_model.ProductsDataModel(
            data: updatedItems
          )
      ));

    }

  }

  FutureOr<void> _updateProductEvent(UpdateProductEvent event, Emitter<ProductState> emit) async {

    emit(UpdateProductLoadingState());

    final UpdateProductResponseModel response = await _productRepository.updateProduct(event.data);

    if(bool.parse(response.status.toString()) == true){

      emit(UpdateProductSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(UpdateProductErrorState());
      emit(FailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _updateProductsPrice(UpdateProductsPrice event, Emitter<ProductState> emit) async {

    if (state is ProductSuccessState) {

      final ProductSuccessState currentState = state as ProductSuccessState;
      final List<product_model.Data> updatedItems = currentState.items.data!.map((product_model.Data item) {

        if (item.id == event.itemId) {

          if(!_changedProductPriceIds.contains(event.itemId)){

            _changedProductPriceIds.add(item.id!.toInt());

          }

          return product_model.Data(
              id: item.id,
              name: item.name,
              details: item.details,
              price: event.newPrice,
              category: item.category,
              image: item.image,
              quantity: item.quantity,
              ownerId: item.ownerId,
              updated: item.updated,
              created: item.created
          );

        }

        return item;

      }).toList();

      emit(ProductSuccessState(
          items: product_model.ProductsDataModel(
              data: updatedItems
          )
      ));

    }

  }

}