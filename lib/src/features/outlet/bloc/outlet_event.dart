import 'package:meta/meta.dart';

@immutable
abstract class OutletEvent{}

class OutletInitialFetchEvent extends OutletEvent{}

class AddOutletEvent extends OutletEvent{

  final String docId;
  final Map<String,dynamic> data;

  AddOutletEvent({required this.data, required this.docId});

}