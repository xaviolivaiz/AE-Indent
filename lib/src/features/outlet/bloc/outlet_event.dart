import 'package:meta/meta.dart';

@immutable
abstract class OutletEvent{}

class OutletInitialFetchEvent extends OutletEvent{}

class AddOutletEvent extends OutletEvent{

  final Map<String,dynamic> data;

  AddOutletEvent({required this.data});

}

class DeleteOutletEvent extends OutletEvent{

  final String id;

  DeleteOutletEvent({required this.id});

}