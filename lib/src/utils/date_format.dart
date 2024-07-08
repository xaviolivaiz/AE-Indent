class DateFormat{

  static String getDate(String dateTime){

    final List<String> splitDate = dateTime.split(' ');

    return splitDate.first;

  }

  static String changeDateFormat(String date){

    final List<String> splitDate = date.split('-');

    return '${splitDate.last}/${splitDate[1]}/${splitDate.first}';

  }

}