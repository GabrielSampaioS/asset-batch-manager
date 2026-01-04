import '../../domain/enums/status_type.dart';

extension StatusTypeUI on StatusType {
  String get label {
    return name.replaceAll('_', ' ');
  }
}
