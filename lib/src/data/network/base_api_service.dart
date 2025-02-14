abstract class BaseApiService{

  Future<dynamic> getApiResponse(String url);

  Future<dynamic> getPostApiResponse(String url, dynamic data);

  Future<dynamic> getDeleteApiResponse(String url);

  Future<dynamic> getPostFormApiResponse(String url, Map<String,dynamic> data);

  Future<dynamic> getQueryApiResponse(String url, Map<String,String> query);

  Future<dynamic> getPutFormApiResponse(String url, Map<String,dynamic> data);

}