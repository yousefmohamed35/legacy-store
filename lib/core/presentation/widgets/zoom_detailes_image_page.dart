import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';

import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../utilities/theme/app_colors.dart';
import 'app_cached_network_image.dart';


@RoutePage()
class ZoomDetailImagePage extends StatefulWidget {
  const ZoomDetailImagePage({super.key, required this.imageLinks, this.index});

  final List<String> imageLinks;
  final int? index;

  @override
  State<ZoomDetailImagePage> createState() => _ZoomDetailImagePageState();
}

class _ZoomDetailImagePageState extends State<ZoomDetailImagePage>
    with SingleTickerProviderStateMixin {
  late final PageController _pageController;
  final double minScale = 1;
  final double maxScale = 4;
  late TransformationController? controller;
  late AnimationController? animationController;
  Animation<Matrix4>? animation;
  TapDownDetails? tapDownDetails;
  OverlayEntry? entry;

  @override
  void initState() {
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
    //     overlays: [SystemUiOverlay.bottom]);
    _pageController = PageController(
      initialPage: widget.index ?? 0,
      keepPage: true,
      viewportFraction: 1,
    );
    controller = TransformationController();
    animationController =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 300),
        )..addListener(() {
          controller?.value = animation!.value;
        });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    controller?.dispose();
    animationController?.dispose();
  }

  void resetAnimation() {
    animation = Matrix4Tween(
      begin: controller?.value,
      end: Matrix4.identity(),
    ).animate(CurveTween(curve: Curves.easeOut).animate(animationController!));

    animationController?.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Container(
        color: AppColors.secondaryColor,
        child: Stack(
          children: [
            PhotoViewGallery.builder(
              scrollPhysics: const BouncingScrollPhysics(),
              builder: (BuildContext context, int index) {
                return PhotoViewGalleryPageOptions(
                  imageProvider: CachedNetworkImageProvider(
                    widget.imageLinks[index],
                  ),
                  initialScale: PhotoViewComputedScale.contained * 1.0,
                  heroAttributes: PhotoViewHeroAttributes(
                    tag: widget.imageLinks[index],
                  ),
                  minScale: PhotoViewComputedScale.contained * 1.0,
                  maxScale: PhotoViewComputedScale.covered * 1.8,
                );
              },
              itemCount: widget.imageLinks.length,
              loadingBuilder: (context, event) => const Center(
                child: SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: CircularProgressIndicator(),
                ),
              ),
              //backgroundDecoration: widget.backgroundDecoration,
              pageController: _pageController,
              onPageChanged: (v) {},
            ),
            Positioned.directional(
              textDirection: context.textDirection,
              start: 24.toWidth,
              top: 45.toHeight,
              child: Icon(Icons.close, color: Colors.white, size: 30.toFont),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                top: false,
                child: Container(
                  margin: EdgeInsets.only(bottom: 12.toHeight),
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    // activeIndex: pageNumber,
                    count: widget.imageLinks.length,
                    effect: SlideEffect(
                      activeDotColor: Colors.white,
                      dotColor: AppColors.textFieldFilledColor.withOpacity(0.5),
                      dotWidth: 6.toWidth,
                      dotHeight: 6.toWidth,
                      spacing: 3.toWidth,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildImage(int index) {
    return Builder(
      builder: (context) => InteractiveViewer(
        transformationController: controller,
        clipBehavior: Clip.none,
        panEnabled: false,
        minScale: minScale,
        maxScale: maxScale,
        scaleEnabled: true,
        child: AspectRatio(
          aspectRatio: 1,
          child: AppCachedNetworkImage(
            imageUrl: (widget.imageLinks[index]),
            // ImageType.url,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  void showOverlay(BuildContext context, int index) {
    entry = OverlayEntry(
      builder: (context) {
        return buildImage(index);
      },
    );

    final overlay = Overlay.of(context);
    overlay.insert(entry!);
  }
}
