package com.poptropica.platformSpecific.ios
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
   import com.poptropica.platformSpecific.mobile.ios.IosDeviceCheck;
   import com.poptropica.platformSpecific.mobile.ios.IosNetworkMonitor;
   import com.poptropica.platformSpecific.nativeClasses.NativeAppMethods;
   import com.poptropica.platformSpecific.nativeClasses.NativeFileMethods;
   import org.assetloader.core.ILoader;
   import org.assetloader.loaders.IosSWFLoader;
   import org.assetloader.loaders.SWFLoader;
   
   public class IosPlatform extends Platform
   {
      
      public function IosPlatform()
      {
         super();
         _classes[INativeFileMethods] = NativeFileMethods;
         _classes[INativeAppMethods] = NativeAppMethods;
         _classes[ILoader] = AppConfig.ignoreDLC ? SWFLoader : IosSWFLoader;
         _classes[IThirdPartyTracker] = GoogleAnalyticsTracker;
         _classes[IProductStore] = IosProductStore;
         _classes[INetworkMonitor] = IosNetworkMonitor;
         _classes[IDeviceCheck] = IosDeviceCheck;
         trace(this,"ios");
      }
   }
}

