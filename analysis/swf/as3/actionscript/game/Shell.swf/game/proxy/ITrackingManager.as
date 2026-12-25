package game.proxy
{
   import flash.net.URLVariables;
   
   public interface ITrackingManager
   {
      
      function track(param1:String, param2:String = null, param3:String = null, param4:String = null, param5:String = null, param6:String = null, param7:String = null, param8:String = null, param9:String = null, param10:String = null, param11:Number = NaN, param12:String = null, param13:URLVariables = null) : void;
      
      function trackPageView(param1:String, param2:String) : void;
   }
}

