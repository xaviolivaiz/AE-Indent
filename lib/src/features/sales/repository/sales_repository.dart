import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/add_sale_response_model.dart';
import 'package:ae_indent/src/models/api_models/add_stock_sale_response_model.dart';
import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class SalesRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<AddSaleResponseModel> addSale({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.saleProductsEndPoint, data);
      return response = AddSaleResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<SalesFilterModel> fetchSalesFilter(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.salesFilterEndPoint, data);
      return response = SalesFilterModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<SalesOutletDetailModel> salesOutletDetail(String outletName, String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
        ApiUrls.salesOutletsDetailEndPoint, <String, String>{'outlet' : outletName, 'emp_id': empId}
      );
      return response = SalesOutletDetailModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<SalesOutletProductDetailModel> salesOutletProductDetail(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
          ApiUrls.salesOutletProductDetailEndPoint, data
      );
      return response = SalesOutletProductDetailModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<SalesFilterModel> fetchSales(String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
          ApiUrls.salesEndPoint, <String, String>{'emp_id': empId}
      );
      return response = SalesFilterModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksSalesModel> fetchStocksSalesFilter(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.stocksSalesFilterEndPoint, data);
      return response = StocksSalesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksSalesModel> stocksSalesOutletDetail(String outletName, String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
          ApiUrls.stocksSalesOutletsDetailEndPoint, <String, String>{'outlet' : outletName, 'emp_id': empId}
      );
      return response = StocksSalesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksSalesModel> fetchStocksSales(String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
          ApiUrls.stockSalesEndPoint, <String, String>{'emp_id': empId}
      );
      return response = StocksSalesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<AddStockSaleResponseModel> addStockSale({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.stockSalesEndPoint, data);
      return response = AddStockSaleResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<SalesFilterModel> fetchMonthSalesFilter(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.monthSalesFilterEndPoint, data);
      return response = SalesFilterModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksSalesModel> fetchStocksMonthSalesFilter(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.monthStocksSalesFilterEndPoint, data);
      return response = StocksSalesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksSalesModel> fetchStocksDateSalesFilter(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.dateStocksSalesFilterEndPoint, data);
      return response = StocksSalesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}