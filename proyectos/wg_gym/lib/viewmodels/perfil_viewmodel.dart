import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class PerfilViewModel extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  Uint8List? fotoBytes;
  String? error;

  Future<void> elegirFoto(ImageSource origen) async {
    try {
      final x = await _picker.pickImage(
        source: origen,
        maxWidth: 600,
        imageQuality: 80,
      );
      if (x == null) return;
      fotoBytes = await x.readAsBytes();
      error = null;
    } catch (e) {
      debugPrint('Error foto: $e');
      error = 'foto';
    }
    notifyListeners();
  }

  void quitarFoto() {
    fotoBytes = null;
    notifyListeners();
  }
}