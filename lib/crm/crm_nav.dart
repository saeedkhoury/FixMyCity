/// Where the CRM can go, and how pages ask the frame to go there.
library;

enum CrmPage {
  dashboard,
  queue,
  map,
  duplicates,
  analytics,
  categories,
  users,
  settings,
}

/// Tabs of the report page.
enum ReportTab { overview, duplicates, history, location }

class CrmNav {
  const CrmNav({
    required this.goTo,
    required this.openReport,
    required this.search,
  });

  final void Function(CrmPage page) goTo;
  final void Function(String id, {ReportTab tab}) openReport;
  final void Function(String text) search;
}
