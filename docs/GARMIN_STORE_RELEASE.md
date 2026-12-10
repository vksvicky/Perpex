# ⌚ Perpex Perpetual Calendar — Garmin Connect IQ Store Release Guide

> **App Name**: Perpex  
> **Category**: Watch Face  
> **Target SDK**: Connect IQ SDK v9.2.0+  
> **Supported Devices**: Fenix 7/7x/8, Enduro 3/4, Epix Gen 2/Pro, Venu 2/3, Forerunner 255/265/965 (260x260 to 454x454 resolution)  

---

## Store Listing Description

### What's New (Release v1.7.0):

Perpex now works on the Enduro 4.

The calendar dial stays on the screen when the watch sleeps, and changing the color no longer blanks the dial, the month, and the hands. (#11)

Perpex is an analog watch face with a calendar on the dial. You can see the month, the date, and the day of the week at a glance. Six spots around the dial show the details you pick.

To change anything, hold UP or MENU on the watch. You can also open the Connect IQ app, then My Device, My Watch Faces, Perpex, Settings.

Colors: Vibrant Red, Teal, Warm Orange, Electric Green, Gold, or Pure White.

Time: 12-hour with AM and PM, or 24-hour.

Night mode: leave it off, let it follow sunset and sunrise, set your own hours, or keep it on. Night colors are red, amber, or green.

Watches that stay on keep the calendar dial. The hands dim, and the second hand hides. (#11)

What each spot can show:

- Battery. The color shifts from green to yellow to red as the charge drops.
- Heart rate
- Steps
- Progress toward your step goal
- Active calories
- Distance
- Floors climbed
- Active minutes
- Stress
- A digital clock
- Unread notifications from your phone
- Altitude
- Barometer
- Weather temperature, in Celsius or Fahrenheit
- Weather. Choose rain chance, temperature, humidity, or wind.
- Sunrise and sunset together, or sunrise only, or sunset only
- Body Battery
- Recovery time
- VO2 max
- Or hide that spot

Weather comes from Garmin Connect on your phone. If your watch has been away from your phone, weather shows as unavailable until the next sync. Sunrise and sunset still use the last place your watch knew.

### Official Hero Banner (1440x720 Pixels)
![Perpex Hero Banner](images/store/hero_banner_1440x720.jpg)

### Short Description (Tagline):
> Analog watch face with a calendar on the dial, six spots for the stats you choose, night mode, and colors you can change on the watch.

### Full Description:
Perpex is an analog watch face with a calendar on the dial. The month, the date, and the day of the week stay in view while you check the rest of your day.

Hold UP or MENU on the watch to change the color, the time format, night mode, and the six spots around the dial. You can change the same settings in the Connect IQ app.

Each spot can show battery, heart rate, steps and your step goal, active calories, distance, floors, active minutes, stress, a digital clock, unread notifications, altitude, barometer, weather, sunrise and sunset, Body Battery, recovery time, or VO2 max. You can also hide a spot.

Night mode can follow sunset and sunrise, run on hours you choose, or stay on. On watches that keep the screen on, the calendar dial stays up, the hands dim, and the second hand hides. (#11)

Perpex works on the Enduro 4, and on Fenix, Enduro, Epix, Venu, and Forerunner watches.

---

## 📸 Real App Store Screenshots (Multi-Device & Multi-Theme)

Here are the official real-device simulator screenshots taken across supported watch resolution classes, color themes, night mode, and low-power AOD mode:

### 1. Active High-Power Mode (Vibrant Red) — Epix Gen 2 (416x416 AMOLED)
![Epix Gen 2 Vibrant Red](images/store/02_epix2_high_vibrant_red.png)
*Full tactical analog dial with red accent pointer, mechanical perpetual calendar concentric rings (Month, Date, Day), and tactical data slots on Epix 2 AMOLED.*

---

### 2. Low-Power Always-On Display (AOD) Mode — Epix Gen 2 (416x416 AMOLED)
![Epix Gen 2 Low Power AOD](images/store/01_epix2_high_always_on.png)
*Low-power AOD protection mode with skeletonized hands, pitch-black background for 80%+ OLED battery savings, and essential metrics.*

---

### 3. Active Mode (Teal & Cyan Theme) — Fenix 7 (260x260 MIP)
![Fenix 7 Teal Cyan](images/store/04_fenix_high_teal_cyan.png)
*Vivid 64-color MIP display optimization featuring high-visibility cyan icons, white hands, red ring arcs, and perpetual calendar tracking.*

---

### 4. Native On-Watch Customizer (Theme Selection) — Fenix 7 (260x260 MIP)
![Fenix 7 Settings Menu](images/store/03_fenix7_settings.png)
*Demonstrates native on-watch settings (`SETTING 1 OF 12: Theme Color ➔ Vibrant Red`) directly accessible on the watch via long-press UP/MENU.*

---

### 5. Active Mode (Electric Green & Imperial Units) — Fenix 8 47mm (454x454 AMOLED)
![Fenix 8 Electric Green](images/store/07_fenix8_green_fahrenheit.png)
*Crisp 454x454 high-resolution rendering with electric green metrics, orange pointer tip, Fahrenheit temperature (`55°F`), and full perpetual calendar dial.*

---

### 6. Low-Power Always-On Display (AOD) Mode — Fenix 8 47mm (454x454 AMOLED)
![Fenix 8 Low Power AOD](images/store/08_fenxi8_always_on.png)
*Minimalist AOD burn-in protection mode on Fenix 8 AMOLED display with electric green metric accents and low-power skeleton hands.*

---

### 7. Native On-Watch Customizer (Temperature Units) — Enduro 3 (280x280 MIP)
![Enduro 3 Temp Setting](images/store/05_enduro3_temperature_setting.png)
*Selecting temperature unit preferences (`SETTING 2 OF 12: Temp Unit ➔ Celsius (°C) / Fahrenheit (°F)`) on Enduro 3 ultra-endurance display.*

---

### 8. Native On-Watch Customizer (Warm Orange Theme) — Enduro 3 (280x280 MIP)
![Enduro 3 Warm Orange Setting](images/store/06_enduro3_warm_orange.png)
*Selecting `Theme Color ➔ Warm Orange` on Enduro 3 MIP display.*

---

## ⚙️ Submission Checklist & Status:
- [x] **App Name**: `Perpex`
- [x] **App ID**: `bd57c3bccf764485b28dd4fcc24a9f02` *(Verified & Signed by Garmin)*
- [x] **App Version**: `1.0.0` *(Verified)*
- [x] **App File (.iq)**: `bin/PerpexTacticalWatchFace.iq` *(Status: Verified)*
- [x] **App Icon**: `resources/drawables/launcher_icon.png` (40x40 PNG)
- [x] **Screenshots Uploaded**: 8 Real-Device Screenshots (Epix 2, Fenix 7, Enduro 3, Fenix 8)
- [x] **Cover Image Uploaded**: `500x500.jpg` (49 KB)
- [x] **Hero Image Uploaded**: `1440x720.jpg` (192 KB)
- [x] **Category**: `Analog`
- [x] **Min SDK Version**: `4.0.0`
- [x] **Submission Status**: **Submitted & In Preview / Garmin Review Queue** *(Submitted Aug 20, 2026)*
