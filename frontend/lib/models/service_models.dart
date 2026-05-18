class ServiceRequest {
  final String userId;
  final String query;
  final String language;

  ServiceRequest({
    required this.userId,
    required this.query,
    required this.language,
  });

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'query': query,
    'language': language,
  };
}

class AdminStats {
  final int activeUsers;
  final int activeProviders;
  final int activeBookings;
  final int visitors;

  AdminStats({
    required this.activeUsers,
    required this.activeProviders,
    required this.activeBookings,
    required this.visitors,
  });

  factory AdminStats.fromJson(Map<String, dynamic> json) {
    return AdminStats(
      activeUsers: json['active_users'] ?? 0,
      activeProviders: json['active_providers'] ?? 0,
      activeBookings: json['active_bookings'] ?? 0,
      visitors: json['visitors'] ?? 0,
    );
  }
}

class Provider {
  final String id;
  final String name;
  final String serviceType;
  final double rating;
  final double hourlyRate;
  final String location;
  final double? distanceKm;
  final String? email;
  final String? contactNumber;
  final String? workExperience;
  final String? availabilityHours;

  Provider({
    required this.id,
    required this.name,
    required this.serviceType,
    required this.rating,
    required this.hourlyRate,
    required this.location,
    this.distanceKm,
    this.email,
    this.contactNumber,
    this.workExperience,
    this.availabilityHours,
  });

  factory Provider.fromJson(Map<String, dynamic> json) {
    return Provider(
      id: json['id'],
      name: json['name'],
      serviceType: json['service_type'],
      rating: json['rating'].toDouble(),
      hourlyRate: json['hourly_rate'].toDouble(),
      location: json['location'],
      distanceKm: json['distance_km']?.toDouble(),
      email: json['email'],
      contactNumber: json['contact_number'],
      workExperience: json['work_experience'],
      availabilityHours: json['availability_hours'],
    );
  }
}

class ReasoningLog {
  final String agent;
  final String action;
  final String thought;
  final dynamic output;

  ReasoningLog({
    required this.agent,
    required this.action,
    required this.thought,
    this.output,
  });

  factory ReasoningLog.fromJson(Map<String, dynamic> json) {
    return ReasoningLog(
      agent: json['agent'],
      action: json['action'],
      thought: json['thought'],
      output: json['output'],
    );
  }
}

class OrchestrationResponse {
  final List<Provider> providers;
  final Provider? selectedProvider;
  final List<ReasoningLog> logs;
  final String finalResponse;

  OrchestrationResponse({
    required this.providers,
    this.selectedProvider,
    required this.logs,
    required this.finalResponse,
  });

  factory OrchestrationResponse.fromJson(Map<String, dynamic> json) {
    return OrchestrationResponse(
      providers: (json['providers'] as List)
          .map((p) => Provider.fromJson(p))
          .toList(),
      selectedProvider: json['selected_provider'] != null
          ? Provider.fromJson(json['selected_provider'])
          : null,
      logs: (json['logs'] as List)
          .map((l) => ReasoningLog.fromJson(l))
          .toList(),
      finalResponse: json['final_response'],
    );
  }
}
