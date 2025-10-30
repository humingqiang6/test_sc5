import 'dart:io';
import 'dart:math';

void main() async {
  // Create a Map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Science': 92.0,
    'English': 78.5,
    'History': 88.0,
    'Art': 95.5,
  };

  // Generate a random filename
  String randomFileName = generateRandomFileName();
  
  // Convert the map to a string representation
  String content = 'Grades Map:\n';
  content += '{\n';
  grades.forEach((subject, grade) {
    content += '  "$subject": $grade,\n';
  });
  content += '}\n';

  // Write the content to the file
  try {
    File file = File(randomFileName);
    await file.writeAsString(content);
    print('Grades saved to file: $randomFileName');
    print('File content:\n$content');
  } catch (e) {
    print('Error writing to file: $e');
  }
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // Generate a random string of 10 characters
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_grades.txt';
}