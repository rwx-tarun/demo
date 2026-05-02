import 'package:demo/string_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('empty string returns zero', () {
    expect(StringCalculator.add(""), 0);
  });

  test('single number returns value', () {
    expect(StringCalculator.add("1"), 1);
  });

  test('two numbers return sum', () {
    expect(StringCalculator.add("1,5"), 6);
  });

  test('multiple numbers return sum', () {
    expect(StringCalculator.add("1,2,3,4"), 10);
  });

  test('custom delimiter', () {
    expect(StringCalculator.add("//;\n1;2"), 3);
  });

  test('throws exception for negative numbers', () {
    expect(
      () => StringCalculator.add("1,-1,2,-3"),
      throwsA(
        predicate(
          (e) =>
              e is ArgumentError && e.message == "negative numbers not allowed",
        ),
      ),
    );
  });
}
