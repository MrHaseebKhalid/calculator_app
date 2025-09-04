import "package:calculator/utils/my_routes.dart";
import "package:calculator/utils/theme_notifier.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:velocity_x/velocity_x.dart";

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    return Drawer(
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(height: 25),
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                tooltip: "Back",
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.arrow_back),
              ),
            ),
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(color: context.theme.shadowColor),
                accountName: Text(
                  "Name : Haseeb Khalid",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                  ),
                ),
                accountEmail: Text(
                  "Email : m***********d@gmail.com",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 15.0,
                  ),
                ),
                currentAccountPicture: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 2, color: Colors.white),
                  ),
                  child: CircleAvatar(
                    backgroundImage: AssetImage("assets/images/my_image.jpg"),
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.calculate_outlined),
              onTap: () {
                Navigator.pushNamed(context, MyRoutes.calculatorRoute);
              },
              title: Text(
                "Calculator",
                textScaler: TextScaler.linear(1.1),
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              leading: Icon(Icons.history_outlined),
              onTap: () {
                Navigator.pushNamed(context, MyRoutes.historyRoute);
              },
              title: Text(
                "History",
                textScaler: TextScaler.linear(1.1),
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              leading: Icon(CupertinoIcons.mail),
              title: Text(
                "Mail me",
                textScaler: TextScaler.linear(1.1),
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              leading: Icon(Icons.color_lens_outlined),
              title: Text(
                "Theme",
                textScaler: TextScaler.linear(1.1),
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.light_mode_outlined),
                  Switch(
                    value: themeNotifier.isDarkMode,
                    onChanged: (bool newValue) {
                      themeNotifier.toggleTheme(newValue);
                    },
                  ),
                  Icon(Icons.dark_mode),
                ],
              ),
            ),
            SizedBox(height: 190),
            Divider(color: context.theme.cardColor, thickness: 2.0),
            SizedBox(height: 20),
            BottomAppBar(
              color: context.theme.cardColor,
              child: Row(
                children: [
                  Container(
                    alignment: Alignment(0, -0.7),
                    child: Icon(Icons.person, size: 23.0),
                  ),
                  Text(
                    """ Developed by :
                          "Haseeb Khalid" """,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
