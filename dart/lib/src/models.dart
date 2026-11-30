/// Response models for the Filmography API.

/// API Response wrapper.
class FilmographyResponse {
  final String status;
  final dynamic error;
  final FilmographyData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  FilmographyResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory FilmographyResponse.fromJson(Map<String, dynamic> json) => FilmographyResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? FilmographyData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Filmography API.

class FilmographyData {
  String? name;
  String? id;
  String? role;
  num? count;
  num? filmsTotal;
  FilmographyDataRoles? roles;
  List<FilmographyDataFilmsItem>? films;
  List<dynamic>? otherMatches;
  String? dataAsOf;

  FilmographyData({
    this.name,
    this.id,
    this.role,
    this.count,
    this.filmsTotal,
    this.roles,
    this.films,
    this.otherMatches,
    this.dataAsOf,
  });

  factory FilmographyData.fromJson(Map<String, dynamic> json) => FilmographyData(
      name: json['name'],
      id: json['id'],
      role: json['role'],
      count: json['count'],
      filmsTotal: json['filmsTotal'],
      roles: json['roles'] != null ? FilmographyDataRoles.fromJson(json['roles']) : null,
      films: (json['films'] as List?)?.map((e) => FilmographyDataFilmsItem.fromJson(e)).toList(),
      otherMatches: (json['otherMatches'] as List?)?.cast<dynamic>(),
      dataAsOf: json['dataAsOf'],
    );
}

class FilmographyDataRoles {
  num? director;
  num? writer;
  num? producer;
  num? actor;
  num? cinematographer;
  num? editor;

  FilmographyDataRoles({
    this.director,
    this.writer,
    this.producer,
    this.actor,
    this.cinematographer,
    this.editor,
  });

  factory FilmographyDataRoles.fromJson(Map<String, dynamic> json) => FilmographyDataRoles(
      director: json['director'],
      writer: json['writer'],
      producer: json['producer'],
      actor: json['actor'],
      cinematographer: json['cinematographer'],
      editor: json['editor'],
    );
}

class FilmographyDataFilmsItem {
  String? title;
  num? year;
  List<String>? roles;
  String? id;

  FilmographyDataFilmsItem({
    this.title,
    this.year,
    this.roles,
    this.id,
  });

  factory FilmographyDataFilmsItem.fromJson(Map<String, dynamic> json) => FilmographyDataFilmsItem(
      title: json['title'],
      year: json['year'],
      roles: (json['roles'] as List?)?.cast<String>(),
      id: json['id'],
    );
}

class FilmographyRequest {
  String? name;
  String? id;
  String? role;
  int? limit;

  FilmographyRequest({
    this.name,
    this.id,
    this.role,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (id != null) 'id': id,
      if (role != null) 'role': role,
      if (limit != null) 'limit': limit,
    };
}
