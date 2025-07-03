import 'package:flutter/material.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/widget/responsive_builder.dart';

class BigButton extends StatelessWidget {
  static const double desktopWidth = 100.0;
  static const double mobileWidth = 90.0;

  // final String imageAsset; // Changed from IconData to String
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const BigButton({
    // required this.imageAsset, // Updated constructor parameter
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sizingInformation =
        SizingInformation(MediaQuery.sizeOf(context).width);
    final buttonWidth =
        sizingInformation.isDesktop ? desktopWidth : mobileWidth;
    return SizedBox(
      width: buttonWidth,
      height: filled ? 100 : 65.0,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.secondaryContainerIfDark,
          foregroundColor: 
               colorScheme.onSecondaryContainerIfDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: EdgeInsets.only(
              left: 2,
              right: 2,
              top: 10 + desktopPaddingFix,
              bottom: 8 + desktopPaddingFix),
        ),
        onPressed: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment:
              MainAxisAlignment.center, // Center the content vertically
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/img/$label.png', // Use Image.asset to display the image
              // width: 60, // Set the width of the image
              height: filled ? 40 : 60, // Set the height of the image
              fit: BoxFit.contain, // Adjust the fit as needed
            ),
            SizedBox(height: filled ? 10 : 20),
            FittedBox(
              alignment: Alignment.bottomCenter,
              child: Text(
                label,
                maxLines: 1,
                style: filled
                    ? Theme.of(context).textTheme.titleSmall
                    : Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
