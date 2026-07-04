import 'package:meta/meta.dart';

/// Known Gemini model identifiers usable for interactions.
///
/// This set reflects the values enumerated by the interactions spec at the
/// time of writing. Values not listed here are still usable via
/// [ModelOption.custom], keeping the client forward-compatible.
enum KnownModel {
  /// `gemini-2.5-computer-use-preview-10-2025`
  gemini25ComputerUsePreview102025('gemini-2.5-computer-use-preview-10-2025'),

  /// `gemini-2.5-flash`
  gemini25Flash('gemini-2.5-flash'),

  /// `gemini-2.5-flash-image`
  gemini25FlashImage('gemini-2.5-flash-image'),

  /// `gemini-2.5-flash-lite`
  gemini25FlashLite('gemini-2.5-flash-lite'),

  /// `gemini-2.5-flash-lite-preview-09-2025`
  gemini25FlashLitePreview092025('gemini-2.5-flash-lite-preview-09-2025'),

  /// `gemini-2.5-flash-native-audio-preview-12-2025`
  gemini25FlashNativeAudioPreview122025(
    'gemini-2.5-flash-native-audio-preview-12-2025',
  ),

  /// `gemini-2.5-flash-preview-09-2025`
  gemini25FlashPreview092025('gemini-2.5-flash-preview-09-2025'),

  /// `gemini-2.5-flash-preview-tts`
  gemini25FlashPreviewTts('gemini-2.5-flash-preview-tts'),

  /// `gemini-2.5-pro`
  gemini25Pro('gemini-2.5-pro'),

  /// `gemini-2.5-pro-preview-tts`
  gemini25ProPreviewTts('gemini-2.5-pro-preview-tts'),

  /// `gemini-3-flash-preview`
  gemini3FlashPreview('gemini-3-flash-preview'),

  /// `gemini-3-pro-image-preview`
  gemini3ProImagePreview('gemini-3-pro-image-preview'),

  /// `gemini-3-pro-preview`
  gemini3ProPreview('gemini-3-pro-preview'),

  /// `gemini-3.1-flash-image-preview`
  gemini31FlashImagePreview('gemini-3.1-flash-image-preview'),

  /// `gemini-3.1-flash-lite`
  gemini31FlashLite('gemini-3.1-flash-lite'),

  /// `gemini-3.1-flash-lite-preview`
  gemini31FlashLitePreview('gemini-3.1-flash-lite-preview'),

  /// `gemini-3.1-flash-tts-preview`
  gemini31FlashTtsPreview('gemini-3.1-flash-tts-preview'),

  /// `gemini-3.1-pro-preview`
  gemini31ProPreview('gemini-3.1-pro-preview'),

  /// `gemini-3.5-flash`
  gemini35Flash('gemini-3.5-flash'),

  /// `lyria-3-clip-preview`
  lyria3ClipPreview('lyria-3-clip-preview'),

  /// `lyria-3-pro-preview`
  lyria3ProPreview('lyria-3-pro-preview');

  const KnownModel(this.value);

  /// The wire value of the model identifier.
  final String value;

  /// Returns the [KnownModel] matching [value], or `null` if unrecognized.
  static KnownModel? tryParse(String value) {
    for (final model in KnownModel.values) {
      if (model.value == value) return model;
    }
    return null;
  }
}

/// The model that will complete an interaction.
///
/// Models an "open enum": [KnownModelOption] wraps a recognized [KnownModel],
/// while [CustomModelOption] carries any other identifier so that newer models
/// not yet known to this SDK version still round-trip correctly.
@immutable
sealed class ModelOption {
  const ModelOption();

  /// The wire value of this model identifier.
  String get value;

  /// Parses [value] into a [KnownModelOption] when recognized, otherwise a
  /// [CustomModelOption].
  factory ModelOption.fromJson(String value) {
    final known = KnownModel.tryParse(value);
    return known != null ? KnownModelOption(known) : CustomModelOption(value);
  }

  /// Creates a [ModelOption] for a recognized [model].
  const factory ModelOption.known(KnownModel model) = KnownModelOption;

  /// Creates a [ModelOption] for an identifier not covered by [KnownModel].
  const factory ModelOption.custom(String value) = CustomModelOption;

  /// The JSON wire value.
  String toJson() => value;
}

/// A [ModelOption] backed by a recognized [KnownModel].
final class KnownModelOption extends ModelOption {
  /// The recognized model.
  final KnownModel model;

  /// Creates a [KnownModelOption].
  const KnownModelOption(this.model);

  @override
  String get value => model.value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is ModelOption && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'KnownModelOption(${model.value})';
}

/// A [ModelOption] holding an identifier not recognized by this SDK version.
final class CustomModelOption extends ModelOption {
  @override
  final String value;

  /// Creates a [CustomModelOption].
  const CustomModelOption(this.value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is ModelOption && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'CustomModelOption($value)';
}
