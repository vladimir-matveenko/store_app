import 'dart:convert';
import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/error/failure.dart';

import 'extensions.dart';

@immutable
class AppUtils {
  const AppUtils._();

  static String gerFailureMessage(Failure failure) {
    var message = 'errors.unknownError'.tr();
    if (failure is UnauthorizedFailure) {
      message = 'errors.unauthorizedError'.tr();
    } else if (failure is InvalidCredentialsFailure) {
      message = 'errors.wrongEmailOrPassword'.tr();
    } else if (failure is ServerFailure) {
      message = 'errors.serverError'.tr();
    } else if (failure is UnknownFailure) {
      if (failure.message?.isNotEmpty == true) {
        message = failure.message!;
      }
    }
    return message;
  }

  static String getFirstLetter(String name) {
    if (name.isEmpty) return '';
    return name.substring(0, 1);
  }

  static String getFirstName(String name) {
    if (name.isEmpty) return '';
    return name.split(' ').first;
  }

  static String getLastName(String name) {
    if (name.isEmpty) return '';
    return name.split(' ').last;
  }

  static List<T> parseList<T>(
    List<dynamic> list,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (list.isEmpty) {
      return [];
    }
    return list
        .map((jsonItem) => fromJson(jsonItem as Map<String, dynamic>))
        .toList();
  }

  static String? fieldRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'fieldValidation.fieldIsRequired'.tr();
    }
    return null;
  }

  static BoxConstraints getModalDialogConstraints(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final isLandscape = context.isLandscape();
    return BoxConstraints(
      maxHeight: isLandscape
          ? screenSize.height - 32.0
          : screenSize.height * 0.7,
      maxWidth: isLandscape
          ? screenSize.height - 32.0
          : screenSize.width - 32.0,
    );
  }

  static String getSupportedImageExtension(String? fileName) {
    final extension = fileName?.split('.').last.toLowerCase();

    return switch (extension) {
      'png' || 'webp' => extension!,
      _ => 'jpg',
    };
  }

  static String normalizeFileName(String originalName, String ext) {
    final base = originalName.split('.').first;

    return '$base.$ext';
  }

  static Future<void> precacheImages(
    BuildContext context, {
    required List<String> images,
    VoidCallback? onDone,
  }) async {
    try {
      await Future.wait(
        images.map((image) async {
          try {
            if (image.startsWith('http')) {
              await precacheImage(CachedNetworkImageProvider(image), context);
            } else if (image.toLowerCase().endsWith('.svg')) {
              final loader = SvgAssetLoader(image);
              await svg.cache.putIfAbsent(
                loader.cacheKey(null),
                () => loader.loadBytes(null),
              );
            } else {
              await precacheImage(AssetImage(image), context);
            }
          } catch (e, stackTrace) {
            log(
              'Failed to precache image: $image',
              error: e,
              stackTrace: stackTrace,
            );
          }
        }),
      );
    } finally {
      if (context.mounted) {
        onDone?.call();
      }
    }
  }

  static Future<dynamic> loadJsonFromAssets(String jsonPath) async {
    try {
      final String jsonString = await rootBundle.loadString(jsonPath);
      final decoded = jsonDecode(jsonString);
      if (decoded is List) {
        return decoded
            .map((item) => Map<String, dynamic>.from(item as Map))
            .toList();
      }
      return Map<String, dynamic>.from(decoded);
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }
}
