class History {
  static List<Map>? historyList = [];

  static addHistory(String input, String result) {
    historyList!.add({"input": input, "result": result});
  }

  static removeHistory(int index) {
    historyList!.removeAt((index));
  }

  static removeAllHistory() {
    historyList = [];
  }
}
