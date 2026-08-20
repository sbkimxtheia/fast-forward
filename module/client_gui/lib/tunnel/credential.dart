class TunnelCredential {
  final String key;
  final String password;
  final int controlPort;

  TunnelCredential({
    required this.key,
    required this.password,
    required this.controlPort,
  });

  factory TunnelCredential.fromJson(Map<String, dynamic> json) {
    return TunnelCredential(
      key: json['key'] as String,
      password: json['password'] as String,
      controlPort: json['controlPort'] as int,
    );
  }
}
