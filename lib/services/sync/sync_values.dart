/// Converts column values between the local database and the server.
///
/// Locally, dates of events (`*_at`, `start`, `end`, `date`) are epoch
/// milliseconds and the
/// bookkeeping stamps `created`, `updated` and `deleted` are UTC text with
/// milliseconds; booleans are 0/1. The server keeps `timestamptz` and
/// `boolean`.
library;

const _stampColumns = {'created', 'updated', 'deleted'};

const _eventDateColumns = {'start', 'end', 'date'};

bool _isEventDate(String column) =>
    column.endsWith('_at') || _eventDateColumns.contains(column);

/// Columns stored as 0/1 locally and as `boolean` on the server.
const syncBoolColumns = {
  'is_external',
  'unknown_lifecycle',
  'is_app_user',
  'endangered',
  'reportable',
};

/// Turns a local [value] of [column] into the server's JSON form.
Object? toServerValue(String column, Object? value) {
  if (value == null) return null;
  if (syncBoolColumns.contains(column)) return value == 1 || value == true;
  if (_isEventDate(column) || _stampColumns.contains(column)) {
    return _utc(value)?.toIso8601String();
  }
  return value;
}

/// Turns a server [value] of [column] into the local database form.
Object? toLocalValue(String column, Object? value) {
  if (value == null) return null;
  if (syncBoolColumns.contains(column)) return value == true ? 1 : 0;
  final time = _isEventDate(column) || _stampColumns.contains(column)
      ? _utc(value)
      : null;
  if (time == null) return value;
  return _isEventDate(column)
      ? time.millisecondsSinceEpoch
      : time.toIso8601String();
}

DateTime? _utc(Object value) {
  final time = switch (value) {
    final int milliseconds =>
      DateTime.fromMillisecondsSinceEpoch(milliseconds, isUtc: true),
    final String text => DateTime.tryParse(text),
    _ => null,
  };
  if (time == null) return null;
  final utc = time.toUtc();
  return DateTime.utc(
    utc.year,
    utc.month,
    utc.day,
    utc.hour,
    utc.minute,
    utc.second,
    utc.millisecond,
  );
}
