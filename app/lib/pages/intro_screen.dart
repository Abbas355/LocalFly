import 'package:flutter/material.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:routerino/routerino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IntroScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Spacer(),
            Center(
              child: Image.asset(
                'assets/img/intro.png', // Replace with the actual image path
                height: 180,
              ),
            ),
            SizedBox(height: 60),
            Text(
              'File sharing is\nnow easy.',
              // textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                // color: Colors.black87,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'You can share file anywhere, anybody\nwithin a minute. Explore now and enjoy it.',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => _navigateToHome(context),
                    child: Text('Explore', style: TextStyle(fontSize: 16)),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      // foregroundColor: Colors.black87,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey[300]!),
                    ),
                    onPressed: () => _navigateToHome(context),
                    child: Text('As a Guest', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }

  void _navigateToHome(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('introShown', true);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => RouterinoHome(
          builder: () => const HomePage(
            initialTab: HomeTab.send,
            appStart: true,
          ),
        ),
      ),
    );
  }
}
