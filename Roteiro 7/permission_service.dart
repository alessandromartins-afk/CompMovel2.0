import 'package:permission_handler/permission_handler.dart';
class PermissionService {
  Future<PermissionStatus> request(Permission permission) async {
    final status = await permission.status;
    if (status.isGranted || status.isPermanentlyDenied || status.isRestricted) return status;
    return permission.request();
  }
  Future<PermissionStatus> requestCamera() => request(Permission.camera);
  Future<PermissionStatus> requestLocation() => request(Permission.locationWhenInUse);
  Future<bool> settings() => openAppSettings();
  String describe(PermissionStatus status) {
    if (status.isGranted) return 'Permissão concedida';
    if (status.isPermanentlyDenied) return 'Permissão bloqueada. Abra as configurações.';
    if (status.isRestricted) return 'Permissão restrita pelo sistema.';
    return 'Permissão negada.';
  }
}
