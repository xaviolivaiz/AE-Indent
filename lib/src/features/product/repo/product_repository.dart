import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_collections.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductRepository{

  static Future<List<ProductDataModel>> fetchProducts() async {

    try{

      final QuerySnapshot<Map<String,dynamic>> response = await FirebaseFirestore.instance.collection(ApiCollections.productCollection).get().timeout(
          const Duration(seconds: 10)
      );

      return response.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> item) => ProductDataModel.fromJson(item.data())).toList();

    }catch (e){

      return <ProductDataModel>[];

    }

  }

  static Future<bool> addProducts({required String id, required dynamic data}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.productCollection).doc(id).set(data).timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

  static Future<bool> updateProducts({required String id, required dynamic data}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.productCollection).doc(id).update(data).timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

  static Future<bool> deleteProduct({required String id}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.productCollection).doc(id).delete().timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

}