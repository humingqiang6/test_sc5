import 'dart:io';
import 'dart:math';

void main() {
  // Create a Map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Physics': 92.0,
    'Chemistry': 78.5,
    'Biology': 88.0,
    'English': 91.5,
    'History': 87.0,
    'Computer Science': 95.0,
  };

  // Generate a random filename
  String randomFileName = generateRandomFileName();
  
  // Convert the map to a string representation
  String content = 'Grades Map:\n';
  content += '----------\n';
  grades.forEach((subject, grade) {
    content += '$subject: $grade\n';
  });
  
  // Write the content to the file
  File file = File('/workspace/$randomFileName');
  file.writeAsStringSync(content);
  
  print('Grades have been saved to: $randomFileName');
  print('Content:');
  grades.forEach((subject, grade) {
    print('$subject: $grade');
  });
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // Generate a random string of 10 characters
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  // Add .txt extension
  return '${randomString}.txt';
}