import 'package:meta/meta.dart';

/// Known agent identifiers usable for interactions.
///
/// This set reflects the values enumerated by the interactions spec at the
/// time of writing. Values not listed here are still usable via
/// [AgentOption.custom], keeping the client forward-compatible.
enum KnownAgent {
  /// `antigravity-preview-05-2026`
  antigravityPreview052026('antigravity-preview-05-2026'),

  /// `deep-research-max-preview-04-2026`
  deepResearchMaxPreview042026('deep-research-max-preview-04-2026'),

  /// `deep-research-preview-04-2026`
  deepResearchPreview042026('deep-research-preview-04-2026'),

  /// `deep-research-pro-preview-12-2025`
  deepResearchProPreview122025('deep-research-pro-preview-12-2025');

  const KnownAgent(this.value);

  /// The wire value of the agent identifier.
  final String value;

  /// Returns the [KnownAgent] matching [value], or `null` if unrecognized.
  static KnownAgent? tryParse(String value) {
    for (final agent in KnownAgent.values) {
      if (agent.value == value) return agent;
    }
    return null;
  }
}

/// The agent that will complete an interaction.
///
/// Models an "open enum": [KnownAgentOption] wraps a recognized [KnownAgent],
/// while [CustomAgentOption] carries any other identifier so that newer agents
/// not yet known to this SDK version still round-trip correctly.
@immutable
sealed class AgentOption {
  const AgentOption();

  /// The wire value of this agent identifier.
  String get value;

  /// Parses [value] into a [KnownAgentOption] when recognized, otherwise a
  /// [CustomAgentOption].
  factory AgentOption.fromJson(String value) {
    final known = KnownAgent.tryParse(value);
    return known != null ? KnownAgentOption(known) : CustomAgentOption(value);
  }

  /// Creates an [AgentOption] for a recognized [agent].
  const factory AgentOption.known(KnownAgent agent) = KnownAgentOption;

  /// Creates an [AgentOption] for an identifier not covered by [KnownAgent].
  const factory AgentOption.custom(String value) = CustomAgentOption;

  /// The JSON wire value.
  String toJson() => value;
}

/// An [AgentOption] backed by a recognized [KnownAgent].
final class KnownAgentOption extends AgentOption {
  /// The recognized agent.
  final KnownAgent agent;

  /// Creates a [KnownAgentOption].
  const KnownAgentOption(this.agent);

  @override
  String get value => agent.value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is AgentOption && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'KnownAgentOption(${agent.value})';
}

/// An [AgentOption] holding an identifier not recognized by this SDK version.
final class CustomAgentOption extends AgentOption {
  @override
  final String value;

  /// Creates a [CustomAgentOption].
  const CustomAgentOption(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is AgentOption && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'CustomAgentOption($value)';
}
