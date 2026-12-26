import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

Future<void> showCustomImageView(
  BuildContext context, {
  required List<String> images,
  PageController? pageController,
  int index = 0,
  Object? heroTag,
  void Function(int)? onPageChanged,
}) async {
  final initialIndex = images.isEmpty ? 0 : index.clamp(0, images.length - 1);
  if (images.isNotEmpty) {
    await precacheImage(FileImage(File(images[initialIndex])), context);
  }
  if (!context.mounted) return;

  final resolvedHeroTag = images.isEmpty
      ? const Object()
      : (heroTag ?? images[initialIndex]);

  Navigator.of(context).push<void>(
    PageRouteBuilder<void>(
      opaque: false,
      pageBuilder: (context, animation, secondaryAnimation) => CustomImageView(
        images,
        pageController: pageController,
        index: initialIndex,
        heroTag: resolvedHeroTag,
        onPageChanged: onPageChanged,
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 250),
      reverseTransitionDuration: const Duration(milliseconds: 200),
    ),
  );
}

class CustomImageView extends HookWidget {
  const CustomImageView(
    this.images, {
    super.key,
    this.pageController,
    this.index = 0,
    this.heroTag,
    this.onPageChanged,
  });
  final List<String> images;
  final PageController? pageController;
  final int index;
  final Object? heroTag;
  final void Function(int)? onPageChanged;

  @override
  Widget build(BuildContext context) {
    final controller = pageController ?? usePageController(initialPage: index);
    final dismissProgress = useState(0.0);
    final dragOffset = useState(0.0);
    final dragDuration = useState(Duration.zero);

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(
          color:
              Color.lerp(
                Colors.black,
                Colors.transparent,
                dismissProgress.value,
              ) ??
              Colors.black,
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onVerticalDragStart: (_) => dragDuration.value = Duration.zero,
          onVerticalDragUpdate: (details) {
            dragOffset.value += details.delta.dy;
            dismissProgress.value =
                (dragOffset.value.abs() / MediaQuery.sizeOf(context).height)
                    .clamp(0.0, 1.0);
          },
          onVerticalDragEnd: (details) {
            final height = MediaQuery.sizeOf(context).height;
            final velocity = details.primaryVelocity ?? 0;
            if (dragOffset.value.abs() > height * 0.25 ||
                (dragOffset.value.abs() > 20 && velocity.abs() > 800)) {
              Navigator.of(context).pop();
              return;
            }
            dragDuration.value = const Duration(milliseconds: 200);
            dragOffset.value = 0;
            dismissProgress.value = 0;
          },
          onVerticalDragCancel: () {
            dragDuration.value = const Duration(milliseconds: 200);
            dragOffset.value = 0;
            dismissProgress.value = 0;
          },
          child: AnimatedContainer(
            duration: dragDuration.value,
            transform: Matrix4.translationValues(0, dragOffset.value, 0),
            child: PhotoViewGallery.builder(
              builder: (BuildContext context, int index) {
                final pageTag = images[index];
                return PhotoViewGalleryPageOptions(
                  imageProvider: FileImage(File(images[index])),
                  minScale: PhotoViewComputedScale.contained * 0.8,
                  maxScale: PhotoViewComputedScale.contained * 3.0,
                  heroAttributes: PhotoViewHeroAttributes(
                    tag: index == this.index ? heroTag ?? pageTag : pageTag,
                  ),
                );
              },
              itemCount: images.length,
              loadingBuilder: (context, event) => Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    value: event == null
                        ? null
                        : event.expectedTotalBytes == null ||
                              event.expectedTotalBytes! <= 0
                        ? null
                        : event.cumulativeBytesLoaded /
                              event.expectedTotalBytes!,
                    strokeWidth: 2.3,
                    color: Colors.white,
                  ),
                ),
              ),
              backgroundDecoration: const BoxDecoration(
                color: Colors.transparent,
              ),
              pageController: controller,
              onPageChanged: onPageChanged,
            ),
          ),
        ),
      ],
    );
  }
}
