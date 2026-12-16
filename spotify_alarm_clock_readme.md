# 🎵 Spotify Alarm Clock for Windows

A modern alarm clock application with a Spotify-inspired Dark Mode interface for Windows. It uses tracks, playlists, or albums from the **Spotify Desktop** app as your alarm sound — supporting both **Spotify Free** and **Premium** accounts without complex API configuration.

## ✨ Key Features

- **Direct playback from the Spotify Windows app** (supports both the Microsoft Store and standard installer versions): paste a track, playlist, album, or podcast link, or a `spotify:...` URI.
- **Automatic track/playlist title fetching** with a **Test Play** button so you can preview before saving.
- **Smart offline backup alarm**: if your PC loses internet connection, Spotify isn't logged in, or playback doesn't start within the timeout period, the app automatically switches to a built-in harmonic chime (or a custom `.wav` file of your choice).
- **Auto-unmute & Windows volume fade-in**: automatically unmutes both system audio and the Spotify session, gradually increasing the volume from low to your target level.
- **Snooze & recurring days of the week**: supports one-time alarms, weekdays (Mon–Fri), weekends, daily schedules, or custom days of the week.
- **Background execution (System Tray) & Windows startup**: closing the window keeps the app running in the system tray so you never miss an alarm; includes an option in Settings to launch automatically with Windows.
- **1-click packaging into a standalone `.exe`** executable.

## 🚀 Quick Start

1. Double-click **`run.bat`** to launch the application (runs without a console window).
2. Or run via terminal:
   ```powershell
   .\.venv\Scripts\python.exe main.py
   ```

## 📦 Package into a Standalone `.exe`

Double-click **`build_exe.bat`**. The compiled executable will be located at:
`dist\SpotifyAlarmClock.exe`

## 💡 Tips for Reliable Alarms

- Open the **Spotify** app on Windows and make sure you are **already logged into your account** beforehand.
- For overnight alarms, note that Windows will not run apps while in **Sleep/Hibernate** mode — keep your PC awake (or disable Sleep when plugged in under *Power & battery settings*).
- Alarm data and settings are automatically saved at `%APPDATA%\SpotifyAlarmClock`.