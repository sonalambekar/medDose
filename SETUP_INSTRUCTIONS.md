# MedDose - Medicine Reminder App Setup Instructions

## 🎯 Features Implemented

✅ **Home Screen**
- Displays list of medicines sorted by time
- Shows medicine name, dose, and scheduled time
- Empty state with placeholder text
- Delete functionality with confirmation dialog

✅ **Add Medicine Screen**
- Form validation (no empty submissions)
- Time picker for scheduling
- Clean UI with teal and orange color scheme

✅ **Alarm/Notification System**
- Background notifications using flutter_local_notifications
- Exact alarm scheduling (works even when app is closed)
- Daily recurring reminders at scheduled times
- Notification shows medicine name and dose

✅ **Local Storage**
- Hive database for persistent storage
- No backend required

✅ **State Management**
- Provider pattern (no setState in business logic)
- Clean separation of UI and logic

✅ **Design**
- Primary color: Teal
- Accent/Button color: Orange
- Modern, clean UI with gradients and shadows

## 📋 Setup Steps

### 1. Install Dependencies

Run the following command in your terminal:

```bash
flutter pub get
```

### 2. Generate Hive Adapters

The app uses Hive for local storage. You need to generate the type adapters:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This will generate the `medicine.g.dart` file needed for Hive to work.

### 3. Run the App

```bash
flutter run
```

## 🔔 Notification Setup

### Android
- Permissions are already configured in AndroidManifest.xml
- The app will request notification permissions on first launch
- For Android 12+, exact alarm permissions are automatically requested

### iOS
- Notification permissions are requested on app launch
- Make sure to allow notifications when prompted

## 📱 How to Use

1. **Add a Medicine**
   - Tap the orange + button
   - Enter medicine name (e.g., "Aspirin")
   - Enter dose (e.g., "500mg" or "2 tablets")
   - Select reminder time using the time picker
   - Tap "Save Medicine"

2. **View Medicines**
   - All medicines are displayed on the home screen
   - Sorted by time (earliest first)
   - Shows name, dose, and time with icons

3. **Delete a Medicine**
   - Tap the delete icon on any medicine card
   - Confirm deletion in the dialog
   - Notification will be automatically cancelled

4. **Receive Reminders**
   - Notifications will appear at the scheduled time
   - Works even when the app is closed
   - Shows medicine name and dose in the notification

## 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── medicine.dart                  # Medicine data model
│   └── medicine.g.dart               # Generated Hive adapter
├── providers/
│   └── medicine_provider.dart        # State management
├── services/
│   ├── storage_service.dart          # Hive database operations
│   └── notification_service.dart     # Notification scheduling
└── screens/
    ├── home_screen.dart              # Main screen with medicine list
    └── add_medicine_screen.dart      # Form to add new medicine
```

## 🎨 Color Scheme

- **Primary (Teal)**: `Colors.teal` - Used for app bar, icons, borders
- **Accent (Orange)**: `Colors.orange` - Used for buttons, time display, FAB
- **Background**: `Colors.teal.shade50` - Light teal background
- **Cards**: White with teal gradient

## 🔧 Technical Details

### State Management
- **Provider**: Used for reactive state management
- Separates business logic from UI
- Efficient rebuilds only when data changes

### Local Storage
- **Hive**: Fast, lightweight NoSQL database
- Type-safe with code generation
- Stores medicines persistently

### Notifications
- **flutter_local_notifications**: Cross-platform notifications
- **timezone**: Handles time zone conversions
- Exact alarm scheduling for precise timing
- Survives app restarts and device reboots

### Permissions
- Notification permissions (Android 13+)
- Exact alarm permissions (Android 12+)
- Boot completed (to reschedule after restart)

## 🐛 Troubleshooting

### Notifications not working?
1. Check if notification permissions are granted in device settings
2. For Android 12+, ensure exact alarm permission is granted
3. Make sure the time is set in the future (not past)

### Build errors?
1. Run `flutter clean`
2. Run `flutter pub get`
3. Run `flutter pub run build_runner build --delete-conflicting-outputs`
4. Try `flutter run` again

### Hive errors?
- Make sure you ran the build_runner command
- Check that `medicine.g.dart` file exists in `lib/models/`

## 📝 Notes

- Notifications repeat daily at the scheduled time
- Medicine list is automatically sorted by time
- All data is stored locally (no internet required)
- Deleting a medicine also cancels its notification
- The app uses Material Design 3 with custom theming
