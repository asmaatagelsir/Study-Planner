# My Study Planner

A Flutter application that helps students organize their study time. Users can create study goals, assign study hours, track completed goals, view statistics, and manage their goals through a simple interface.

The application was developed incrementally through five phases, starting with a static interface and progressing to an interactive study planner with statistics, form validation, and cloud database persistence using Firebase Firestore.

## Group 11

| # | Registration Number |
|---|---|
| 1 | 25904/2024 |
| 2 | 26057/2024 |
| 3 | 26308/2024 |
| 4 | 26323/2024 |
| 5 | 27444/2024 |

## Development Progress

| Phase | Description | Status |
|---|---|---|
| 1 | Static screen and UI layout | Completed |
| 2 | Interactive study goals | Completed |
| 3 | Statistics and reusable widgets | Completed |
| 4 | Add-goal screen and validation | Completed |
| 5 | Database persistence using Firebase Firestore | Completed |

## Design

The application uses an orange and pink color palette on a warm off-white background.

- Orange: `#F57E1E`
- Pink: `#F52380`
- Warm off-white background
- Gradient AppBar and welcome banner
- Rounded white goal cards
- Statistics circles
- Simple and consistent interface

## UI Redesign

During development, the application's interface was redesigned and improved. The updated design was applied throughout the project, including Phases 1 and 2, so the screenshots below represent the updated version of the application rather than the earlier interface used during the initial submissions.

---

## Phase 1: Static Screen

The first phase introduced the basic application layout using Flutter widgets. It included the AppBar, welcome banner, study goals heading, goal cards, and Add Goal button.

The original Phase 1 submission used an earlier version of the interface. The UI was subsequently redesigned, and the updated version shown below reflects the design used throughout the later phases.

### Features

- Gradient AppBar
- Welcome banner
- Study goals heading
- Static goal cards
- Add Goal floating action button

### Screenshot (Updated Version)

![Phase 1 Updated](screenshots/phase1_updated.png)

---

## Phase 2: Working List

The second phase introduced interactive study goals using an in-memory list. Users could add goals, mark goals as completed, and delete goals. Changes to the list are reflected immediately in the interface.

The interface from the original Phase 2 submission was later redesigned. The screenshots below show the updated version of the application.

### Features

- Stateful goal list
- Add goals
- Mark goals as completed
- Delete goals
- UI updates using `setState()`

### Screenshots (Updated Version)

**Adding Goals**

![Phase 2 Adding Goals Updated](screenshots/phase2_adding_new_goals_updated.png)

**Selecting and Removing Goals**

![Phase 2 Selecting and Removing Goals Updated](screenshots/phase2_selecting_and_removing_goals_updated.png)

---

## Phase 3: Statistics and Reusable Widgets

The third phase introduced statistics to help users track their study progress. The application calculates total study hours, completed goals, and remaining goals based on the current list of study goals.

Reusable widgets were also introduced to make the interface more organized and maintainable.

### Features

- Total study hours
- Completed goals count
- Remaining goals count
- Calculations using `fold()` and `where()`
- Reusable `StatCircle` widget
- Layout using `Row` and `Expanded`
- Empty-state message when there are no goals
- Statistics update when goals change

### Screenshots

**Statistics**

![Phase 3 Statistics](screenshots/phase3_statistics%20and%20cards.png)

**Empty State**

![Phase 3 Empty State](/screenshots/empty_state.png)

---

## Phase 4: Add Goal Screen

The fourth phase introduced a separate screen for creating study goals. Users can enter a subject and the number of study hours, with input validation to ensure the information is valid.

The new goal is returned to the main screen through navigation.

### Features

- Separate Add Goal screen
- Subject input
- Study hours input
- Input validation
- Navigation using `Navigator.push()` and `Navigator.pop()`
- Text controller management and disposal

### Screenshots

**1. Home Screen**

![Phase 4 Home Screen](screenshots/phase4_home%20screen.png)

**2. Add Goal Screen**

![Phase 4 Add Goal Screen](screenshots/phase4_add_goal_screen.png)

**3. Input Validation**

![Phase 4 Validation](screenshots/phase4_validation.png)

**4. Successfully Added Goal**

![Phase 4 Successfully Added Goal](screenshots/phase4_successfully_added_new_goal.png)

---

## Phase 5: Firebase Integration

In this phase, Firebase Cloud Firestore was integrated to provide persistent storage for study goals. Instead of storing goals temporarily in memory, the application now stores them in Firestore, allowing data to remain available when the application is reopened.

### Features Implemented

- **Firebase Integration:** Connected the Flutter application to Firebase using Firebase Core and Cloud Firestore.
- **Add Goals:** New study goals are stored in the Firestore database.
- **Retrieve Goals:** Previously saved goals are loaded when the application starts.
- **Update Goals:** Study goals can be marked as completed, with the changes saved to Firestore.
- **Delete Goals:** Goals can be removed from the database.
- **Persistent Storage:** Study goals remain saved even after the application is restarted.

### Demo Video

[▶ Watch the Phase 5 Screen Recording](https://github.com/asmaatagelsir/Study-Planner/issues/1#issue-6678400070)

---

## Workflow

![My Study Planner Workflow](/screenshots/study_planner_full_workflow.png)

---

## Technologies Used

- Flutter
- Dart
- Firebase Core
- Firebase Cloud Firestore

## Project Structure

The application separates the main UI and database operations to keep the code organized.

| File | Description |
|---|---|
| `main.dart` | Application UI, navigation, goal management, and statistics |
| `database_helper.dart` | Firebase database operations |
| `firebase_options.dart` | Firebase platform configuration |

---

Developed as a Mobile Application Development project – Group 11.
