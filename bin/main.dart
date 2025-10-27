import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// Generates a random string of specified length
String generateRandomName([int length = 10]) {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  return String.fromCharCodes(
    Iterable.generate(
      length,
      (_) => chars.codeUnitAt(random.nextInt(chars.length)),
    ),
  );
}

/// Asynchronously fetches data from a URL and saves it to a randomly named .dart file
Future<String> fetchAndSaveData(String url) async {
  try {
    print('Fetching data from: $url');
    
    // Make the HTTP request
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // Generate a random filename
      String randomFileName = '${generateRandomName()}.dart';
      String filePath = 'output/$randomFileName';
      
      // Create output directory if it doesn't exist
      Directory outputDir = Directory('output');
      if (!await outputDir.exists()) {
        await outputDir.create();
      }
      
      // Write the response data to the file
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $filePath');
      return filePath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// Main function demonstrating the usage
Future<void> main() async {
  // Example URL to fetch data from (using a public API)
  String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String savedFilePath = await fetchAndSaveData(apiUrl);
    print('File saved at: $savedFilePath');
    
    // Optionally, you can also fetch and save multiple files
    print('\nFetching more data...');
    String anotherUrl = 'https://jsonplaceholder.typicode.com/users/1';
    String anotherFilePath = await fetchAndSaveData(anotherUrl);
    print('Another file saved at: $anotherFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}