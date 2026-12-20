# School Lab Manager

An unpublished Flutter portfolio project by **M Sohail Abbas Kalyar** (Sargodha, Pakistan).
This is a complete starter app with sample data and in-memory state. It is **not
published on the Play Store** and has no backend — data resets when the app restarts.

## Problem

School computer labs in Pakistan often track computers, monitors, printers and faults in paper registers. When a system is issued to a class or develops a fault, there is no quick way to see what is available, what is issued, and what needs repair.

## Features

- Dashboard with total, available, issued and faulty counts
- Search by item, category, lab room or assigned teacher/class
- Filter chips: All, Available, Issued, Faulty, Maintenance
- Add and edit lab items with form validation
- Issue, return and report-fault actions from the detail sheet
- Delete with confirmation
- Material 3 design with light and dark mode

## Screenshots

Screenshots to be added after running on a device.

## Tech Stack

- Flutter
- Dart
- Material 3 (seed-colour theme, light and dark mode)

No external packages beyond Flutter itself and `cupertino_icons`.

## How to Run

```bash
flutter pub get
flutter run
```

## Project Structure

```text
lib/main.dart                  Complete app (UI, sample data, state)
test/widget_test.dart          Basic widget test
docs/VIBE_CODING_NOTES.md      Extension prompts and manual test checklist
```

## Roadmap

- Local database with Drift so records survive app restarts
- Barcode/QR labels for each lab item
- Fault history and repair-cost tracking
- Urdu localisation
- Export monthly lab report as PDF

## Author

**M Sohail Abbas Kalyar** — Computer Science Teacher & Lab In-Charge,
Flutter/Dart Developer, MS IT in progress (Quantum-Safe Cybersecurity), Sargodha.

- Email: muhammad.sohail.abbas.kalyar@gmail.com
- LinkedIn: https://www.linkedin.com/in/msohailabbaskalyar/
- Medium: https://medium.com/@msohailabbaskalyar
