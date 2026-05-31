class StudentData {
  const StudentData(this.raw);

  final Map<String, dynamic> raw;

  String get title {
    return raw['name']?.toString() ??
        raw['fullName']?.toString() ??
        raw['studentName']?.toString() ??
        raw['gmail']?.toString() ??
        'Student';
  }

  String get initials {
    final parts = title
        .split(RegExp(r'\s+'))
        .where((part) => part.trim().isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return 'S';
    }
    return parts.take(2).map((part) => part[0].toUpperCase()).join();
  }

  String get subtitle {
    final roll = _cleanValue(raw['roll']);
    final classId = _cleanValue(raw['class_id']);
    if (roll.isNotEmpty && classId.isNotEmpty) {
      return 'Roll $roll - Class $classId';
    }
    if (roll.isNotEmpty) {
      return 'Roll $roll';
    }
    if (classId.isNotEmpty) {
      return 'Class $classId';
    }
    return _cleanValue(raw['gmail']).isNotEmpty
        ? _cleanValue(raw['gmail'])
        : 'Student';
  }

  List<MapEntry<String, String>> get details {
    const hiddenKeys = {
      'name',
      'fullname',
      'studentname',
      'marks',
      'created_at',
      'updated_at',
      'ct1',
      'ct2',
      'ht',
      'as1',
      'as2',
      'att',
      'extra',
    };
    final entries = <MapEntry<String, String>>[];

    for (final entry in raw.entries) {
      final key = entry.key.toLowerCase();
      final value = _cleanValue(entry.value);
      if (hiddenKeys.contains(key) || value.isEmpty) {
        continue;
      }
      entries.add(MapEntry(_labelFor(entry.key), value));
    }

    return entries;
  }

  Map<String, Map<String, String>> get marksBySubject {
    final subjects = <String, Map<String, String>>{};
    final marks = raw['marks'];
    if (marks is Map) {
      for (final subjectEntry in marks.entries) {
        final subject = _cleanValue(subjectEntry.key);
        final subjectMarks = subjectEntry.value;
        if (subjectMarks is! Map) {
          continue;
        }

        final cleanedMarks = <String, String>{};
        for (final field in _markFields) {
          final value = _cleanValue(subjectMarks[field]);
          if (value.isNotEmpty) {
            cleanedMarks[_labelFor(field)] = value;
          }
        }
        if (cleanedMarks.isNotEmpty) {
          subjects[subject.isEmpty ? 'General' : subject] = cleanedMarks;
        }
      }
    }

    final legacyMarks = <String, String>{};
    for (final field in _markFields) {
      final value = _cleanValue(raw[field]);
      if (value.isNotEmpty) {
        legacyMarks[_labelFor(field)] = value;
      }
    }
    if (legacyMarks.isNotEmpty && subjects.isEmpty) {
      subjects['General'] = legacyMarks;
    }

    return subjects;
  }

  static const _markFields = ['ct1', 'ct2', 'ht', 'as1', 'as2', 'att', 'extra'];

  String _cleanValue(Object? value) {
    if (value == null) {
      return '';
    }
    final text = value.toString().trim();
    return text.toLowerCase() == 'null' ? '' : text;
  }

  String _labelFor(String key) {
    const labels = {
      'custom_id': 'ID',
      'class_id': 'Class',
      'roll': 'Roll',
      'dob': 'DOB',
      'parent': 'Parent',
      'contact': 'Phone',
      'gmail': 'Email',
      'address': 'Address',
      'gender': 'Gender',
      'ct1': 'CT 1',
      'ct2': 'CT 2',
      'ht': 'Half Term',
      'as1': 'Assignment 1',
      'as2': 'Assignment 2',
      'att': 'Attendance',
      'extra': 'Extra',
    };
    return labels[key] ?? key;
  }
}
