package com.poptropica.interfaces
{
   import flash.net.URLVariables;
   
   public interface IThirdPartyTracker
   {
      
      function track(param1:URLVariables) : void;
      
      function trackPageView(param1:String, param2:String) : void;
      
      function trackPageview(param1:URLVariables) : void;
   }
}

