import 'dart:async';
import 'dart:developer';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/repository/adjust_price_repository.dart';
import 'package:ae_indent/src/features/product/repository/outlet_pending_repository.dart';
import 'package:ae_indent/src/features/product/repository/product_repository.dart';
import 'package:ae_indent/src/models/api_models/add_load_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/add_stock_response_model.dart';
import 'package:ae_indent/src/models/api_models/adjusted_products_model.dart';
import 'package:ae_indent/src/models/api_models/delete_load_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart' as load_product_model;
import 'package:ae_indent/src/models/api_models/outlet_pending_data_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart' as stocks_model;
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class LoadBloc extends Bloc<LoadEvent,LoadState>{

  final ProductRepository _productRepository = ProductRepository();
  final OutletPendingRepository _outletPendingRepository = OutletPendingRepository();
  final AdjustPriceRepository _adjustPriceRepository = AdjustPriceRepository();
  final AuthRepository _authRepository = AuthRepository();

  LoadBloc() : super(LoadInitialState()){
    on<AddLoadDatePickedEvent>(_addLoadDatePickedEvent);
    on<AddLoadSelectedFormatEvent>(_addLoadSelectedFormatEvent);
    on<AddLoadSelectedCategoryEvent>(_addLoadSelectedCategoryEvent);
    on<AddLoadProductEvent>(_addLoadProductEvent);
    on<LoadProductsFetchEvent>(_loadProductFetchEvent);
    on<DeleteLoadProductEvent>(_deleteLoadProductEvent);
    on<UpdateSalesLoadProductsValue>(_updateLoadProductsValue);
    on<LoadBillingProductsFetchEvent>(_loadBillingProductsFetchEvent);
    on<SearchBillingProductsEvent>(_searchLoadBillingProductsFetchEvent);
    on<StocksBillingFetchEvent>(_stocksBillingFetchEvent);
    on<SearchStocksBillingEvent>(_searchStocksBillingEvent);
    on<AddStockEvent>(_addStockEvent);
    on<UpdateSalesStocksProductsValue>(_updateSalesStocksProductsValue);
  }

  DateTime _chosenDate = DateTime.now();
  String _selectedFormat = 'L';
  String _selectedCategory = '';
  double _grandTotal = 0;
  final List<int> _selectedSaleIds = <int>[];
  double _pendingAmount = 0;

  DateTime get chosenDate => _chosenDate;
  String get selectedFormat => _selectedFormat;
  String get selectedCategory => _selectedCategory;
  double get grandTotal => _grandTotal;
  List<int> get selectedSaleIds => _selectedSaleIds;
  double get pendingAmount => _pendingAmount;

  FutureOr<void> _addLoadDatePickedEvent(AddLoadDatePickedEvent event, Emitter<LoadState> emit) async {

    _chosenDate = event.dateTime;

    emit(AddLoadDateSelectedState());

  }

  FutureOr<void> _addLoadSelectedFormatEvent(AddLoadSelectedFormatEvent event, Emitter<LoadState> emit) async {

    _selectedFormat = event.format;

    emit(AddLoadSelectedFormatState());

  }

  FutureOr<void> _addLoadSelectedCategoryEvent(AddLoadSelectedCategoryEvent event, Emitter<LoadState> emit) async {

    _selectedCategory = event.category;

    emit(AddLoadSelectedCategoryState());

  }

  FutureOr<void> _addLoadProductEvent(AddLoadProductEvent event, Emitter<LoadState> emit) async {

    emit(AddLoadProductLoadingState());

    await _authRepository.fetchSavedUser().then((UserDataModel value) async{

      final AddLoadProductResponseModel response = await _productRepository.addLoadProduct(
          data: event.data
      );

      if(bool.parse(response.status.toString()) == true){

        emit(AddLoadProductSuccessState());

        if(event.data['assigned'] == value.email){

          emit(CounterSalesLoadSuccessNavigationState());

        }else{

          emit(LoadSuccessNavigationState());

        }

      }else{

        emit(AddLoadProductErrorState());
        emit(LoadFailureToastState(
            message: response.message.toString()
        ));

      }
    }).onError((Object? err, StackTrace trace){

      emit(AddLoadProductErrorState());
      emit(LoadFailureToastState(
          message: err.toString()
      ));

    });

  }

  FutureOr<void> _loadProductFetchEvent(LoadProductsFetchEvent event, Emitter<LoadState> emit) async {

    try{

      emit(LoadProductsLoadingState());

      if(event.outlet != null ){

        final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
          'outlet' : event.outlet.toString(),
          'emp_id' : event.empId
        });

        _pendingAmount = double.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      }

      if(event.category == 'All'){

        final load_product_model.LoadProductsDataModel items = await _productRepository.fetchLoadProducts(event.empId);

        emit(LoadProductsSuccessState(
            items: items
        ));

      }else{

        final load_product_model.LoadProductsDataModel items = await _productRepository.fetchLoadProductsByCategory(event.category, event.empId);

        emit(LoadProductsSuccessState(
            items: items
        ));

      }

    }catch(e){

      emit(LoadProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _deleteLoadProductEvent(DeleteLoadProductEvent event, Emitter<LoadState> emit) async {

    emit(DeleteLoadProductLoadingState());

    final DeleteLoadProductResponseModel response = await _productRepository.deleteLoadProduct(
        id: event.id
    );

    if(bool.parse(response.status.toString().toLowerCase()) == true){

      emit(DeleteLoadProductSuccessState());
      emit(LoadSuccessNavigationState());

    }else{

      emit(LoadFailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _updateLoadProductsValue(UpdateSalesLoadProductsValue event, Emitter<LoadState> emit) async {

    if (state is LoadProductsSuccessState) {

      _grandTotal = 0;

      final LoadProductsSuccessState currentState = state as LoadProductsSuccessState;
      final List<load_product_model.Data> updatedItems = currentState.items.data!.map((load_product_model.Data item) {

        if (item.id == event.itemId) {

          if(event.totalProductPrice != 0){

            if(!_selectedSaleIds.contains(event.itemId)){

              _selectedSaleIds.add(item.id!.toInt());

            }

            _grandTotal += event.totalProductPrice;

          }

          return load_product_model.Data(
              id: item.id,
              productId: item.productId,
              shift: item.shift,
              productName: item.productName,
              productDetails: item.productDetails,
              productPrice: item.productPrice,
              productCategory: item.productCategory,
              imageUrl: item.imageUrl,
              quantity: event.newQuantity,
              maxQuantity: item.maxQuantity,
              date: item.date,
              empId: item.empId,
              totalProductPrice: event.totalProductPrice.toString(),
              updated: item.updated,
              created: item.created
          );

        }else{

          if(_selectedSaleIds.contains(item.id)){

            _grandTotal += double.parse(item.totalProductPrice.toString());

          }

          return item;

        }

      }).toList();

      emit(LoadProductsSuccessState(
          items: load_product_model.LoadProductsDataModel(
              data: updatedItems
          )
      ));

    }

  }

  FutureOr<void> _loadBillingProductsFetchEvent(LoadBillingProductsFetchEvent event, Emitter<LoadState> emit) async {

    try{

      emit(LoadProductsLoadingState());

      final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
        'outlet' : event.outlet,
        'emp_id' : event.empId
      });

      _pendingAmount = double.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      final AdjustedProductsModel items = await _adjustPriceRepository.fetchAdjustProducts(
          ownerId: event.ownerId,
          outlet: event.outlet
      );

      final load_product_model.LoadProductsDataModel productItems = await _productRepository.fetchLoadBillingProducts(event.date, event.shift, event.empId);

      final List<load_product_model.Data> updatedItems = productItems.data!.map((load_product_model.Data item) {

        for(int i=0; i<items.data!.length; i++){

          if(items.data![i].name.toString() == item.productName.toString()){

            return load_product_model.Data(
                id: item.id,
                productId: item.productId,
                productName: item.productName,
                productDetails: item.productDetails,
                productPrice: items.data![i].price,
                productCategory: item.productCategory,
                imageUrl: item.imageUrl,
                quantity: item.quantity,
                maxQuantity: item.maxQuantity,
                date: item.date,
                totalProductPrice: item.totalProductPrice,
                empId: item.empId,
                updated: item.updated,
                created: item.created
            );

          }

        }

        return item;

      }).toList();

      emit(LoadProductsSuccessState(
          items: load_product_model.LoadProductsDataModel(
            data: updatedItems
          )
      ));

    }catch(e){

      emit(LoadProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchLoadBillingProductsFetchEvent(SearchBillingProductsEvent event, Emitter<LoadState> emit) async {

    try{

      final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
        'outlet' : event.outlet.toString(),
        'emp_id' : event.empId
      });

      _pendingAmount = double.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      final LoadProductsSuccessState currentState = state as LoadProductsSuccessState;

      final List<load_product_model.Data> items = currentState.items.data as List<load_product_model.Data>;

      items.retainWhere((load_product_model.Data data){

        final String name = data.productName!.toString().toLowerCase();
        final bool nameMatches = name.contains(event.keyword.toLowerCase());

        if (nameMatches == true) {

          return true;

        }

        if (event.keyword.isEmpty) {

          return false;

        }

        return false;

      });

      emit(LoadProductsSuccessState(
          items: load_product_model.LoadProductsDataModel(
              data: items
          )
      ));

    }catch(e){

      emit(LoadProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _stocksBillingFetchEvent(StocksBillingFetchEvent event, Emitter<LoadState> emit) async {

    try{

      emit(StocksLoadingState());

      final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
        'outlet' : event.outlet,
        'emp_id' : event.empId
      });

      _pendingAmount = double.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      final AdjustedProductsModel items = await _adjustPriceRepository.fetchAdjustProducts(
          ownerId: event.ownerId,
          outlet: event.outlet
      );

      final stocks_model.StocksDataModel productItems = await _productRepository.fetchStocksBillingProducts(event.empId);

      final List<stocks_model.Data> updatedItems = productItems.data!.map((stocks_model.Data item) {

        for(int i=0; i<items.data!.length; i++){

          if(items.data![i].name.toString() == item.productName.toString()){

            return stocks_model.Data(
                id: item.id,
                productId: item.productId,
                productName: item.productName,
                productDetails: item.productDetails,
                productPrice: items.data![i].price,
                productCategory: item.productCategory,
                imageUrl: item.imageUrl,
                quantity: item.quantity,
                maxQuantity: item.maxQuantity,
                ownerId: item.ownerId,
                totalProductPrice: item.totalProductPrice,
                updated: item.updated,
                created: item.created
            );

          }

        }

        return item;

      }).toList();

      emit(StocksSuccessState(
          items: stocks_model.StocksDataModel(
              data: updatedItems
          )
      ));

    }catch(e){

      emit(StocksErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchStocksBillingEvent(SearchStocksBillingEvent event, Emitter<LoadState> emit) async {

    try{

      final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
        'outlet' : event.outlet.toString(),
        'emp_id' : event.empId
      });

      _pendingAmount = double.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      final StocksSuccessState currentState = state as StocksSuccessState;

      final List<stocks_model.Data> items = currentState.items.data as List<stocks_model.Data>;

      items.retainWhere((stocks_model.Data data){

        final String name = data.productName!.toString().toLowerCase();
        final bool nameMatches = name.contains(event.keyword.toLowerCase());

        if (nameMatches == true) {

          return true;

        }

        if (event.keyword.isEmpty) {

          return false;

        }

        return false;

      });

      emit(StocksSuccessState(
          items: stocks_model.StocksDataModel(
              data: items
          )
      ));

    }catch(e){

      emit(StocksErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _addStockEvent(AddStockEvent event, Emitter<LoadState> emit) async {

    emit(AddStockLoadingState());

    final AddStockResponseModel response = await _productRepository.addStock(
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      // await FirebaseAnalytics.instance.logEvent(
      //     name: 'load = ${event.data}'
      // );

      log(response.data.toString());
      emit(AddStockSuccessState());
      emit(LoadSuccessNavigationState());

    }else{

      log(response.data!.toJson().toString());

      emit(AddStockErrorState());
      emit(LoadFailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _updateSalesStocksProductsValue(UpdateSalesStocksProductsValue event, Emitter<LoadState> emit) async {

    if (state is StocksSuccessState) {

      _grandTotal = 0;

      final StocksSuccessState currentState = state as StocksSuccessState;
      final List<stocks_model.Data> updatedItems = currentState.items.data!.map((stocks_model.Data item) {

        log(item.ownerId.toString());

        if (item.id == event.itemId) {

          if(event.totalProductPrice != 0){

            if(!_selectedSaleIds.contains(event.itemId)){

              _selectedSaleIds.add(item.id!.toInt());

            }

            _grandTotal += event.totalProductPrice;

          }

          return stocks_model.Data(
              id: item.id,
              productId: item.productId,
              productName: item.productName,
              productDetails: item.productDetails,
              productPrice: item.productPrice,
              productCategory: item.productCategory,
              imageUrl: item.imageUrl,
              quantity: event.newQuantity,
              maxQuantity: item.maxQuantity,
              ownerId: item.ownerId,
              totalProductPrice: event.totalProductPrice.toString(),
              updated: item.updated,
              created: item.created
          );

        }else{

          if(_selectedSaleIds.contains(item.id)){

            _grandTotal += double.parse(item.totalProductPrice.toString());

          }

          return item;

        }

      }).toList();

      emit(StocksSuccessState(
          items: stocks_model.StocksDataModel(
              data: updatedItems
          )
      ));

    }

  }

}