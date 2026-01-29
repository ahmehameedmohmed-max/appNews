 abstract class Endpoint{
 String get getBaseUrl ;


}

class NewsEndpoint extends Endpoint{
  static  const  String baseUrl="https://newsapi.org/v2/";
  static const String apiKey="4a08348795ce4016a9f44eb9cf515f3b";
  static const String topHeadlinesPath="top-headlines?country=us&category=business&apiKey=$apiKey";
  
  @override
   String get getBaseUrl => "https://newsapi.org/v2/";
 

    
  // static String get baseUrl => _baseUrl;
 
}

class AuthEndpoint extends Endpoint{
  // static const String baseUrl="https://dummyjson.com/";
  static const String loginPath="auth/login";
  
  @override
  String get getBaseUrl => "https://dummyjson.com/";
 

  // static String getLoginPath() {
  //   return "$baseUrl$loginPath";
  // }
}