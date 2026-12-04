enum SimulatedStatus { granted, denied, permanentlyDenied }
class SimulationService {
  SimulatedStatus status = SimulatedStatus.denied;
  void reset() => status = SimulatedStatus.denied;
  Future<String> takePhoto() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    return 'Foto simulada capturada!';
  }
}
