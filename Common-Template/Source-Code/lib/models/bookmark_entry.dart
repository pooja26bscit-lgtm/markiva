class BookmarkEntry {
  const BookmarkEntry({
    required this.id,
    required this.bookId,
    required this.bookTitle,
    required this.category,
    required this.pageNumber,
    required this.chapterTitle,
    required this.topic,
    required this.topics,
    required this.excerpt,
    required this.note,
    required this.createdAt,
    this.isAutoSuggested = false,
  });

  final String id;
  final String bookId;
  final String bookTitle;
  final String category;
  final int pageNumber;
  final String chapterTitle;
  final String topic;
  final List<String> topics;
  final String excerpt;
  final String note;
  final DateTime createdAt;
  final bool isAutoSuggested;

  BookmarkEntry copyWith({
    String? id,
    String? bookId,
    String? bookTitle,
    String? category,
    int? pageNumber,
    String? chapterTitle,
    String? topic,
    List<String>? topics,
    String? excerpt,
    String? note,
    DateTime? createdAt,
    bool? isAutoSuggested,
  }) {
    return BookmarkEntry(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      bookTitle: bookTitle ?? this.bookTitle,
      category: category ?? this.category,
      pageNumber: pageNumber ?? this.pageNumber,
      chapterTitle: chapterTitle ?? this.chapterTitle,
      topic: topic ?? this.topic,
      topics: topics ?? this.topics,
      excerpt: excerpt ?? this.excerpt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      isAutoSuggested: isAutoSuggested ?? this.isAutoSuggested,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookId': bookId,
      'bookTitle': bookTitle,
      'category': category,
      'pageNumber': pageNumber,
      'chapterTitle': chapterTitle,
      'topic': topic,
      'topics': topics,
      'excerpt': excerpt,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
      'isAutoSuggested': isAutoSuggested,
    };
  }

  factory BookmarkEntry.fromJson(Map<String, dynamic> json) {
    final rawTopics = json['topics'];
    final parsedTopics = rawTopics is List
        ? rawTopics.map((item) => item.toString()).toList()
        : <String>[];
    final primaryTopic = json['topic']?.toString() ??
        (parsedTopics.isNotEmpty ? parsedTopics.first : 'General');

    return BookmarkEntry(
      id: json['id']?.toString() ?? '',
      bookId: json['bookId']?.toString() ?? '',
      bookTitle: json['bookTitle']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Heritage',
      pageNumber: (json['pageNumber'] as num?)?.toInt() ?? 1,
      chapterTitle: json['chapterTitle']?.toString() ?? '',
      topic: primaryTopic,
      topics: parsedTopics.isEmpty ? [primaryTopic] : parsedTopics,
      excerpt: json['excerpt']?.toString() ?? '',
      note: json['note']?.toString() ?? '',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      isAutoSuggested: json['isAutoSuggested'] as bool? ?? false,
    );
  }
}
