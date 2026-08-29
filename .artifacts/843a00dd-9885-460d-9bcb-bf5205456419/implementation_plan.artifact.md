# Implementation Plan - VaariSarthi Frontend Prototype

Implement the frontend for Lost & Found and SOS features based on provided screenshots, following a clean and scalable Flutter architecture.

## Proposed Changes

### [Core & Configuration]

#### [MODIFY] [pubspec.yaml](file:///Users/aryanfulari/Desktop/VaariSarthi_final/pubspec.yaml)
- Add dependencies: `google_fonts`, `intl`, `font_awesome_flutter`.
- Register asset images if needed.

#### [MODIFY] [main.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/main.dart)
- Setup `MaterialApp` with custom theme.
- Define initial routes.
- Replace boilerplate with `MainScreen` (Bottom Navigation Wrapper).

### [Models]

#### [NEW] [lost_found_item.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/models/lost_found_item.dart)
- Data model for Lost/Found reports (Person and Belongings).

#### [NEW] [emergency_contact.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/models/emergency_contact.dart)
- Data model for SOS contacts.

### [UI Components (Widgets)]

#### [NEW] [app_theme.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/utils/app_theme.dart)
- Centralized colors, text styles, and theme data matching screenshots.

#### [NEW] [report_card.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/widgets/report_card.dart)
- Reusable card for the Lost & Found feed.

#### [NEW] [custom_bottom_nav.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/widgets/custom_bottom_nav.dart)
- Custom bottom navigation bar as seen in screenshots.

### [Screens]

#### [NEW] [main_screen.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/screens/main_screen.dart)
- Bottom Navigation wrapper.

#### [NEW] [lost_found_feed_screen.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/screens/lost_found_feed_screen.dart)
- Main feed showing reports with filters.

#### [NEW] [report_selection_screen.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/screens/report_selection_screen.dart)
- Screen to choose between reporting a person or an item.

#### [NEW] [report_person_screen.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/screens/report_person_screen.dart)
- Form for reporting a lost person.

#### [NEW] [report_item_screen.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/screens/report_item_screen.dart)
- Form for reporting a lost belonging.

#### [NEW] [sos_screen.dart](file:///Users/aryanfulari/Desktop/VaariSarthi_final/lib/screens/sos_screen.dart)
- SOS dashboard with panic button and contact management.

## Verification Plan

### Automated Tests
- Run `flutter analyze` to ensure no linting errors.
- Run `flutter test` to ensure existing tests pass (though they are minimal).

### Manual Verification
- Verify UI layout against screenshots.
- Check navigation between all implemented screens.
- Ensure form fields are interactive.
