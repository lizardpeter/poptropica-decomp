package game.data.scene
{
   import engine.ShellApi;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.util.DataUtils;
   
   public class SceneParser
   {
      
      public function SceneParser()
      {
         super();
      }
      
      public function parse(param1:XML, param2:ShellApi = null) : SceneData
      {
         var _loc3_:SceneData = new SceneData();
         var _loc4_:CameraLayerParser = new CameraLayerParser();
         if(param1.hasOwnProperty("cameraLimits"))
         {
            _loc3_.cameraLimits = new Rectangle();
            _loc3_.cameraLimits.left = DataUtils.getNumber(param1.cameraLimits.left);
            _loc3_.cameraLimits.right = DataUtils.getNumber(param1.cameraLimits.right);
            _loc3_.cameraLimits.top = DataUtils.getNumber(param1.cameraLimits.top);
            _loc3_.cameraLimits.bottom = DataUtils.getNumber(param1.cameraLimits.bottom);
         }
         if(param1.hasOwnProperty("bounds"))
         {
            _loc3_.bounds = new Rectangle();
            _loc3_.bounds.left = DataUtils.getNumber(param1.bounds.left);
            _loc3_.bounds.right = DataUtils.getNumber(param1.bounds.right);
            _loc3_.bounds.top = DataUtils.getNumber(param1.bounds.top);
            _loc3_.bounds.bottom = DataUtils.getNumber(param1.bounds.bottom);
         }
         _loc3_.assets = DataUtils.getArray(param1.assets);
         _loc3_.data = DataUtils.getArray(param1.data);
         _loc3_.absoluteFilePaths = DataUtils.getArray(param1.absoluteFilePaths);
         _loc3_.prependTypePath = DataUtils.useBoolean(param1.absoluteFilePaths.attribute("prependTypePath"),true);
         _loc3_.saveLocation = DataUtils.useBoolean(param1.saveLocation,true);
         if(param1.hasOwnProperty("layers"))
         {
            _loc3_.layers = _loc4_.parse(param1.layers,_loc3_.assets,_loc3_.absoluteFilePaths);
         }
         if(param1.hasOwnProperty("player"))
         {
            _loc3_.hasPlayer = true;
            if(XML(param1.player).hasOwnProperty("defaultPosition"))
            {
               _loc3_.startPosition = new Point(DataUtils.getNumber(param1.player.defaultPosition.x),DataUtils.getNumber(param1.player.defaultPosition.y));
            }
            if(XML(param1.player).hasOwnProperty("defaultDirection"))
            {
               _loc3_.startDirection = DataUtils.getString(param1.player.defaultDirection);
            }
            if(XML(param1.player).hasOwnProperty("scale"))
            {
               _loc3_.playerScale = DataUtils.getNumber(param1.player.scale);
            }
         }
         else
         {
            _loc3_.hasPlayer = false;
         }
         if(param1.hasOwnProperty("sceneType"))
         {
            _loc3_.sceneType = DataUtils.getString(param1.sceneType);
            if(param2 && param2.adManager)
            {
               _loc3_.sceneType = param2.adManager.convertSceneType(_loc3_.sceneType);
            }
         }
         if(param1.hasOwnProperty("noCharacters"))
         {
            _loc3_.noCharacters = DataUtils.getBoolean(param1.noCharacters);
         }
         if(param1.hasOwnProperty("act"))
         {
            _loc3_.actId = "act" + DataUtils.getString(param1.act);
         }
         if(param1.hasOwnProperty("suppressFollower"))
         {
            _loc3_.suppressFollower = DataUtils.getBoolean(param1.suppressFollower);
         }
         return _loc3_;
      }
   }
}

