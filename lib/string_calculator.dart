const List<String> delimiters = ["\n", ";", "//"];

class StringCalculator {
  static int add(String numbers) {
    // for empty string
    if (numbers.isEmpty) return 0;

    numbers = _cleanedData(numbers);
    final parsedNumbers = _parseNumbers(numbers);

    final hasNegatives = _checkNegatives(parsedNumbers);
    if (hasNegatives) {
      throw ArgumentError("negative numbers not allowed");
    }

    return parsedNumbers.reduce((a, b) => a + b);
  }

  static String _cleanedData(String numbers) {
    // replace all delimiters with ","
    for (var delimiter in delimiters) {
      numbers = numbers.replaceAll(delimiter, ",");
    }
    return numbers;
  }

  static List<int> _parseNumbers(String numbers) {
    final result = <int>[];

    for (final part in numbers.split(",")) {
      final trimmed = part.trim();
      if (trimmed.isEmpty) continue;

      final value = int.tryParse(trimmed);
      if (value == null) {
        throw ArgumentError("Invalid number: $trimmed");
      }
      result.add(value);
    }

    return result;
  }

  static bool _checkNegatives(List<int> numbers) {
    for (final num in numbers) {
      if (num < 0) return true;
    }
    return false;
  }
}
