import 'package:flutter/foundation.dart';
import '../data/models/patient.dart';
import '../data/models/branch.dart';
import '../data/models/treatment.dart';
import '../data/repositories/api_service.dart';
import 'auth_provider.dart';

class PatientProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  AuthProvider? _auth;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Patient> patients = [];
  List<Branch> branches = [];
  List<Treatment> treatments = [];

  void update(AuthProvider auth) {
    _auth = auth;
  }

  Future<void> fetchAll() async {
    _isLoading = true;
    notifyListeners();

    try {
      // ✅ Patients
      final patientData = await _api.patientList();
      patients = (patientData is List)
          ? patientData.map((e) => Patient.fromJson(e)).toList()
          : [];

      // ✅ Branches
      final branchData = await _api.branchList();
      branches = (branchData is List)
          ? branchData.map((e) => Branch.fromJson(e)).toList()
          : [];

      // ✅ Treatments
      final treatmentData = await _api.treatmentList();
      treatments = (treatmentData is List)
          ? treatmentData.map((e) => Treatment.fromJson(e)).toList()
          : [];

      debugPrint("✅ Patients: ${patients.length}, Branches: ${branches.length}, Treatments: ${treatments.length}");
    } catch (e) {
      debugPrint("❌ Error in fetchAll: $e");
      patients = [];
      branches = [];
      treatments = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> registerPatient(Map<String, String> payload) async {
    final res = await _api.registerPatient(payload);
    await fetchAll();
    return res;
  }
}
