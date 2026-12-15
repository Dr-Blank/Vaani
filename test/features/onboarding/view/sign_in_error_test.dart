import 'package:flutter_test/flutter_test.dart';
import 'package:vaani/features/onboarding/view/sign_in_error.dart';

void main() {
  test('an unexpected error does not show its raw text', () {
    final text = signInErrorText(
      Exception('alice at https://abs.example.org failed'),
    );

    expect(text, isNot(contains('abs.example.org')));
    expect(text, isNot(contains('alice')));
    expect(text, startsWith('Sign-in failed'));
  });
}
