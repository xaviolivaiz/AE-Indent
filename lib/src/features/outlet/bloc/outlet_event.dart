import 'package:meta/meta.dart';

@immutable
abstract class OutletEvent{}

class OutletInitialFetchEvent extends OutletEvent{

  final bool isAdmin;

  OutletInitialFetchEvent({required this.isAdmin});

}

class AddOutletEvent extends OutletEvent{

  final Map<String,dynamic> data;

  AddOutletEvent({required this.data});

}

class DeleteOutletEvent extends OutletEvent{

  final String id;

  DeleteOutletEvent({required this.id});

}

class SearchOutletEvent extends OutletEvent{

  final String keyword;
  final bool isAdmin;

  SearchOutletEvent({required this.isAdmin, required this.keyword});

}

class UpdateOutletEvent extends OutletEvent{

  final Map<String,dynamic> data;

  UpdateOutletEvent({required this.data});

}