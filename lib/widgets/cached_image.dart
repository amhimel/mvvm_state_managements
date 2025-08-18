import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CachedImageWidget extends StatelessWidget {
  const CachedImageWidget( {super.key,required this.imageUrl, this.width, this.height, this.fit, required Icon Function(dynamic context, dynamic url, dynamic error) errorWidget});
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double defaultWidth = size.width * 0.3;
    final double defaultHeight = size.height * 0.2;
    return  CachedNetworkImage(
      height: height ?? defaultHeight,
      width: width ?? defaultWidth,
      fit: fit ?? BoxFit.cover,
      imageUrl: imageUrl,
    );
  }
}
