package com.poptropica.platformSpecific.android
{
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
   import org.assetloader.loaders.SWFLoader;
   
   public class AmazonPlatform extends Platform
   {
      
      public function AmazonPlatform()
      {
         super();
         _classes[INativeFileMethods] = NativeFileMethods;
         _classes[INativeAppMethods] = NativeAppMethods;
         _classes[ILoader] = SWFLoader;
         _classes[IThirdPartyTracker] = GoogleAnalyticsTracker;
         _classes[INetworkMonitor] = AndroidNetworkMonitor;
         _classes[IProductStore] = AmazonProductStore;
         _classes[IDeviceCheck] = AndroidDeviceCheck;
         trace(this,"amazon");
      }
   }
}

