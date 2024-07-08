import 'package:ae_indent/src/models/cash_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_collections.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CashRepository{

  static Future<List<CashDataModel>> fetchCashData() async {

    try{

      final QuerySnapshot<Map<String,dynamic>> response = await FirebaseFirestore.instance.collection(ApiCollections.cashInHandCollection).get().timeout(
          const Duration(seconds: 10)
      );

      return response.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> item) => CashDataModel.fromJson(item.data())).toList();

    }catch (e){

      return <CashDataModel>[];

    }

  }

  static Future<bool> deleteOutlet({required String id}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.cashInHandCollection).doc(id).delete().timeout(
          const Duration(seconds: 15)
      );
      return true;

    } catch (e) {

      return false;

    }

  }

}