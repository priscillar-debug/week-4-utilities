import 'dart:io';

/// Utility class that demonstrates string manipulation, collections,
/// file handling, and date/time in Dart.
class UtilityApp {
  // String manipulation methods
  String concatenateStrings(String a, String b) => "$a$b";

  String reverseString(String input) => input.split('').reversed.join();

  String changeCase(String input) =>
      input.split('').map((c) => c == c.toLowerCase() ? c.toUpperCase() : c.toLowerCase()).join();

  // Collections
  void collectionsDemo() {
    List<String> fruits = ["Apple", "Banana", "Orange"];
    Set<int> uniqueNumbers = {1, 2, 2, 3, 4};
    Map<String, int> scores = {"Alice": 90, "Bob": 85, "Charlie": 88};

    print("\n--- Collections Demo ---");
    print("List of Fruits: $fruits");
    print("Unique Numbers (Set): $uniqueNumbers");
    print("Scores (Map): $scores");
  }

  // File handling: read and write
  Future<void> fileHandlingDemo(String inputFile, String outputFile) async {
    try {
      final input = File(inputFile);
      final output = File(outputFile);

      if (await input.exists()) {
        String contents = await input.readAsString();
        await output.writeAsString("Processed Content:\n$contents");
        print("\nFile written successfully to $outputFile");
      } else {
        print("\nInput file not found: $inputFile");
      }
    } catch (e) {
      print("Error during file handling: $e");
    }
  }

  // Date and time demo
  void dateTimeDemo() {
    DateTime now = DateTime.now();
    DateTime pastDate = DateTime(2025, 1, 1);

    Duration difference = now.difference(pastDate);

    print("\n--- Date & Time Demo ---");
    print("Current DateTime: $now");
    print("Formatted: ${now.year}-${now.month}-${now.day} ${now.hour}:${now.minute}");
    print("Days since 2025-01-01: ${difference.inDays}");
  }

  // Small application logic: manipulate user input, store results, log with date
  Future<void> runApp() async {
    print("\n✨ Welcome to the Dart Utility Application! ✨");

    stdout.write("Enter a string: ");
    String? userInput = stdin.readLineSync();

    if (userInput == null || userInput.isEmpty) {
      print("No input provided. Exiting...");
      return;
    }

    // String manipulations
    String concatenated = concatenateStrings(userInput, "_Dart");
    String reversed = reverseString(userInput);
    String changedCase = changeCase(userInput);

    // Save results to a file with date/time log
    String logFile = "log.txt";
    File file = File(logFile);
    DateTime now = DateTime.now();

    String logEntry = """
--- Entry at ${now.toLocal()} ---
Original: $userInput
Concatenated: $concatenated
Reversed: $reversed
Changed Case: $changedCase
-------------------------------
""";

    await file.writeAsString(logEntry, mode: FileMode.append);
    print("\nResults logged to $logFile ✅");

    // Show collections demo
    collectionsDemo();

    // Show date/time demo
    dateTimeDemo();
  }
}

Future<void> main() async {
  UtilityApp app = UtilityApp();

  // Run the application
  await app.runApp();

  // Demonstrate file handling separately (input.txt → output.txt)
  await app.fileHandlingDemo("input.txt", "output.txt");
}
