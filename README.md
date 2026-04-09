# 💊 Medicine Reminder App (Flutter + SQLite)

## 📌 Overview

The **Medicine Reminder App** is a Flutter-based mobile application that helps users manage their medications by storing details locally and providing reminders.

This project is designed as a **mini project for mobile application laboratory**, focusing on:

* Local database management using SQLite
* Basic UI/UX design in Flutter
* Notification handling

---

## 🎯 Features

* ➕ Add medicine (name, dosage, time)
* 📋 View list of medicines
* 🗑 Delete medicines
* 💾 Store data locally using SQLite
* 🔔 Show notification (basic implementation)

---

## 🧱 Tech Stack

| Layer         | Technology                   |
| ------------- | ---------------------------- |
| Frontend      | Flutter                      |
| Language      | Dart                         |
| Database      | SQLite (via sqflite package) |
| Notifications | flutter_local_notifications  |
| Storage Path  | path_provider                |

---

## 📁 Project Structure

```
lib/
 ┣ main.dart
 ┣ models/
 ┃ ┗ medicine.dart
 ┣ screens/
 ┃ ┣ home_screen.dart
 ┃ ┗ add_medicine_screen.dart
 ┣ services/
 ┃ ┣ db_service.dart
 ┃ ┗ notification_service.dart
```

---

## 🔄 Application Flow

### 1. Add Medicine

* User inputs:

  * Name
  * Dosage
  * Time
* Data is saved into SQLite database

### 2. Display Medicines

* Fetch all records from database
* Display in list view

### 3. Delete Medicine

* Remove selected record from database

### 4. Notification

* Triggered when medicine is added (basic demo)
* Can be extended to scheduled reminders

---

## 🗄️ Database Schema

### Table: medicines

| Column | Type    | Description        |
| ------ | ------- | ------------------ |
| id     | INTEGER | Primary Key        |
| name   | TEXT    | Medicine name      |
| dosage | TEXT    | Dosage information |
| time   | TEXT    | Reminder time      |

---

## ⚙️ Setup Instructions

### 1. Install Flutter

Ensure Flutter is installed and configured.

```bash
flutter doctor
```

---

### 2. Clone Project

```bash
git clone <your-repo-link>
cd medicine_reminder
```

---

### 3. Install Dependencies

```bash
flutter pub get
```

---

### 4. Run Application

```bash
flutter run
```

> ⚠️ Note: Do NOT run on Chrome. Use a real Android device or emulator.

---

## ⚠️ Important Notes

* SQLite (`sqflite`) works only on mobile platforms (Android/iOS)
* Ensure Developer Mode is enabled on Windows (for symlink support)
* Notifications are currently basic (instant only)

---

## 🚀 Future Enhancements

* ⏰ Scheduled notifications (real-time reminders)
* 📊 Medicine intake history
* 🔍 Search and filter
* 🌙 Dark mode
* ☁️ Cloud sync (Firebase/MySQL)

---

## 🎓 Academic Relevance

This project demonstrates:

* Mobile UI development using Flutter
* Local database integration (SQLite)
* Basic notification system
* CRUD operations

---

## 👨‍💻 Author

**Keerthivasan S**
B.Tech IT Student

---

## 📜 License

This project is for educational purposes.
