class MCQ {
  final String id;
  final String question;
  final List<String> options;
  final int answerIndex;


  MCQ({required this.id, required this.question, required this.options, required this.answerIndex});


  factory MCQ.fromMap(String id, Map<String, dynamic> map) {
    return MCQ(
      id: id,
      question: map['question'] ?? '',
      options: List<String>.from(map['options'] ?? []),
      answerIndex: map['answerIndex'] ?? 0,
    );
  }


  Map<String, dynamic> toMap() => {
    'question': question,
    'options': options,
    'answerIndex': answerIndex,
  };
}