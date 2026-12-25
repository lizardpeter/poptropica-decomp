package com.poptropica.platformSpecific
{
   import com.milkmangames.nativeextensions.GAnalytics;
   import com.poptropica.interfaces.IThirdPartyTracker;
   import de.slashslash.util.Cookie;
   import flash.desktop.NativeApplication;
   import flash.external.ExternalInterface;
   import flash.net.URLVariables;
   import game.util.PlatformUtils;
   
   public class GoogleAnalyticsTracker implements IThirdPartyTracker
   {
      
      private static const GA_TRACKING_ID:String = "UA-350786-20";
      
      public static var GAData:Object = {};
      
      public function GoogleAnalyticsTracker()
      {
         super();
         if(GAnalytics.isSupported())
         {
            GAnalytics.create("UA-350786-20");
            snatchApacheCookie();
         }
         else
         {
            trace("GoogleAnalyticsTracker is not supported");
         }
      }
      
      private function snatchApacheCookie() : String
      {
         return snatchCookie("Apache");
      }
      
      private function snatchCookie(cookieName:String) : String
      {
         var cookieValue:String = null;
         if(ExternalInterface.available)
         {
            GAData.apacheCookie = cookieValue = new Cookie(cookieName).value;
         }
         return cookieValue;
      }
      
      public function track(vars:URLVariables) : void
      {
         if(!GAnalytics.isSupported())
         {
            return;
         }
         if(vars.hasOwnProperty("dimensions"))
         {
            GAnalytics.analytics.defaultTracker.trackEvent(vars.cluster,vars.event,vars.choice,NaN,vars.dimensions);
         }
         else
         {
            GAnalytics.analytics.defaultTracker.trackEvent(vars.cluster,vars.event,vars.choice);
         }
      }
      
      public function trackPageView(island:String, scene:String) : void
      {
         if(!GAnalytics.isSupported())
         {
            return;
         }
         var dimensions:Object = {};
         ensureCD1(dimensions);
         GAnalytics.analytics.defaultTracker.trackScreenView("/island/" + island + "/" + scene,dimensions);
      }
      
      public function trackPageview(vars:URLVariables) : void
      {
         if(!GAnalytics.isSupported())
         {
            return;
         }
         var url:String = "/island/" + vars.island + "/" + vars.scene;
         var dimensions:Object = vars.dimensions ? vars.dimensions : {};
         ensureCD1(dimensions);
         GAnalytics.analytics.defaultTracker.trackScreenView(url,dimensions);
      }
      
      private function ensureCD1(o:Object) : void
      {
         if(!o.hasOwnProperty("&cd1"))
         {
            if(PlatformUtils.inBrowser)
            {
               if(!GAData.hasOwnProperty("apacheCookie"))
               {
                  snatchApacheCookie();
               }
            }
            else
            {
               o["&cd1"] = NativeApplication.nativeApplication.applicationID;
            }
         }
      }
   }
}

