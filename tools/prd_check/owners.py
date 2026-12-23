"""Ownership decided by the team (decision register D-137 to D-139) and document folder names.

Every acceptance criterion belongs to its story's default owner unless listed in AC_OVERRIDE.
Change these tables only together with the decision register.
"""

STORY_OWNER: dict[str, str] = {
    "US-01": "C-01", "US-02": "C-01", "US-03": "C-01", "US-04": "C-28", "US-05": "C-03",
    "US-06": "C-03", "US-07": "C-06", "US-08": "C-04", "US-09": "C-24", "US-10": "C-24",
    "US-11": "C-24", "US-12": "C-24", "US-13": "C-03", "US-14": "C-08", "US-15": "C-15",
    "US-16": "C-18", "US-17": "C-19", "US-18": "C-18", "US-19": "C-29", "US-20": "C-09",
    "US-21": "C-12", "US-22": "C-20", "US-23": "C-25", "US-24": "X-01", "US-25": "C-13",
    "US-26": "C-13", "US-27": "C-13", "US-28": "C-27", "US-29": "C-14", "US-30": "C-22",
}

AC_OVERRIDE: dict[str, str] = {
    "AC-01.5": "C-02", "AC-01.6": "C-02",  # FR-06 display name
    "AC-05.5": "C-04",  # FR-10 remove and replace a photo
    "AC-06.3": "C-06",  # FR-15 typed location
    "AC-07.2": "C-05", "AC-07.5": "C-05",  # FR-14 automatic position
    "AC-14.3": "C-10",  # FR-36 Updated marker
    "AC-15.2": "C-17", "AC-15.3": "C-17", "AC-15.4": "C-17",  # FR-44, FR-45
    "AC-16.5": "C-29",  # FR-58 status and history saved together
    "AC-17.3": "C-18",  # FR-49 final statuses
    "AC-22.2": "C-21", "AC-22.4": "C-16",  # FR-54 priority, FR-52 filter
}

FR_OWNER_OVERRIDE: dict[str, str] = {"FR-07": "C-28"}  # D-138

CROSS_CUTTING = "X-01"  # D-139
CROSS_CUTTING_NAME = (
    "Cross-cutting: accessibility (US-24) and the non-functional requirements of PRD Section 13"
)

SLUG: dict[str, str] = {
    "C-01": "accounts", "C-02": "profile", "C-03": "create-report", "C-04": "photos",
    "C-05": "automatic-location", "C-06": "manual-location", "C-07": "map-pin",
    "C-08": "my-reports", "C-09": "edit-withdraw", "C-10": "status-indication",
    "C-11": "push-notifications", "C-12": "duplicate-suggestions", "C-13": "guest-city-reports",
    "C-14": "self-service-deletion", "C-15": "operator-list", "C-16": "operator-filter",
    "C-17": "operator-detail", "C-18": "status-updates", "C-19": "rejection-reason",
    "C-20": "category-correction", "C-21": "operator-priority", "C-22": "link-duplicates",
    "C-23": "summary-counts", "C-24": "ai-category", "C-25": "ai-description",
    "C-26": "ai-duplicate-detection", "C-27": "ai-priority", "C-28": "languages-rtl",
    "C-29": "history-authorisation", "C-30": "offline-drafts", "C-31": "city-reports-map",
    "C-32": "liquid-glass", "X-01": "cross-cutting",
}

# Features added after PRD v1.2 (D-144 to D-161): name, priority, folder slug. PRD v1.2 does not know
# them, so they own no FR and no AC of the PRD; their own numbering is in their documents.
ADDED_FEATURES: dict[str, tuple[str, str, str]] = {
    "C-33": ("Served areas and coverage check", "Should", "partner-areas-coverage"),
    "C-34": ("Operator area scoping", "Should", "operator-area-scoping"),
    "C-35": ("Admin web app", "Should", "admin-web-app"),
}
