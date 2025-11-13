class ApiEndpoints {
  static const String authAnonymous = '/auth/anonymous';
  static const String authRegister = '/auth/register';
  static const String authLogin = '/auth/login';
  static const String authMe = '/auth/me';
  static const String topics = '/topics';
  static const String posts = '/posts';
  static String postDetail(String id) => '/posts/$id';
  static String postComments(String id) => '/posts/$id/comments';
  static const String aiChat = '/ai/chat';
  static const String wallet = '/wallet';
  static const String gifts = '/gifts';
  static const String sendGift = '/gifts/send';
  static const String report = '/report';
  static const String block = '/block';
}

