# Mobile Setup Guide: Porn & Ad Blocking

To ensure your phone is protected "all the time" (on both Wi-Fi and Data), follow these steps.

## Option 1: The "One-Tap" App (Recommended for Android & iOS)
This is the easiest method and provides the best performance.

1.  **Download the App:** Install the **1.1.1.1 + WARP** app by Cloudflare from the Google Play Store or Apple App Store.
2.  **Enable Family Mode:**
    *   Open the app and tap the **Menu (three lines)** icon.
    *   Go to **Advanced** > **Connection options**.
    *   Tap on **DNS Settings**.
    *   Select **1.1.1.1 for Families**.
    *   Choose **Block Adult Content & Malware**.
3.  **Turn it On:** Go back to the main screen and toggle the big switch to **Connected**.

## Option 2: The Android "Lockdown" Method (Hard to Remove)

Since Android doesn't use configuration files, the best way to make the blocker hard to remove is to use Android's built-in **Always-on VPN killswitch** combined with an **App Locker delay**.

### Step 1: Force the Filter (The Killswitch)
This makes it so if the filter is turned off, your phone loses internet access completely.

1. Install the **1.1.1.1 + WARP** app (by Cloudflare) from the Play Store.
2. Open the app, go to Settings (three lines) > Advanced > Connection options > DNS Settings > select **1.1.1.1 for Families** > **Block Adult Content & Malware**.
3. Connect the app.
4. Now, go to your Android **Settings** > **Network & Internet** (or Connections) > **VPN**.
5. Tap the **Gear icon** next to the 1.1.1.1 app.
6. Turn ON **Always-on VPN**.
7. Turn ON **Block connections without VPN**.

*Now, if you try to toggle the app off in a moment of weakness, your phone's internet will instantly stop working until you turn it back on.*

### Step 2: The "Long Process" (AppLock Delay)
To make it a truly long process to disable the killswitch, you lock your Android Settings behind a timer.

1. Download a digital wellbeing app like **AppBlock** or **Stay Focused** from the Play Store.
2. Create a rule to block your phone's **Settings** app and the **1.1.1.1** app.
3. Turn on the **Strict Mode** (in AppBlock) or a **Time Delay / Wait Timer** to unlock. 
4. Set the timer to something painful, like **12 or 24 hours**.

**The Result:** If you want to remove the porn blocker, you have to request to unlock your Settings, wait an entire 12-24 hours for the timer to finish, and only then can you turn off the VPN killswitch. This is usually enough time for the urge to pass.
