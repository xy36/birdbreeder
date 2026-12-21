/// The widths at which layouts change, in one place.
///
/// Window classes follow Material 3: a phone is compact, a tablet in
/// portrait medium, a tablet in landscape expanded, and a laptop or desktop
/// large or extra large. Content widths are measured inside the navigation
/// rail, with a `LayoutBuilder`, so that a page lays out by the room it
/// really has.
abstract final class Breakpoints {
  /// Window width from which the navigation rail replaces the bottom bar.
  static const double medium = 600;

  /// Window width of a tablet in landscape and wider.
  static const double expanded = 840;

  /// Window width of a laptop and wider.
  static const double large = 1200;

  /// Window width of a large desktop monitor.
  static const double extraLarge = 1600;

  /// Content width from which detail pages show their cards in two
  /// columns: each column then stays at least as wide as a phone screen.
  static const double twoColumns = 680;

  /// Content width from which a list stays beside its open detail, and
  /// boards get their columns.
  ///
  /// An iPad in landscape gets both; in portrait the detail would be
  /// squeezed below a readable width.
  static const double besideDetail = 900;

  /// Content width from which a page keeps a summary panel beside its list.
  static const double sidePanel = 1000;
}
