import 'dart:async';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/features/product/bloc/adjust_price_event.dart';
import 'package:ae_indent/src/features/product/bloc/adjust_price_state.dart';
import 'package:ae_indent/src/features/product/repository/adjust_price_repository.dart';
import 'package:ae_indent/src/features/product/repository/product_repository.dart';
import 'package:ae_indent/src/models/api_models/adjust_price_response_model.dart' as response_model;
import 'package:ae_indent/src/models/api_models/adjusted_products_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart' as product_model;
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:bloc/bloc.dart';

class AdjustPriceBloc extends Bloc<AdjustPriceEvent,AdjustPriceState>{

  final AdjustPriceRepository _adjustPriceRepository = AdjustPriceRepository();
  final AuthRepository _authRepository = AuthRepository();
  final ProductRepository _productRepository = ProductRepository();

  AdjustPriceBloc() : super(AdjustPriceInitialState()){
    on<UpdateProductPriceEvent>(_updatePriceEvent);
    on<AdjustedProductsInitialFetchEvent>(_adjustedProductsInitialFetchEvent);
    on<UpdateProductsPrice>(_updateProductsPrice);
  }

  final List<int> _changedProductPriceIds = <int>[];

  List<int> get changedProductPriceIds => _changedProductPriceIds;

  FutureOr<void> _updatePriceEvent(UpdateProductPriceEvent event, Emitter<AdjustPriceState> emit) async {

    emit(UpdateProductPriceLoadingState());

    try{

      final response_model.AdjustPriceResponseModel response = await _adjustPriceRepository.updatePrice(
          data: event.data
      );

      if(bool.parse(response.status.toString()) == true){

        emit(UpdateProductPriceSuccessState());
        emit(SuccessNavigationState());

      }else{

        emit(UpdateProductPriceErrorState(
            message: response.message.toString()
        ));
        emit(FailureToastState(
            message: response.message.toString()
        ));

      }

    }catch(e){

      emit(UpdateProductPriceErrorState(
        message: e.toString()
      ));

      emit(FailureToastState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _adjustedProductsInitialFetchEvent(AdjustedProductsInitialFetchEvent event, Emitter<AdjustPriceState> emit) async {

    emit(AdjustProductsLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        final AdjustedProductsModel items = await _adjustPriceRepository.fetchAdjustProducts(
          ownerId: event.isAdmin ? value.empId.toString() : value.ownerId.toString(),
          outlet: event.outletName
        );

        final product_model.ProductsDataModel productItems = await _productRepository.fetchProducts(value.empId.toString());

        final List<product_model.Data> updatedItems = productItems.data!.map((product_model.Data item) {

          for(int i=0; i<items.data!.length; i++){

            if(items.data![i].name.toString() == item.name.toString()){

              return product_model.Data(
                id: item.id,
                name: item.name,
                details: item.details,
                price: items.data![i].price,
                category: item.category,
                image: item.image,
                quantity: item.quantity,
                ownerId: item.ownerId,
                updated: item.updated,
                created: item.created
              );

            }

          }

          return item;

        }).toList();

        emit(AdjustProductsSuccessState(
            items: product_model.ProductsDataModel(
              data: updatedItems
            )
        ));

      }).onError((Object? err, StackTrace trace){

        emit(AdjustProductsErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(AdjustProductsErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _updateProductsPrice(UpdateProductsPrice event, Emitter<AdjustPriceState> emit) async {

    if (state is AdjustProductsSuccessState) {

      final AdjustProductsSuccessState currentState = state as AdjustProductsSuccessState;
      final List<product_model.Data> updatedItems = currentState.items.data!.map((product_model.Data item) {

        if (item.id == event.itemId) {

          if(!_changedProductPriceIds.contains(event.itemId)){

            _changedProductPriceIds.add(event.itemId);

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

      emit(AdjustProductsSuccessState(
          items: product_model.ProductsDataModel(
              data: updatedItems
          )
      ));

    }

  }

}