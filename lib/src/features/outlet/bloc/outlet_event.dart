import 'package:meta/meta.dart';

@immutable
abstract class OutletEvent{}

class OutletInitialFetchEvent extends OutletEvent{}

class SearchOutletEvent extends OutletEvent{

  final String text;

  SearchOutletEvent({required this.text});

}

class AddOutletEvent extends OutletEvent{

  final String docId;
  final Map<String,dynamic> data;

  AddOutletEvent({required this.data, required this.docId});

}