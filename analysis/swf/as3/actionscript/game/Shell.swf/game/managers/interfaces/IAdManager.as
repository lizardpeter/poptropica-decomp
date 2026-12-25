package game.managers.interfaces
{
   import engine.group.Scene;
   import game.data.ads.AdData;
   
   public interface IAdManager
   {
      
      function prepSceneForAds(param1:Scene) : void;
      
      function checkAdScene(param1:Scene, param2:Function) : Boolean;
      
      function convertSceneType(param1:String) : String;
      
      function getAdData(param1:String, param2:Boolean = false, param3:Boolean = false, param4:String = null) : AdData;
      
      function track(param1:String, param2:String, param3:String = null, param4:String = null, param5:String = null, param6:Number = NaN, param7:String = null) : void;
      
      function get mainStreetType() : String;
      
      function sendTrackingPixels(param1:String) : void;
      
      function visitSponsor(param1:String, param2:Boolean = false) : void;
   }
}

