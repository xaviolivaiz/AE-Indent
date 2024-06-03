import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:flutter/material.dart';

class OutletDetail extends StatefulWidget {

  final OutletDataModel data;

  const OutletDetail({super.key, required this.data});

  @override
  State<OutletDetail> createState() => _OutletDetailState();
}

class _OutletDetailState extends State<OutletDetail> {

  @override
  Widget build(BuildContext context) {

    return const Scaffold();

  }

}