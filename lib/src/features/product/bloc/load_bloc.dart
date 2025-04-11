import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/repository/outlet_pending_repository.dart';
import 'package:ae_indent/src/features/product/repository/product_repository.dart';
import 'package:ae_indent/src/models/api_models/add_load_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/delete_load_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart' as load_product_model;
import 'package:ae_indent/src/models/api_models/outlet_pending_data_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart' as product;
import 'package:bloc/bloc.dart';

class LoadBloc extends Bloc<LoadEvent,LoadState>{

  final ProductRepository _productRepository = ProductRepository();
  final OutletPendingRepository _outletPendingRepository = OutletPendingRepository();

  LoadBloc() : super(LoadInitialState()){
    on<AddLoadDatePickedEvent>(_addLoadDatePickedEvent);
    on<AddLoadSelectedFormatEvent>(_addLoadSelectedFormatEvent);
    on<AddLoadSelectedCategoryEvent>(_addLoadSelectedCategoryEvent);
    on<AddLoadSelectedProductEvent>(_addLoadSelectedProductEvent);
    on<AddLoadProductEvent>(_addLoadProductEvent);
    on<LoadProductsFetchEvent>(_loadProductFetchEvent);
    on<DeleteLoadProductEvent>(_deleteLoadProductEvent);
    on<UpdateSalesLoadProductsValue>(_updateLoadProductsValue);
    on<LoadBillingProductsFetchEvent>(_loadBillingProductsFetchEvent);
    on<SearchBillingProductsEvent>(_searchLoadBillingProductsFetchEvent);
  }

  DateTime _chosenDate = DateTime.now();
  String _selectedFormat = 'L';
  String _selectedCategory = '';
  final List<int> _selectedIndexes = <int>[];
  final List<product.Data> _selectedProducts = <product.Data>[];
  int _grandTotal = 0;
  final List<int> _selectedSaleIds = <int>[];
  int _pendingAmount = 0;

  DateTime get chosenDate => _chosenDate;
  String get selectedFormat => _selectedFormat;
  String get selectedCategory => _selectedCategory;
  List<int> get selectedIndexes => _selectedIndexes;
  List<product.Data> get selectedProducts => _selectedProducts;
  int get grandTotal => _grandTotal;
  List<int> get selectedSaleIds => _selectedSaleIds;
  int get pendingAmount => _pendingAmount;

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

  FutureOr<void> _addLoadSelectedProductEvent(AddLoadSelectedProductEvent event, Emitter<LoadState> emit) async {

   if(_selectedIndexes.contains(event.index)){

     _selectedProducts.remove(event.products);
     _selectedIndexes.remove(event.index);

   }else{

     _selectedProducts.add(event.products);
     _selectedIndexes.add(event.index);

   }

    emit(AddLoadSelectedProductState());

  }

  FutureOr<void> _addLoadProductEvent(AddLoadProductEvent event, Emitter<LoadState> emit) async {

    emit(AddLoadProductLoadingState());

    final AddLoadProductResponseModel response = await _productRepository.addLoadProduct(
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      emit(AddLoadProductSuccessState());
      emit(LoadSuccessNavigationState());

    }else{

      emit(AddLoadProductErrorState());
      emit(LoadFailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _loadProductFetchEvent(LoadProductsFetchEvent event, Emitter<LoadState> emit) async {

    try{

      emit(LoadProductsLoadingState());

      if(event.outlet != null ){

        final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
          'outlet' : event.outlet.toString(),
          'emp_id' : event.empId
        });

        _pendingAmount = int.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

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

            _grandTotal += int.parse(item.totalProductPrice.toString());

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

      if(event.outlet != null ){

        final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
          'outlet' : event.outlet.toString(),
          'emp_id' : event.empId
        });

        _pendingAmount = int.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      }

      final load_product_model.LoadProductsDataModel items = await _productRepository.fetchLoadBillingProducts(event.date, event.shift);

      emit(LoadProductsSuccessState(
          items: items
      ));

    }catch(e){

      emit(LoadProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchLoadBillingProductsFetchEvent(SearchBillingProductsEvent event, Emitter<LoadState> emit) async {

    try{

      emit(LoadProductsLoadingState());

      if(event.outlet != null ){

        final OutletPendingDataModel data = await _outletPendingRepository.fetchOutletPending(<String, String>{
          'outlet' : event.outlet.toString(),
          'emp_id' : event.empId
        });

        _pendingAmount = int.parse(data.data!.pending == null ? '0' : data.data!.pending.toString());

      }

      final load_product_model.LoadProductsDataModel items = await _productRepository.fetchLoadBillingProducts(event.date, event.shift);

      items.data!.retainWhere((load_product_model.Data data){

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
          items: items
      ));

    }catch(e){

      emit(LoadProductErrorState(
          message: e.toString()
      ));

    }

  }

}