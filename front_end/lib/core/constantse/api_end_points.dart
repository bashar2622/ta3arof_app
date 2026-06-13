class EndPoint {
  static const ipv4 = '192.168.1.113';
  static const String ip = 'http://$ipv4:8000';
  static const String baseUrl = '$ip/api';
  static const String imagesbaseUrl = ip;
  static const String broadcast = '$ip/broadcasting/auth';
  //Auth-------------------------------
  static const String login = '$baseUrl/login/';
  static const String register = '$baseUrl/register/';
  static const String logout = '$baseUrl/logout/';
  static const String profile = '$baseUrl/profile/';
  static const String refeshToken = '$baseUrl/refresh/';
  static const String images = '$imagesbaseUrl/storage/';
  static const String interests = '$baseUrl/interests/';
  static const String getAllUsers = '$baseUrl/getAllUsers/';
  static const String storeUserInterests = '$baseUrl/storeUserInterests/';
  static const String getAllUserDetails = '$baseUrl/getUserProfile';
  static const String searchForUserProfile = '$baseUrl/searchForUserProfile';
  static const String likeUser = '$baseUrl/likeUser/';
  static const String prizes = '$baseUrl/prize/';
  static const String prizeExchange = '$baseUrl/prize/exchange/';
  static const String whoILiked = '$baseUrl/likes/who-i-liked';
  static const String whoLikedMe = '$baseUrl/likes/who-liked-me';

  static const String whoIvisited = '$baseUrl/visits/i-visited';
  static const String whoVisiteMme = '$baseUrl/visits/who-visited-me';

  static const String getUserStore = '$baseUrl/getUserStore/';
  static const String purcheCoins = '$baseUrl/coins/purchase';
  static const String exchangePoints = '$baseUrl/exchangePoints/';
  static const String spin = '$baseUrl/spin/';
  static const String updateStatus = '$baseUrl/update_status';
  static const String updateFcmKey = '$baseUrl/update-fcm-token';
  static const String resetPassword = '$baseUrl/reset-password';
  static const String userNotification = '$baseUrl/notification/user';
  static const String userRequests = '$baseUrl/connections/user';
  static const String deleteNotification = '$baseUrl/notification/delete/';
  static const String markAsRead = '$baseUrl/notification/markAsRead/';
  static const String markAllAsRead = '$baseUrl/notification/markAllAsRead/';
  static const String getUnreadCount = '$baseUrl/notification/getUnreadCount';
  static const String userChats = '$baseUrl/chats/user/';
  static const String sendMessage = '$baseUrl/chat/send/';
  static const String getChatMessages = '$baseUrl/getChatMessages/';
  static const String blockUser = '$baseUrl/user/block/';
  static const String getOffers = '$baseUrl/getOffers';
  static const String claimOffer = '$baseUrl/claimOffer/';
  static const String getStreak = '$baseUrl/streak/';
  static const String checkInStreak = '$baseUrl/streak/check-in/';
  static const String unblockUser = '$baseUrl/unblockUser/';
  static const String getBlockedUsers = '$baseUrl/getBlockedUsers/';
  static const String sendOtp = '$baseUrl/send-otp';
  static const String verifyOtp = '$baseUrl/verify-otp';
  static const String sendTa3arofRequest = '$baseUrl/ta3arof/send';
  static const String responseTa3arofRequest = '$baseUrl/ta3arof/respond';
}
