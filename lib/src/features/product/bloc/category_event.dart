import 'package:meta/meta.dart';

@immutable
abstract class CategoryEvent{}

class CategoryInitialFetchEvent extends CategoryEvent{}