import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/remaining_products_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class RemainingProductRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<RemainingProductsModel> fetchProducts(String date) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.remainingProductsEndPoint, <String, String>{'date' : date});
      return response = RemainingProductsModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  // Future<AddProductResponse> addProduct({required Map<String,dynamic> data}) async{
  //
  //   try{
  //
  //     dynamic response = await _apiService.getPostFormApiResponse(ApiUrls.outletsEndPoint, data);
  //     return response = AddProductResponse.fromJson(response);
  //
  //   }catch(e){
  //
  //     rethrow;
  //
  //   }
  //
  // }

  // Future<DeleteProductResponseModel> deleteProduct({required String id}) async{
  //
  //   try{
  //
  //     dynamic response = await _apiService.getDeleteApiResponse('${ApiUrls.productsActionEndPoint}/$id/');
  //     return response = DeleteProductResponseModel.fromJson(response);
  //
  //   }catch(e){
  //
  //     rethrow;
  //
  //   }
  //
  // }

}