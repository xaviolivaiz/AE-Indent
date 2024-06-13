import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_collections.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OutletRepository{

  static Future<List<OutletDataModel>> fetchOutlets() async {

    try{

      final QuerySnapshot<Map<String,dynamic>> response = await FirebaseFirestore.instance.collection(ApiCollections.outletCollection).get().timeout(
          const Duration(seconds: 10)
      );

      return response.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> item) => OutletDataModel.fromJson(item.data())).toList();

    }catch (e){

      return <OutletDataModel>[];

    }

  }

  static Future<bool> addOutlet({required String docId, required dynamic data}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.outletCollection).doc(docId).set(data).timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

  static Future<List<OutletProductsDataModel>> fetchOutletProducts({required String outletId}) async {

    try{

      final QuerySnapshot<Map<String,dynamic>> response = await FirebaseFirestore.instance.collection(ApiCollections.outletProductsCollection).where('outlet_id', isEqualTo: outletId).get().timeout(
          const Duration(seconds: 10)
      );

      return response.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> item) => OutletProductsDataModel.fromJson(item.data())).toList();

    }catch (e){

      return <OutletProductsDataModel>[];

    }

  }

  static Future<bool> addOutletProduct({required String outletName, required dynamic data}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.outletProductsCollection).doc(outletName).set(data).timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

}