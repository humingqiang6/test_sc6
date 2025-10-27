# Network Data Saver

This is a Dart command-line application that fetches network data from a URL and saves it to a randomly named `.dart` file.

## Features

- Asynchronously fetches data from any URL using the `http` package
- Generates random filenames for the saved files
- Creates an output directory to store the files
- Handles errors gracefully

## Dependencies

- `http`: For making HTTP requests

## How to Use

1. First, make sure you have the Dart SDK installed on your system.
2. Run `dart pub get` to install dependencies.
3. Execute the program with `dart run` or `dart bin/main.dart`.

## Code Structure

- `bin/main.dart`: Contains the main implementation
- `pubspec.yaml`: Defines the project and its dependencies

## Example Usage

The program includes example usage with public APIs:

```dart
// Example URL to fetch data from
String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';

try {
  String savedFilePath = await fetchAndSaveData(apiUrl);
  print('File saved at: $savedFilePath');
} catch (e) {
  print('Failed to fetch and save data: $e');
}
```

The function `fetchAndSaveData` is the core of the application, which:
1. Makes an HTTP GET request to the provided URL
2. Generates a random filename (e.g., `aBcDeFgHiJ.dart`)
3. Creates an `output` directory if it doesn't exist
4. Saves the response body to the randomly named file
5. Returns the path to the saved file