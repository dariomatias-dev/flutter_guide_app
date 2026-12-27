# WorkManager, which the ads SDK brings in, creates its Room database by
# reflection. The rule shipped with that Room version keeps the class only, and
# since AGP 9 that no longer keeps the constructor: without this, a release
# build crashes on launch.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
