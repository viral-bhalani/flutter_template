import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/style_manager/style_manager.dart';

class AppImageNetwork extends StatelessWidget {
  const AppImageNetwork({
    super.key,
    required this.imageUrl,
    required this.placeholder,
    required this.errorImage,
    this.fit,
    this.width,
    this.height,
  });

  final String imageUrl;
  final Widget placeholder;
  final String errorImage;
  final BoxFit? fit;

  final double? width;
  final double? height;

  Widget _getPlaceHolderView() {
    return SizedBox(
      width: width,
      height: height,
      child: placeholder,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return _getPlaceHolderView();
    }
    return imageUrl.contains("http")
        ? CachedNetworkImage(
            imageUrl: imageUrl,
            fit: fit,
            width: width,
            height: height,
            placeholder: (context, url) {
              return _getPlaceHolderView();
            },
            progressIndicatorBuilder: (context, url, progress) {
              return CircularProgressIndicator(
                value: progress.progress,
              );
            },
            errorWidget: (context, url, error) {
              return Image.asset(
                errorImage,
                width: width,
                height: height,
              );
            },
          )
        : Image.asset(
            ImageAssets.logo,
            fit: fit,
            width: width,
            height: height,
          );
  }
}

class AppFileImage extends StatelessWidget {
  const AppFileImage({
    super.key,
    required this.file,
    this.fit,
    this.width,
    this.height,
  });

  final File file;
  final BoxFit? fit;

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.file(
      file,
      width: width,
      height: height,
      fit: fit,
    );
  }
}

class AppFileOrNetworkImage extends StatelessWidget {
  const AppFileOrNetworkImage({
    super.key,
    this.file,
    this.imageUrl,
    required this.placeholder,
    required this.errorImage,
    this.fit,
    this.width,
    this.height,
  });

  final File? file;
  final String? imageUrl;
  final Widget placeholder;
  final String errorImage;
  final BoxFit? fit;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    if (file != null) {
      return AppFileImage(
        file: file!,
        fit: fit,
        height: height,
        width: width,
      );
    } else {
      return AppImageNetwork(
        imageUrl: imageUrl ?? "",
        placeholder: placeholder,
        errorImage: errorImage,
        fit: fit,
        height: height,
        width: width,
      );
    }
  }
}
