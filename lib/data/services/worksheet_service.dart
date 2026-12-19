import '../../domain/models/app_models.dart';

/// Interface for future PDF/DOCX/printable worksheet export.
abstract interface class WorksheetExportService {
  bool get isExportAvailable;
  Future<String> exportWorksheet(WorksheetDraft draft, {required String format});
}

/// Preview placeholder that clearly reports export integration is pending.
class PendingWorksheetExportService implements WorksheetExportService {
  const PendingWorksheetExportService();

  @override
  bool get isExportAvailable => false;

  @override
  Future<String> exportWorksheet(
    WorksheetDraft draft, {
    required String format,
  }) async {
    return 'Export to $format is ready to wire via WorksheetExportService.exportWorksheet(). '
        'No file was written in UI preview mode.';
  }
}
