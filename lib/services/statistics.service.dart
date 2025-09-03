class StatisticsService {
  static StatisticsService? _instance;
  static StatisticsService get instance => _instance ??= StatisticsService._();

  int numberOfPlayers = 0;
  int numberOfCoaches = 0;

  int numberOfMales = 0;
  int numberOfFemales = 0;

  int numberOfUsers = 0;
  int numberOfPosts = 0;
  int numberOfComments = 0;

  int numberOfLikes = 0;

  int numberOfFollowers = 0;
  int numberOfReports = 0;

  StatisticsService._();
}
