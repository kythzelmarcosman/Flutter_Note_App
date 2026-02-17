import 'package:flutter/foundation.dart';

/// Model class representing a note.
///
/// Contains the note's metadata and content.
@immutable
class Note {
  /// Unique identifier for the note
  final String id;

  /// Title of the note
  final String title;

  /// Content of the note
  final String content;

  /// Timestamp when the note was created
  final DateTime createdAt;

  /// Timestamp when the note was last updated
  final DateTime updatedAt;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Converts the Note instance to a JSON-serializable map.
  ///
  /// This is used for persisting the note to SharedPreferences.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Creates a Note instance from a JSON map.
  ///
  /// This is used when retrieving notes from SharedPreferences.
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  /// Creates a copy of this note with optionally updated fields.
  Note copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Check if the note is empty (no title and no content).
  bool get isEmpty => title.isEmpty && content.isEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Note &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          content == other.content &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      content.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;

  @override
  String toString() =>
      'Note(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt)';
}
