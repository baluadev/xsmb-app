import 'package:xsmb_app/core/network/network.dart';
import 'package:xsmb_app/responsive/xsmb_repo.dart';

void setupDependencyInjection() {
  di.register<Network>(() => Network());
  di.register<XsmbRepo>(() => XsmbRepo());
}

void resetDependency() {
  // di.remove<ProfileBloc>();
}

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  final Map<Type, dynamic> _services = {};
  final Map<Type, Function> _lazyCreators = {};

  void register<T>(T Function() creator) {
    _lazyCreators[T] = () {
      _services[T] = creator();
      return _services[T];
    };
  }

  T call<T>() {
    if (_services.containsKey(T)) {
      return _services[T];
    }
    if (_lazyCreators.containsKey(T)) {
      return _lazyCreators[T]!();
    }
    throw Exception('Service of type $T is not registered');
  }

  void remove<T>() {
    _services.remove(T);
  }

  void resetAll() {
    _services.clear();
  }
}

final di = ServiceLocator();
