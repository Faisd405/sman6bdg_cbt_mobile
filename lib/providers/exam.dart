class Exam {
  final int id;
  final String subjectId;
  final String name;
  final String startAt;
  final String endAt;
  final String duration;
  final String createdAt;
  final String updatedAt;
  final Subject subject;
  final List<Question> questions;

  Exam({
    required this.id,
    required this.subjectId,
    required this.name,
    required this.startAt,
    required this.endAt,
    required this.duration,
    required this.createdAt,
    required this.updatedAt,
    required this.subject,
    required this.questions,
  });

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'],
      subjectId: json['subject_id'],
      name: json['name'],
      startAt: json['start_at'],
      endAt: json['end_at'],
      duration: json['duration'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      subject: Subject.fromJson(json['subject']),
      questions: List<Question>.from(
          json['questions'].map((x) => Question.fromJson(x))),
    );
  }
}

class Subject {
  final int id;
  final String teacherId;
  final String name;
  final String createdAt;
  final String updatedAt;

  Subject({
    required this.id,
    required this.teacherId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      teacherId: json['teacher_id'],
      name: json['name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class Question {
  final int id;
  final String subjectId;
  final dynamic images;
  final String question;
  final dynamic options;
  final Pivot pivot;

  Question({
    required this.id,
    required this.subjectId,
    required this.images,
    required this.question,
    required this.options,
    required this.pivot,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      subjectId: json['subject_id'],
      images: json['images'],
      question: json['question'],
      options: json['options'],
      pivot: Pivot.fromJson(json['pivot']),
    );
  }
}

class Pivot {
  final String examId;
  final String questionId;

  Pivot({required this.examId, required this.questionId});

  factory Pivot.fromJson(Map<String, dynamic> json) {
    return Pivot(
      examId: json['exam_id'],
      questionId: json['question_id'],
    );
  }
}
