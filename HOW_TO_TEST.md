# 🧪 Quick Testing Guide

## Test Notifications (2 Methods)

### Method 1: Instant Test (Recommended First)
1. Run the app: `flutter run`
2. On the home screen, tap the **🔔 bell icon** in the top-right
3. Check your notification panel - you should see a test notification immediately
4. ✅ If you see it, notifications are working!

### Method 2: Scheduled Test
1. Tap the **orange + button**
2. Enter:
   - Name: "Test Medicine"
   - Dose: "1 tablet"
   - Time: **Set to 1-2 minutes from now** (e.g., if it's 3:45 PM, set to 3:47 PM)
3. Tap "Save Medicine"
4. Wait for the scheduled time
5. ✅ You should get a notification!

## What You Should See

### In the App
- Medicine appears in the list on home screen
- Shows name, dose, and time
- Sorted by time (earliest first)

### In Notifications
```
💊 Medicine Reminder
Time to take Test Medicine - 1 tablet
```

## Debug Console Output

Watch for these messages in the console:
```
✅ Notification service initialized successfully
Adding medicine: Test Medicine
✅ Notification scheduled for Test Medicine at 3:47 PM
Medicine added. Total medicines: 1
📋 Total pending notifications: 1
```

## Common Issues & Fixes

### Issue: Medicine not showing in list
- **Check console** for "Medicine added" message
- **Restart app** to reload from storage
- **Check for errors** in console

### Issue: No notification at scheduled time
1. **Test with bell icon first** - confirms notifications work
2. **Check permissions** - Settings → Apps → MedDose → Notifications
3. **Disable battery optimization** - Settings → Battery
4. **Check time** - Make sure you set a future time
5. **Check Do Not Disturb** - Turn it off or add exception

### Issue: App crashes on launch
- Run: `flutter clean`
- Run: `flutter pub get`
- Run: `flutter pub run build_runner build --delete-conflicting-outputs`
- Try again: `flutter run`

## Quick Commands

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Check for issues
flutter doctor
```

## Features Checklist

- ✅ Add medicine with name, dose, and time
- ✅ View all medicines sorted by time
- ✅ Delete medicine (with confirmation)
- ✅ Scheduled notifications (daily recurring)
- ✅ Test notification button
- ✅ Teal and Orange color scheme
- ✅ Local storage (Hive)
- ✅ State management (Provider)
- ✅ Form validation
- ✅ Empty state placeholder

## Next Steps

1. **Test the bell icon** - Verify notifications work
2. **Add a medicine** - Set time 2 minutes ahead
3. **Wait for notification** - Confirm it appears
4. **Add more medicines** - Try different times
5. **Delete a medicine** - Verify it's removed
6. **Restart app** - Verify medicines persist

Enjoy your Medicine Reminder app! 💊
