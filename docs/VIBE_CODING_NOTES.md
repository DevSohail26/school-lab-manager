# Vibe Coding Notes — School Lab Manager

How to extend this project screen by screen with an AI coding assistant,
while keeping full manual control of quality.

## Workflow

1. Write the feature list first, in plain words, before asking for code.
2. Generate **one screen or one feature at a time** — never the whole app again.
3. Run the app after every change (`flutter run`) and test the flow yourself.
4. If an error appears, paste the exact error message back and ask for a fix.
5. Commit small, working steps to Git with a clear message.
6. Update the README and add screenshots whenever a feature is finished.

## Extension Prompts (copy, adapt, one at a time)

1. Add a Lab Rooms screen showing each room and its items
2. Add a fault-history timeline inside the detail sheet
3. Add quantity steppers for accessories like mice and keyboards
4. Add a printable monthly report screen

Example prompt shape:

> In this Flutter app, add [one feature]. Keep Material 3, keep the existing
> sample data and state approach, use no new packages unless I approve them,
> and show me only the changed code with a short explanation.

## Manual Test Checklist

- [ ] Search for "printer" and confirm only printers show
- [ ] Filter Faulty and confirm counts match the dashboard
- [ ] Add an item with an empty name and confirm validation blocks saving
- [ ] Issue an available item, then return it, and check stats update
- [ ] Delete an item and confirm the confirmation dialog appears
- [ ] Toggle dark mode and check text remains readable
- [ ] Rotate / resize the window and confirm nothing overflows
- [ ] Restart the app and confirm sample data reloads (in-memory state)

## Rules I Follow

- No feature is "done" until I have tapped through it myself.
- No backend, database or login is claimed until it really exists.
- Sample data stays clearly labelled as sample data.
