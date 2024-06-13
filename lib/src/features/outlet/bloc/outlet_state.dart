import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class OutletState{}

abstract class OutletActionState extends OutletState{}

class OutletInitialState extends OutletState{}

class OutletInitialFetchState extends OutletState{}

class OutletLoadingState extends OutletState{}

class OutletSuccessState extends OutletState{

  final List<OutletDataModel> items;

  OutletSuccessState({required this.items});

}

class OutletErrorState extends OutletState{

  final String message;

  OutletErrorState({required this.message});

}

class AddOutletLoadingState extends OutletActionState{}

class AddOutletSuccessState extends OutletActionState{}

class AddOutletErrorState extends OutletActionState{}

class SearchedOutletState extends OutletState{}

class OutletProductInitialFetchState extends OutletState{}

class OutletProductLoadingState extends OutletState{}

class OutletProductSuccessState extends OutletState{

  final List<OutletProductsDataModel> items;

  OutletProductSuccessState({required this.items});

}

class OutletProductErrorState extends OutletState{

  final String message;

  OutletProductErrorState({required this.message});

}

class OutletStorePickedState extends OutletState{

  final String storeName;

  OutletStorePickedState({required this.storeName});

}

class AddOutletProductLoadingState extends OutletActionState{}

class AddOutletProductSuccessState extends OutletActionState{}

class AddOutletProductErrorState extends OutletActionState{}