class DateFormat{

  static String formattedTime({required int timeInSecond}) {

    final int sec = timeInSecond % 60;
    final int min = (timeInSecond / 60).floor();
    final String minute = min.toString().length <= 1 ? '0$min' : '$min';
    final String second = sec.toString().length <= 1 ? '0$sec' : '$sec';
    return '$minute : $second';

  }

  static String getDate(String dateTime){

    final List<String> splitDate = dateTime.split(' ');

    return splitDate.first;

  }

  static String changeDateFormat(String date){

    final List<String> splitDate = date.split('-');

    return '${splitDate.last}/${splitDate[1]}/${splitDate.first}';

  }

}