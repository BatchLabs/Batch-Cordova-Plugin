# Batch Cordova plugin rules.
# CordovaPluginManager instantiates the plugin class by the name declared in config.xml,
# so R8 must keep it under its original name with its no-arg constructor.
# The push receiver and service are declared in the manifest and kept by the AAPT rules.
-keep class com.batch.cordova.android.BatchCordovaPlugin {
    <init>();
}
