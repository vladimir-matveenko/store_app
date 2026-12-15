import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/image_box.dart';
import 'package:store_app/core/presentation/widgets/image_counter.dart';

class CarouselSliderItem extends StatelessWidget {
  const CarouselSliderItem({
    super.key,
    this.image,
    this.current,
    this.total,
    this.customImage,
  });

  final String? image;
  final int? current;
  final int? total;
  final Widget? customImage;

  @override
  Widget build(BuildContext context) {
    if (customImage != null) {
      return customImage!;
    }
    if (image != null) {
      return Stack(
        alignment: .bottomCenter,
        children: [
          AspectRatio(aspectRatio: 1.0, child: ImageBox(imageUrl: image!)),
          if (current != null && total != null)
            Align(
              alignment: .bottomCenter,
              child: ImageCounter(current: current!, total: total!),
            ),
        ],
      );
    }
    return const SizedBox();
  }
}
