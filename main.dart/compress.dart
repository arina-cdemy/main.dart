import 'dart:math';

void main() {
  String filePath = "ABBBBC";
  String compressedFile = compressFile(filePath);
  print("File compressed to: $compressedFile");
}

String compressFile(String filePath) {
  // Simulate file compression
  var random = Random();
  var compressedFileName = "compressed_${random.nextInt(1000)}.zip";
  return compressedFileName;
}
