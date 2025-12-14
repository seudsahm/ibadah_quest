class OnboardingService {
  bool _isCompleted = false;
  String _calculationMethod = 'MWL'; // Default

  bool get isCompleted => _isCompleted;
  String get preferredMethod => _calculationMethod;

  void completeOnboarding() {
    _isCompleted = true;
    // Persist to SharedPrefs here
  }

  void setCalculationMethod(String method) {
    _calculationMethod = method;
    // Persist to SharedPrefs here
  }
}
