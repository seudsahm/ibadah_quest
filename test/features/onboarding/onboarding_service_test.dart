import 'package:flutter_test/flutter_test.dart';
import 'package:ibadah_quest/features/onboarding/onboarding_service.dart';

void main() {
  group('OnboardingService', () {
    late OnboardingService service;

    setUp(() {
      service = OnboardingService();
    });

    test('Initial state is not completed', () {
      expect(service.isCompleted, false);
    });

    test('completeOnboarding sets flag to true', () {
      service.completeOnboarding();
      expect(service.isCompleted, true);
    });

    test('Setting calc method updates preference', () {
      service.setCalculationMethod('ISNA');
      expect(service.preferredMethod, 'ISNA');
    });
  });
}
