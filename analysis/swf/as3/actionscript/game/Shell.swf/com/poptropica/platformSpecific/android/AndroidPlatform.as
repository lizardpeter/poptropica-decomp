package com.poptropica.platformSpecific.android
{
   import com.poptropica.AppConfig;
   import com.poptropica.interfaces.INativeAppMethods;
   import com.poptropica.interfaces.INativeFileMethods;
   import com.poptropica.interfaces.INetworkMonitor;
   import com.poptropica.interfaces.IProductStore;
   import com.poptropica.interfaces.IThirdPartyTracker;
   import com.poptropica.platformSpecific.GoogleAnalyticsTracker;
   import com.poptropica.platformSpecific.Platform;
   import com.poptropica.platformSpecific.mobile.IDeviceCheck;
   import com.poptropica.platformSpecific.mobile.android.AndroidDeviceCheck;
   import com.poptropica.platformSpecific.mobile.android.AndroidNetworkMonitor;
   import com.poptropica.platformSpecific.nativeClasses.NativeAppMethods;
   import com.poptropica.platformSpecific.nativeClasses.NativeFileMethods;
   import org.assetloader.core.ILoader;
   import org.assetloader.loaders.AndroidSWFLoader;
   import org.assetloader.loaders.SWFLoader;
   
   public class AndroidPlatform extends Platform
   {
      
      public function AndroidPlatform()
      {
         super();
         _classes[INativeFileMethods] = NativeFileMethods;
         _classes[INativeAppMethods] = NativeAppMethods;
         _classes[ILoader] = AppConfig.ignoreDLC ? SWFLoader : AndroidSWFLoader;
         _classes[IThirdPartyTracker] = GoogleAnalyticsTracker;
         _classes[IProductStore] = AndroidProductStore;
         _classes[INetworkMonitor] = AndroidNetworkMonitor;
         _classes[IDeviceCheck] = AndroidDeviceCheck;
         trace(this,"android");
      }
   }
}

