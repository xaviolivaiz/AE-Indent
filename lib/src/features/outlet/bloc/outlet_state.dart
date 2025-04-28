import 'package:ae_indent/src/models/api_models/outlets_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class OutletState{}

abstract class OutletActionState extends OutletState{}

class OutletInitialState extends OutletState{}

class OutletInitialFetchState extends OutletState{}

class OutletLoadingState extends OutletState{}

class OutletSuccessState extends OutletState{

  final OutletsDataModel items;

  OutletSuccessState({required this.items});

}

class OutletErrorState extends OutletState{

  final String message;

  OutletErrorState({required this.message});

}

class AddOutletLoadingState extends OutletState{}

class AddOutletSuccessState extends OutletState{}

class AddOutletErrorState extends OutletState{}

class DeleteOutletState extends OutletState{}

class DeleteOutletLoadingState extends OutletState{}

class DeleteOutletSuccessState extends OutletState{}

class DeleteOutletErrorState extends OutletState{}

class SuccessNavigationState extends OutletActionState{}

class FailureToastState extends OutletActionState{

  final String message;

  FailureToastState({required this.message});

}

class UpdateOutletLoadingState extends OutletState{}

class UpdateOutletSuccessState extends OutletState{}

class UpdateOutletErrorState extends OutletState{}