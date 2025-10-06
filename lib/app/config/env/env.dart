class AppEnvironment {
  final String name;
  final bool useMocks;
  final bool enableFirebase;
  final String? apiBaseUrl;

  const AppEnvironment._({
    required this.name,
    required this.useMocks,
    required this.enableFirebase,
    this.apiBaseUrl,
  });

  const AppEnvironment.dev()
      : this._(
          name: 'dev',
          useMocks: true,
          enableFirebase: false,
          apiBaseUrl: null,
        );

  const AppEnvironment.stage()
      : this._(
          name: 'stage',
          useMocks: false,
          enableFirebase: true,
          apiBaseUrl: null,
        );

  const AppEnvironment.prod()
      : this._(
          name: 'prod',
          useMocks: false,
          enableFirebase: true,
          apiBaseUrl: null,
        );
}


