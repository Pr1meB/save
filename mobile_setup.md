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

---

## Option 2: Native Android Settings (No App Required)
If you have **Android 9 or newer**, you can set this up directly in your settings.

1.  Open **Settings**.
2.  Go to **Network & Internet** (or Connections).
3.  Tap **More connection settings** > **Private DNS**.
4.  Select **Private DNS provider hostname**.
5.  Enter: `family-filter-dns.cleanbrowsing.org`
6.  Tap **Save**.

---

## Option 3: iOS (iPhone/iPad) Profile
If you don't want to use the app on an iPhone:

1.  Open Safari and go to [CleanBrowsing Filters](https://cleanbrowsing.org/filters/).
2.  Download the **Family Filter** mobile configuration profile.
3.  Go to **Settings** > **Profile Downloaded** and tap **Install**.

---

### Why this works:
These settings point your phone's internet requests to a "clean" directory. When you try to access a blocked site, the DNS server simply says "that site doesn't exist," preventing it from loading entirely.
