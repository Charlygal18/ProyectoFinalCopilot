# This is a configuration file for R8, a new code shrinking and obfuscation tool.
# To enable R8 for this project, uncomment the following line in the
# build.gradle file used to build the application.
#
# android {
#     ...
#     buildTypes {
#         release {
#             minifyEnabled true
#             proguardFiles getDefaultProguardFile("proguard-android.txt"), "proguard-rules.pro"
#         }
#     }
# }

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile
