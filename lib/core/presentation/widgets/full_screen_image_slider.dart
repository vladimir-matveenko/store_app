import 'package:carousel_slider/carousel_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/carousel_slider.dart';
import 'package:store_app/core/presentation/widgets/image_counter.dart';
import 'package:store_app/features/products/presentation/widgets/carousel_slider_item.dart';

import 'image_box.dart';

class FullScreenImageSlider extends StatefulWidget {
  const FullScreenImageSlider({
    super.key,
    required this.images,
    required this.initialPage,
  });

  final List<String> images;
  final int initialPage;

  static void show(
    BuildContext context, {
    required List<String> images,
    int initialPage = 0,
  }) {
    showDialog(
      context: context,
      fullscreenDialog: true,
      barrierColor: Colors.black,
      barrierDismissible: true,
      builder: (_) =>
          FullScreenImageSlider(images: images, initialPage: initialPage),
    );
  }

  @override
  State<FullScreenImageSlider> createState() => _FullScreenImageSliderState();
}

class _FullScreenImageSliderState extends State<FullScreenImageSlider> {
  final controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      alignment: .center,
      children: [
        CarouselSliderWidget(
          itemCount: widget.images.length,
          initialPage: widget.initialPage,
          itemBuilder: (context, index, x) {
            final image = widget.images[index];
            return CarouselSliderItem(
              image: image,
              current: index,
              total: widget.images.length,
              customImage: Stack(
                alignment: .center,
                children: [
                  InteractiveViewer(
                    minScale: 1,
                    maxScale: 4,
                    child: ImageBox(imageUrl: image),
                  ),
                  Align(
                    alignment: .bottomCenter,
                    child: ImageCounter(
                      current: index,
                      total: widget.images.length,
                    ),
                  ),
                ],
              ),
            );
          },
          controller: controller,
        ),
        Positioned(
          top: 0,
          right: 0,
          child: IconButton(
            style: IconButton.styleFrom(backgroundColor: Colors.transparent),
            onPressed: () {
              context.pop();
            },
            icon: Icon(
              Icons.close,
              size: 32.0,
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
