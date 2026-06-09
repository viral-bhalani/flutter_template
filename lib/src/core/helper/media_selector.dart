import 'dart:io';
import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import '../../../src/core/theme_manager/theme_manager.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../generated/locale_keys.g.dart';
import '../../shared/widgets/widgets.dart';
import '../style_manager/style_manager.dart';
import '../utils/logger.dart';
import 'localization_helper.dart';

typedef ImageSelectionCallBack = void Function(File? file);

class MediaSelector {
  factory MediaSelector() {
    return _singleton;
  }

  static final MediaSelector _singleton = MediaSelector._internal();

  MediaSelector._internal() {
    Logger().v("Instance created MediaSelector");
  }

  ///Get Permission Message
  String _getMessageForPermission(ImageSource source) {
    if (source == ImageSource.camera) {
      return LocaleKeys.msgCameraPermission.tr();
    } else {
      return LocaleKeys.msgPhotoPermission.tr();
    }
  }

  /// Rational Permission Dialog
  void _showRationalPermissionDialog(BuildContext context, ImageSource source) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return CustomDialog(
              title: LocaleKeys.strPermissionRequired.tr(),
              message: _getMessageForPermission(source),
              actionButton1Text: LocaleKeys.btnCancel.tr(),
              actionButton2Text: LocaleKeys.btnOpenSettings.tr(),
              onActionButton1Pressed: () {
                Navigator.pop(context);
              },
              onActionButton2Pressed: () {
                Navigator.pop(context);
                openAppSettings();
              });
        });
  }

  //region Check for permission group
  Future<(bool, PermissionStatus)> checkForPermission(Permission permission,
      {bool isContinuous = false}) async {
    if (Platform.isIOS) {
      return await _checkPermissionForIOS(permission);
    } else if (Platform.isAndroid) {
      return await _checkPermissionForAndroid(permission, isContinuous);
    } else {
      return const (false, PermissionStatus.denied);
    }
  }

  //region IOS
  Future<(bool, PermissionStatus)> _checkPermissionForIOS(
      Permission permission) async {
    PermissionStatus permissionStatus = await permission.status;
    Logger().v(" PermissionStatus :: ${permissionStatus.toString()}");
    if (permissionStatus == PermissionStatus.granted) {
      return (true, permissionStatus);
    } else if (permissionStatus == PermissionStatus.limited) {
      return (true, permissionStatus);
    } else if (permissionStatus == PermissionStatus.denied) {
      Logger().v("PermissionGroup :: $permission");
      PermissionStatus status = await permission.request();
      return (status == PermissionStatus.granted, permissionStatus);
    } else {
      return (false, permissionStatus);
    }
  }

  //region Android
  Future<(bool, PermissionStatus)> _checkPermissionForAndroid(
      Permission permission, bool isContinuous) async {
    PermissionStatus permissionStatus = await permission.status;
    Logger().v(" PermissionStatus :: ${permissionStatus.toString()}");
    if (permissionStatus == PermissionStatus.granted) {
      return (true, permissionStatus);
    } else if (permissionStatus == PermissionStatus.denied) {
      PermissionStatus pStatus = await permission.request();
      Logger().v(" PermissionStatus :: ${pStatus.toString()}");
      if (pStatus == PermissionStatus.granted) {
        return (true, pStatus);
      } else if (pStatus == PermissionStatus.permanentlyDenied) {
        return (false, pStatus);
      } else {
        if (isContinuous) {
          bool status = await _checkPermissionForNeverAsk(permission);
          return (status, pStatus);
        } else {
          return (false, pStatus);
        }
      }
    } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
      return (false, permissionStatus);
    }
    return (false, permissionStatus);
  }

  Future<bool> _checkPermissionForNeverAsk(Permission permission) async {
    Logger().v("_check Permission For NeverAsk");
    PermissionStatus permissionStatus = await permission.request();
    Logger().v(" PermissionStatus :: ${permissionStatus.toString()}");
    if (permissionStatus == PermissionStatus.granted) {
      return true;
    } else if (permissionStatus == PermissionStatus.permanentlyDenied) {
      return false;
    } else {
      bool status = await _checkPermissionForNeverAsk(permission);
      return status;
    }
  }

  ///Open Image Picker for Image Selection
  Future<void> openMediaPicker(
    BuildContext context, {
    required ImageSource source,
    required ImageSelectionCallBack callBack,
    required bool isCropperEnable,
    required bool isRoundedCropper,
    bool isImageResize = true,
  }) async {
    ///Check Permission for camera
    if (source == ImageSource.camera) {
      final (permissionAllowed, permissionStatus) =
          await checkForPermission(Permission.camera);

      if (!permissionAllowed) {
        Logger().w("Permission Declined for Camera");
        if (permissionStatus == PermissionStatus.permanentlyDenied ||
            Platform.isIOS) {
          if (context.mounted) {
            _showRationalPermissionDialog(context, source);
          }
        }
        callBack(null);
        return;
      }
    }

    ///Check Permission for Gallery
    else {
      AndroidDeviceInfo? info;
      if (Platform.isAndroid) {
        final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
        info = await deviceInfoPlugin.androidInfo;
      }
      Permission permission =
          (Platform.isIOS || ((info?.version.sdkInt ?? 0) >= 33))
              ? Permission.photos
              : Permission.storage;
      final (permissionAllowed, permissionStatus) =
          await checkForPermission(permission);
      if (!permissionAllowed) {
        Logger().w("Permission Declined for Photo");
        if (permissionStatus == PermissionStatus.permanentlyDenied ||
            Platform.isIOS) {
          if (context.mounted) {
            _showRationalPermissionDialog(context, source);
          }
        }
        callBack(null);
        return;
      }
    }

    try {
      final ImagePicker picker = ImagePicker();
      XFile? pickedFile;
      if (isImageResize) {
        pickedFile = await picker.pickImage(
            source: source, maxHeight: 1080.0, maxWidth: 720.0);
      } else {
        pickedFile = await picker.pickImage(source: source);
      }

      File? selectedFile = (pickedFile != null) ? File(pickedFile.path) : null;

      if (isCropperEnable) {
        if (context.mounted) {
          openImageCropper(context,
              file: selectedFile!,
              isRoundedCropper: isRoundedCropper, callBack: (files) {
            Logger().v("Path Galley :: ${selectedFile.path}");
            callBack((files != null) ? files : null);
          });
        }
      } else {
        Logger().v("Path Galley :: ${selectedFile?.path ?? ''}");
        callBack((selectedFile != null) ? selectedFile : null);
      }
    } catch (error) {
      Logger().v("Error :: ${error.toString()}");
      callBack(null);
    }
  }

  void openPhotoPickerDialog(
    BuildContext context, {
    required ImageSelectionCallBack callBack,
    required bool isCropperEnable,
    required bool isRoundedCropper,
  }) {
    showAdaptiveActionSheet(
      bottomSheetColor: context.theme.appColors.surface,
      context: context,
      title: Text(
        LocaleKeys.strChooseOption.tr(),
        style: TextStyleManager.medium(
          color: context.theme.appColors.onSurface,
          fontSize: FontSize.s20,
        ),
      ),
      androidBorderRadius: 30,
      actions: <BottomSheetAction>[
        BottomSheetAction(
            leading: const Icon(Icons.camera_alt_outlined),
            trailing: const Icon(Icons.arrow_forward_ios_sharp),
            title: Text(LocaleKeys.btnCamera.tr(),
                style: TextStyleManager.medium(
                  color: context.theme.appColors.onSurface,
                  fontSize: FontSize.s20,
                )),
            onPressed: (_) {
              Navigator.of(context, rootNavigator: true).pop();
              openMediaPicker(context,
                  source: ImageSource.camera,
                  callBack: callBack,
                  isCropperEnable: isCropperEnable,
                  isRoundedCropper: isRoundedCropper);
            }),
        BottomSheetAction(
            title: Text(LocaleKeys.btnGallery.tr(),
                style: TextStyleManager.medium(
                  color: context.theme.appColors.onSurface,
                  fontSize: FontSize.s20,
                )),
            trailing: const Icon(Icons.arrow_forward_ios_sharp),
            leading: const Icon(Icons.photo),
            onPressed: (_) {
              Navigator.of(context, rootNavigator: true).pop();
              openMediaPicker(context,
                  source: ImageSource.gallery,
                  callBack: callBack,
                  isCropperEnable: isCropperEnable,
                  isRoundedCropper: isRoundedCropper);
            }),
      ],
      cancelAction: CancelAction(
          title: Text(LocaleKeys.btnCancel.tr(),
              style: TextStyleManager.medium(
                color: context.theme.appColors.error,
                fontSize: FontSize.s20,
              ))),
    );
  }

  Future<void> openImageCropper(
    BuildContext context, {
    required File file,
    required bool isRoundedCropper,
    required ImageSelectionCallBack callBack,
  }) async {
    try {
      List<CropAspectRatioPreset> aspectRatioPresets = isRoundedCropper
          ? const [
              CropAspectRatioPreset.square,
            ]
          : const [
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio7x5,
              CropAspectRatioPreset.ratio16x9,
            ];

      const title = "";
      CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: file.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: title,
            toolbarColor: context.theme.appColors.primary,
            toolbarWidgetColor: context.theme.appColors.onPrimary,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            activeControlsWidgetColor: context.theme.appColors.primary,
            aspectRatioPresets: aspectRatioPresets,
            cropStyle:
                isRoundedCropper ? CropStyle.circle : CropStyle.rectangle,
          ),
          IOSUiSettings(
            title: title,
            aspectRatioPresets: aspectRatioPresets,
            cropStyle:
                isRoundedCropper ? CropStyle.circle : CropStyle.rectangle,
          ),
        ],
      );

      callBack((croppedFile != null) ? File(croppedFile.path) : null);
    } catch (error) {
      Logger().e("File Cropper :: ${error.toString()}");
      callBack(null);
    }
  }
}
