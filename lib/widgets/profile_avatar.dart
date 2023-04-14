import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String? image;

  const ProfileAvatar({super.key, this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 148,
      height: 148 / 2,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -(148 / 2),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).canvasColor,
                  width: 6,
                ),
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(28),
              ),
              width: 148,
              child: AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: image == null
                      ? Image.asset('assets/images/avatar.png')
                      : Image.network(image!),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
