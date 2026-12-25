# Dijalankan di HP virtual: pasang, buka, dan ambil gambar layarnya.
set -x
mkdir -p hasil
adb install -r app/build/outputs/apk/debug/app-debug.apk
# Uji saja: anggap situsnya sudah mengakui aplikasi ini, karena panel yang memuat pengakuannya dipasang terpisah.
echo 'chrome --disable-fre --no-first-run --no-default-browser-check --disable-digital-asset-link-verification-for-url="https://suyadi.web.id"' > /tmp/c && adb push /tmp/c /data/local/tmp/chrome-command-line
adb shell am set-debug-app --persistent com.android.chrome
adb shell dumpsys package com.android.chrome | grep versionName | head -1
adb shell am start -W -n id.web.suyadi.store/com.google.androidbrowserhelper.trusted.LauncherActivity
adb exec-out screencap -p > hasil/1-pembuka.png
sleep 25; adb exec-out screencap -p > hasil/2-terbuka.png
adb shell dumpsys activity activities | grep -m3 -i resumed
adb shell input keyevent KEYCODE_HOME; sleep 2; adb shell input swipe 500 1700 500 400 200; sleep 3; adb exec-out screencap -p > hasil/3-menu.png
adb logcat -d -t 3000 | grep -iE "AndroidRuntime|FATAL|TWA|suyadi.store" | tail -40
adb shell pidof id.web.suyadi.store || true
