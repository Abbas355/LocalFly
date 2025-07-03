import 'package:flutter/material.dart';
import 'package:localsend_app/pages/tabs/settings_tab.dart';
import 'package:localsend_app/widget/my_webview.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Drawer buildDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(color: Colors.blue),
          child:
              Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('Settings'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Scaffold(
                  appBar: AppBar(title: Text("Settings")),
                  body: SettingsTab(),
                ),
              ),
            );
          },
        ),
        // ListTile(
        //   leading: const Icon(Icons.apps),
        //   title: const Text('More Apps'),
        //   onTap: () async {
        //     Navigator.pop(context); // Close the drawer
        //     final abc = Uri.parse(
        //         'https://play.google.com/store/apps/developer?id=MIT+PROGRAMMER');
        //     await launchUrl(abc);
        //   },
        // ),
        ListTile(
          leading: const Icon(Icons.share_rounded),
          title: const Text('Share app'),
          onTap: () async {
            Navigator.pop(context); // Close the drawer
            Share.share(
                "https://play.google.com/store/apps/details?id=com.mitprogrammer.localfly2",
                subject: 'Shared Text');
          },
        ),
        ListTile(
          leading: const Icon(Icons.policy),
          title: const Text('Privacy Policy'),
          onTap: () {
            Navigator.pop(context); // Close the drawer
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const MyWebview(
                        yourURL:
                            'https://development.mitprogrammer.com/others/localfly-privacy.html',
                      )), // Navigate to History Screen
            );
          },
        ),
      ],
    ),
  );
}
