"""Entry point for Spotify Alarm Clock (Windows)."""

from __future__ import annotations

import ctypes
import sys

from src.ui.app import SpotifyAlarmApp


MUTEX_NAME = "Local\\SpotifyAlarmClockSingleInstanceMutex_v1"
ERROR_ALREADY_EXISTS = 183
SW_SHOW = 5
SW_RESTORE = 9


def _acquire_single_instance() -> int | None:
    """Return mutex handle if this is the first instance, else None and focus existing."""
    kernel32 = ctypes.windll.kernel32
    handle = kernel32.CreateMutexW(None, False, MUTEX_NAME)
    if kernel32.GetLastError() == ERROR_ALREADY_EXISTS:
        # Try bringing the existing window to foreground
        user32 = ctypes.windll.user32
        hwnd = user32.FindWindowW(None, "Spotify Alarm Clock")
        if hwnd:
            user32.ShowWindow(hwnd, SW_SHOW)
            user32.ShowWindow(hwnd, SW_RESTORE)
            user32.SetForegroundWindow(hwnd)
        if handle:
            kernel32.CloseHandle(handle)
        return None
    return handle


def main() -> None:
    mutex = _acquire_single_instance()
    if mutex is None:
        sys.exit(0)

    start_minimized = "--minimized" in sys.argv
    try:
        app = SpotifyAlarmApp(start_minimized=start_minimized)
        app.mainloop()
    finally:
        try:
            ctypes.windll.kernel32.CloseHandle(mutex)
        except Exception:
            pass


if __name__ == "__main__":
    main()
