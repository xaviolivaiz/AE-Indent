import 'dart:async';
import 'dart:convert';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_event.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_state.dart';
import 'package:ae_indent/src/features/product/repository/purchased_products_repository.dart';
import 'package:ae_indent/src/models/api_models/purchased_product_detail_model.dart';
import 'package:ae_indent/src/models/api_models/purchased_products_data_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:bloc/bloc.dart';

class PurchasedProductBloc extends Bloc<PurchasedProductEvent,PurchasedProductState>{

  final PurchasedProductRepository _purchasedProductRepository = PurchasedProductRepository();
  final AuthRepository _authRepository = AuthRepository();
  double _billTotal = 0;

  double get billTotal => _billTotal;

  PurchasedProductBloc() : super(PurchasedProductInitialState()){
    on<PurchasedProductDetailFetchEvent>(_purchasedProductDetailFetchEvent);
    on<PurchasedProductFetchEvent>(_purchasedProductEvent);
  }

  FutureOr<void> _purchasedProductDetailFetchEvent(PurchasedProductDetailFetchEvent event, Emitter<PurchasedProductState> emit) async {

    emit(PurchasedProductDetailLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        final PurchasedProductDetailModel items = await _purchasedProductRepository.fetchPurchasedProductDetail(value.empId.toString(), event.outlet);

        emit(PurchasedProductDetailSuccessState(
            items: items
        ));

      }).onError((Object? err, StackTrace trace){

        emit(PurchasedProductDetailErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(PurchasedProductDetailErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _purchasedProductEvent(PurchasedProductFetchEvent event, Emitter<PurchasedProductState> emit) async {

    emit(PurchasedProductLoadingState());

    try{

      final List<dynamic> productDetailsList = jsonDecode(event.products.toString());
      final List<PurchasedProductsDataModel> productData = productDetailsList.map((dynamic ele){

        _billTotal += double.parse(ele['total_product_price']);

        return PurchasedProductsDataModel.fromJson(ele);

      }).toList();

      emit(PurchasedProductSuccessState(
          items: productData
      ));

    }catch(e){

      emit(PurchasedProductErrorState(
          message: e.toString()
      ));

    }

  }

}