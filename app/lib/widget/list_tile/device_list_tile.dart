import 'package:common/model/device.dart';
import 'package:flutter/material.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/ip_helper.dart';
import 'package:localsend_app/widget/custom_progress_bar.dart';
import 'package:localsend_app/widget/device_bage.dart';
import 'package:localsend_app/widget/fruit_profile.dart';
import 'package:localsend_app/widget/list_tile/custom_list_tile.dart';

class DeviceListTile extends StatelessWidget {
  final Device device;
  final bool isFavorite;

  /// If not null, this name is used instead of [Device.alias].
  /// This is the case when the device is marked as favorite.
  final String? nameOverride;

  final String? info;
  final double? progress;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const DeviceListTile({
    required this.device,
    this.isFavorite = false,
    this.nameOverride,
    this.info,
    this.progress,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final badgeColor = Color.lerp(
        Theme.of(context).colorScheme.secondaryContainer, Colors.white, 0.3)!;
    return CustomListTile(
      icon: FruitProfile(radius: 30, fruitName: nameOverride ?? device.alias),
      title: Text(nameOverride ?? device.alias,
          style: const TextStyle(fontSize: 20)),
      trailing: onFavoriteTap != null
          ? IconButton(
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              onPressed: onFavoriteTap,
            )
          : null,
      subTitle: Wrap(
        runSpacing: 10,
        spacing: 10,
        children: [
          if (info != null)
            Text(info!, style: const TextStyle(color: Colors.grey))
          else if (progress != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: CustomProgressBar(progress: progress!),
            )
          else ...[
            DeviceBadge(
              backgroundColor: badgeColor,
              foregroundColor:
                  Theme.of(context).colorScheme.onSecondaryContainer,
              label: '#${device.ip.visualId}',
            ),
            if (device.deviceModel != null)
              DeviceBadge(
                backgroundColor: badgeColor,
                foregroundColor:
                    Theme.of(context).colorScheme.onSecondaryContainer,
                label: device.deviceModel!,
              ),
          ],
        ],
      ),
      onTap: onTap,
    );
  }
}

class DeviceListTile2 extends StatelessWidget {
  final Device device;
  final String? subtitle;
  final String? nameOverride;
  final VoidCallback? onTap;

  const DeviceListTile2({
    required this.device,
    this.subtitle,
    this.nameOverride,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment
          .start, // Aligns children to the start of the column
      children: [
        Row(
          children: [
           FruitProfile(radius: 20, fruitName: nameOverride ?? device.alias),
            SizedBox(width: 8), // Adds some space between the icon and the text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nameOverride ?? device.alias,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  Opacity(
                    opacity: 0.5,
                    child: Text(
                      subtitle!,
                      style: const TextStyle(
                          fontSize: 12), // You can adjust the style as needed
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // You can add a GestureDetector or InkWell here to handle the onTap event
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 48, // Adjust height as needed
            color: Colors
                .transparent, // Make the container transparent to see the tap area
          ),
        ),
      ],
    );
  }
}
