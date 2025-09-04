import "package:auto_size_text/auto_size_text.dart";
import "package:flutter/material.dart";
import "package:velocity_x/velocity_x.dart";
import "package:calculator/backend/history.dart";

class HistoryDisplay extends StatefulWidget {
  const HistoryDisplay({super.key});

  @override
  State<HistoryDisplay> createState() => _HistoryDisplayState();
}

class _HistoryDisplayState extends State<HistoryDisplay> {
  @override
  Widget build(BuildContext context) {
    return (History.historyList!.isEmpty)
        ? Center(child: "No History".text.bold.xl2.make())
        : ListView.builder(
            itemCount: History.historyList!.length,
            itemBuilder: (context, index) => Container(
              constraints: BoxConstraints(maxHeight: 150.0, maxWidth: 270.0),
              margin: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(width: 2.0, color: Colors.grey),
                borderRadius: BorderRadius.circular(16.0),
                color: context.theme.cardColor,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    height: 80,
                    width: 220,
                    child: Card(
                      color: context.theme.splashColor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                    
                        children: [
                          AutoSizeText(
                            "Input : ${History.historyList![index]["input"]}",
                    
                            minFontSize: 5.0,
                            maxFontSize: 20.0,
                          ),
                          AutoSizeText(
                            "Result : ${History.historyList![index]["result"]}",
                            minFontSize: 5.0,
                            maxFontSize: 30.0,
                          ),
                        ],
                      ).p(4),
                    ),
                  ),
                  InkWell(
                    
                    onTap: () {
                      History.removeHistory(index);
                      setState(() {});
                    },
                    child: Container(
                      constraints: BoxConstraints(
                        minHeight: 69.0,
                        minWidth: 65.0,
                        maxHeight: 69.0,
                        maxWidth: 65.0,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.0),
                        color: context.theme.splashColor,
                      ),
                      child: Icon(Icons.delete, size: 30.0),
                    ),
                  ),
                ],
              ).pLTRB(10.0, 10.0, 14.0, 10.0),
            ).pLTRB(20, 0, 20, 0),
          ).pOnly(top: 30.0, bottom: 30.0);
  }
}
