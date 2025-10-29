meson setup build-android --cross-file android.cross -Dbuildtype=release

ninja -C build-android
