// services/biometric_service.dart

import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication auth = LocalAuthentication();

  Future<bool> authenticateUser() async {
    final bool canCheckBiometrics = await auth.canCheckBiometrics;
    final bool isDeviceSupported = await auth.isDeviceSupported();

    if (!canCheckBiometrics || !isDeviceSupported) {
      return false;
    }

    try {
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Usa tu huella para acceder a la app',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
      return didAuthenticate;
    } catch (e) {
      print('Error en autenticación biométrica: $e');
      return false;
    }
    print('Biometría soportada: $canCheckBiometrics');
    print('Dispositivo soportado: $isDeviceSupported');
    print('Tipos disponibles: ${await auth.getAvailableBiometrics()}');
  }
}
