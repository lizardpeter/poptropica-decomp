package com.poptropica.platformSpecific.browser
{
   import com.poptropica.interfaces.IThirdPartyTracker;
   import com.quantcast.as3cs.Quantcast;
   import engine.ShellApi;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.Utils;
   
   public class BrowserThirdPartyTracker implements IThirdPartyTracker
   {
      
      public static const QUANTCAST_PUBLISHER_ID:String = "p-a1M28uhZAfCFw";
      
      public static const QUANTCAST_VIDEO_ID:String = "Poptropica";
      
      public static const GA_HIT_TYPE_EVENT:String = "event";
      
      public static const GA_HIT_TYPE_PAGEVIEW:String = "pageview";
      
      [Inject]
      public var shellApi:ShellApi;
      
      private const GOOGLE_ANALYTICS_ACCOUNT:String = "UA-350786-6";
      
      private var _quantcastTracker:Quantcast;
      
      private var _googleAnalyticsDebugMode:Boolean = false;
      
      public function BrowserThirdPartyTracker(param1:DisplayObjectContainer = null)
      {
         super();
         var _loc2_:String = PlatformUtils.inBrowser ? "window.pageTracker" : "UA-350786-6";
         var _loc3_:String = PlatformUtils.inBrowser ? "Bridge" : "AS3";
         _quantcastTracker = new Quantcast({
            "publisherID":"p-a1M28uhZAfCFw",
            "videoID":"Poptropica"
         },param1 as Sprite);
      }
      
      public function track(param1:URLVariables) : void
      {
         var _loc9_:String = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc3_:Array = null;
         var _loc6_:Array = ["arab1","arab2","carnival","carrot","con1","con2","deepDive1","deepDive2","deepDive3","ghd","lands","mocktropica","myth","poptropolis","shrink","survival1","survival2","survival3","survival4","survival5","testIsland","time","videoAd","virusHunter","world1"];
         var _loc2_:Boolean = _loc6_.indexOf(param1.cluster) > -1;
         if(_loc2_)
         {
            trace("BrowserThirdPartyTracker will NOT track because",param1.cluster,"was found in",_loc6_);
            return;
         }
         var _loc8_:Array = ["NetworkUptimePercentage","AverageSceneFrameRate","TimeSpentInScene","UncaughtErrorThrown"];
         _loc2_ = _loc8_.indexOf(param1.event) > -1;
         if(_loc2_)
         {
            return;
         }
         if(ExternalInterface.available)
         {
            _loc9_ = DataUtils.useString(param1.cluster,null);
            _loc7_ = DataUtils.useString(param1.event,null);
            _loc4_ = DataUtils.useString(param1.choice,null);
            _loc5_ = DataUtils.useString(param1.subchoice,null);
            _loc3_ = ["GATrackEvent",_loc9_,_loc7_,_loc4_,_loc5_,param1.dimensions];
            ExternalInterface.call.apply(ExternalInterface,_loc3_);
         }
      }
      
      public function trackPageView(param1:String, param2:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = "/island/" + param1 + "/" + param2;
         if(ExternalInterface.available)
         {
            ExternalInterface.call("ga","send","pageview",_loc4_);
         }
         _quantcastTracker.played({"videoID":"/island/" + param1 + "/" + param2});
         if(ExternalInterface.available)
         {
            ExternalInterface.call("sendToComScoreBeacon");
         }
         try
         {
            _loc3_ = "?x=" + Utils.randInRange(1,99999);
            new URLLoader(new URLRequest(shellApi.fileManager.contentPrefix + "pageview.xml" + _loc3_));
         }
         catch(e:Error)
         {
            trace("Error :: BrowserThirdPartyTracker : ignoring error loading pageview.xml:",e.message);
         }
      }
      
      public function trackPageview(param1:URLVariables) : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = null;
         if(ExternalInterface.available)
         {
            _loc3_ = "/island/" + param1.island + "/" + param1.scene;
            _loc2_ = ["GATrackPageView",_loc3_];
            if(param1.hasOwnProperty("dimensions"))
            {
               trace("YAYview");
               _loc2_.push(param1.dimensions["&cd26"]);
               _loc2_.push(param1.dimensions["&cd27"]);
               _loc2_.push(param1.dimensions["&cd28"]);
            }
            ExternalInterface.call.apply(ExternalInterface,_loc2_);
         }
      }
      
      public function translateDomain(param1:String) : void
      {
      }
   }
}

