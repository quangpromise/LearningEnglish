# Cac plugin Flutter (speech_to_text, flutter_tts, supabase_flutter...) da tu
# kem theo consumer proguard rules rieng trong file .aar cua ho, nen thuong
# khong can khai bao gi them o day. Neu sau nay gap crash chi xay ra o ban
# release (khong xay ra o debug), thu them "-keep class <ten class loi> { *; }"
# tuong ung truoc khi build lai.

# audio_service (dung boi just_audio_background) KHONG kem theo consumer
# proguard rules rieng - Service/Receiver cua no chi duoc tham chieu qua ten
# trong AndroidManifest.xml (Android goi qua reflection luc chay), khong co
# tham chieu truc tiep tu code Kotlin/Java nao trong app. Neu R8 xoa/doi ten
# cac class nay (minifyEnabled=true), foreground service khong bao gio bind
# duoc, khien JustAudioBackground.init() cho vo han va ca app dung yen mai o
# man hinh splash (da xay ra that tren may thuc voi bug nay) - giu nguyen
# toan bo cac class lien quan de tranh loi nay.
-keep class com.ryanheise.audioservice.** { *; }
-keep class androidx.media.** { *; }
-keep class android.support.v4.media.** { *; }

# Room (WorkManager dung noi bo: androidx.work.impl.WorkDatabase). Room tao
# lop "<Database>_Impl" bang reflection (Class.forName + constructor khong
# tham so). Tu AGP 9, R8 KHONG con tu giu constructor mac dinh khi chi co
# "-keep class X" (rule kem theo cua ban Room ma WorkManager keo ve khong ghi
# <init>), nen constructor cua WorkDatabase_Impl bi xoa -> app crash NGAY khi
# mo, truoc ca khi Flutter chay ("Failed to create an instance of
# androidx.work.impl.WorkDatabase" - do tren Sony 701SO, ban next-470; kiem
# bytecode: WorkDatabase_Impl khong con <init>). Giu ro constructor.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase_Impl { <init>(); }

# ML Kit Pose Detection (camera dem rep - GymTalk giai doan 5). Giu class
# model/JNI de R8 khong xoa khi build release (isMinifyEnabled = true).
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_** { *; }
-dontwarn com.google.mlkit.**
