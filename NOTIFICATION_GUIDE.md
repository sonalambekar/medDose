# 🔔 Notification System Guide

## How It Works

When you add a medicine with a scheduled time, the app will:

1. **Save the medicine** to local storage (Hive database)
2. **Schedule a notification** for the exact time you specified
3. **Show the notification** at that time, even if the app is closed
4. **Repeat daily** - The notification will trigger every day at the same time

## Testing Notifications

### Method 1: Test Button (Immediate)
1. Open the app
2. Tap the **bell icon** (🔔) in the top-right corner of the home screen
3. You should immediately see a test notification
4. This confirms notifications are working on your device

### Method 2: Schedule a Medicine (Real Test)
1. Tap the **+ button** to add a medicine
2. Fill in the details
3. **Set the time to 1-2 minutes from now** (e.g., if it's 2:30 PM, set it to 2:32 PM)
4. Save the medicine
5. Wait for the scheduled time
6. You should receive a notification with the medicine name and dose

## What the Notification Shows

```
💊 Medicine Reminder
Time to take [Medicine Name] - [Dose]
```

Example:
```
💊 Medicine Reminder
Time to take Aspirin - 500mg
```

## Notification Features

✅ **Works in background** - App doesn't need to be open
✅ **Daily recurring** - Repeats every day at the same time
✅ **Exact timing** - Uses exact alarm scheduling
✅ **High priority** - Shows as a heads-up notification
✅ **Sound & vibration** - Alerts you with sound and vibration
✅ **Survives reboot** - Notifications are rescheduled after device restart

## Permissions Required

### Android
- **Notification Permission** (Android 13+) - Requested on first launch
- **Exact Alarm Permission** (Android 12+) - Requested automatically
- **Boot Completed** - To reschedule after device restart

### iOS
- **Notification Permission** - Requested on first launch
- **Alert, Badge, Sound** - All requested together

## Troubleshooting

### Notifications not showing?

1. **Check permissions**
   - Go to device Settings → Apps → MedDose → Notifications
   - Ensure notifications are enabled
   - For Android 12+, check "Alarms & reminders" permission

2. **Check battery optimization**
   - Some devices kill background apps
   - Go to Settings → Battery → Battery optimization
   - Set MedDose to "Not optimized"

3. **Test with the bell icon**
   - Use the test button to verify notifications work
   - If test works but scheduled doesn't, check the time settings

4. **Check Do Not Disturb**
   - Make sure Do Not Disturb mode is off
   - Or add MedDose to DND exceptions

5. **Verify time is in future**
   - If you set a time that already passed today, it schedules for tomorrow
   - Set a time 1-2 minutes ahead to test immediately

### Debug Information

The app prints debug logs to the console:
- ✅ Notification scheduled successfully
- ⏰ Scheduled time details
- 📋 Number of pending notifications
- ❌ Any errors that occur

To see these logs:
- Run the app from Android Studio or VS Code
- Check the Debug Console / Logcat

## How to Cancel Notifications

When you **delete a medicine** from the list:
- The notification is automatically cancelled
- It will no longer trigger at the scheduled time

## Technical Details

- **Plugin**: flutter_local_notifications
- **Timezone**: Handles time zones correctly
- **Schedule Mode**: exactAllowWhileIdle (works even in battery saver)
- **Repeat**: Daily at the same time using DateTimeComponents.time
- **Channel**: "medicine_reminder_channel" with max importance

## Example Workflow

1. **Add Medicine**: "Vitamin D" at 9:00 AM
2. **Notification Scheduled**: For 9:00 AM daily
3. **First Trigger**: Tomorrow at 9:00 AM (if current time is past 9:00 AM)
4. **Daily Repeat**: Every day at 9:00 AM
5. **Delete Medicine**: Notification stops

## Tips

- Set medicines at different times to avoid notification spam
- Use the test button to verify notifications work before relying on them
- Check the console logs for debugging information
- Make sure your device time is correct
- For immediate testing, set time 1-2 minutes ahead
