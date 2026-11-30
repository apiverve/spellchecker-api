/// Response models for the Spell Checker API.

/// API Response wrapper.
class SpellcheckerResponse {
  final String status;
  final dynamic error;
  final SpellcheckerData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SpellcheckerResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SpellcheckerResponse.fromJson(Map<String, dynamic> json) => SpellcheckerResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SpellcheckerData.fromJson(json['data']) : null,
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

/// Response data for the Spell Checker API.

class SpellcheckerData {
  bool? spellPass;
  num? mispellingsFound;
  num? totalOccurrences;
  List<SpellcheckerDataCorrectionsItem>? corrections;
  String? correctedText;

  SpellcheckerData({
    this.spellPass,
    this.mispellingsFound,
    this.totalOccurrences,
    this.corrections,
    this.correctedText,
  });

  factory SpellcheckerData.fromJson(Map<String, dynamic> json) => SpellcheckerData(
      spellPass: json['spellPass'],
      mispellingsFound: json['mispellingsFound'],
      totalOccurrences: json['totalOccurrences'],
      corrections: (json['corrections'] as List?)?.map((e) => SpellcheckerDataCorrectionsItem.fromJson(e)).toList(),
      correctedText: json['correctedText'],
    );
}

class SpellcheckerDataCorrectionsItem {
  String? word;
  List<String>? suggestions;
  num? occurrences;
  List<SpellcheckerDataCorrectionsItemOffsetsItem>? offsets;

  SpellcheckerDataCorrectionsItem({
    this.word,
    this.suggestions,
    this.occurrences,
    this.offsets,
  });

  factory SpellcheckerDataCorrectionsItem.fromJson(Map<String, dynamic> json) => SpellcheckerDataCorrectionsItem(
      word: json['word'],
      suggestions: (json['suggestions'] as List?)?.cast<String>(),
      occurrences: json['occurrences'],
      offsets: (json['offsets'] as List?)?.map((e) => SpellcheckerDataCorrectionsItemOffsetsItem.fromJson(e)).toList(),
    );
}

class SpellcheckerDataCorrectionsItemOffsetsItem {
  num? start;
  num? end;

  SpellcheckerDataCorrectionsItemOffsetsItem({
    this.start,
    this.end,
  });

  factory SpellcheckerDataCorrectionsItemOffsetsItem.fromJson(Map<String, dynamic> json) => SpellcheckerDataCorrectionsItemOffsetsItem(
      start: json['start'],
      end: json['end'],
    );
}

class SpellcheckerRequest {
  String text;
  bool? autocorrect;
  bool? offsets;

  SpellcheckerRequest({
    required this.text,
    this.autocorrect,
    this.offsets,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      if (autocorrect != null) 'autocorrect': autocorrect,
      if (offsets != null) 'offsets': offsets,
    };
}
