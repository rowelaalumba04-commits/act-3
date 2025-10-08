class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  bool _isLoggedIn = false;
  String? _currentUser;

  bool get isLoggedIn => _isLoggedIn;
  String? get currentUser => _currentUser;

  Future<bool> login(String email, String password) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation - in real app, this would call an API
    if (email.isNotEmpty && password.isNotEmpty && email.contains('@')) {
      _isLoggedIn = true;
      _currentUser = email;
      return true;
    }
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation - in real app, this would call an API
    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty && email.contains('@')) {
      _isLoggedIn = true;
      _currentUser = email;
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _currentUser = null;
  }
}
