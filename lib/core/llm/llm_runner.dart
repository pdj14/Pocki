import 'dart:async';

import 'package:flutter/foundation.dart';

/// High-level interface for the Large Language Model runtime powering Pocki.
/// Concrete implementations can wrap cloud APIs, local models, or platform channels.
abstract class LlmRunner {
  const LlmRunner();

  Future<LlmResponse> complete(LlmRequest request);

  Stream<LlmStreamChunk> stream(LlmRequest request) => const Stream.empty();
}

/// Represents a single conversational or task-oriented request.
@immutable
class LlmRequest {
  const LlmRequest({
    required this.prompt,
    this.systemPrompt,
    this.locale = 'en',
    this.metadata = const <String, Object?>{},
  });

  final String prompt;
  final String? systemPrompt;
  final String locale;
  final Map<String, Object?> metadata;
}

/// Represents the safe, post-processed response from the runner.
@immutable
class LlmResponse {
  const LlmResponse({
    required this.content,
    this.wasSafetyBlocked = false,
    this.metadata = const <String, Object?>{},
  });

  final String content;
  final bool wasSafetyBlocked;
  final Map<String, Object?> metadata;
}

/// Streamed chunk wrapper for live typing animations or staged safety events.
@immutable
class LlmStreamChunk {
  const LlmStreamChunk({required this.delta, this.isSafetyNotice = false});

  final String delta;
  final bool isSafetyNotice;
}
