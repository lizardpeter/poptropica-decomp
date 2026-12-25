package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import engine.components.Spatial;
   import engine.group.Scene;
   import game.data.PlayerLocation;
   import game.managers.ProfileManager;
   import game.util.ClassUtils;
   import game.util.ProxyUtils;
   
   public class StoreCurrentScene extends CommandStep
   {
      
      private var _shellApi:ShellApi;
      
      public function StoreCurrentScene(param1:ShellApi)
      {
         super();
         _shellApi = param1;
      }
      
      override public function execute() : void
      {
         var _loc1_:String = null;
         var _loc3_:ProfileManager = null;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:String = null;
         var _loc6_:Spatial = null;
         var _loc7_:Scene = _shellApi.sceneManager.currentScene;
         var _loc5_:Boolean = true;
         if(_shellApi.islandEvents)
         {
            _loc5_ = _shellApi.islandEvents.canSaveIslandLocation;
         }
         if(_loc5_ && _loc7_.sceneData != null && _loc7_.sceneData.saveLocation)
         {
            _loc1_ = ProxyUtils.getIslandFromScene(_loc7_);
            _loc3_ = _shellApi.profileManager;
            _loc2_ = NaN;
            _loc4_ = NaN;
            _loc8_ = "R";
            if(_shellApi.player)
            {
               _loc6_ = _shellApi.player.get(Spatial);
               if(_loc6_)
               {
                  _loc2_ = _loc6_.x;
                  _loc4_ = _loc6_.y;
                  _loc8_ = _loc6_.scaleX > 0 ? "L" : "R";
               }
            }
            trace("Not only are you on",_loc1_,"at",ClassUtils.getNameByObject(_loc7_),"you are at",_loc2_ + "," + _loc4_,_loc8_);
            _loc3_.active.lastScene[_loc1_] = PlayerLocation.instanceFromInitializer({
               "type":2,
               "island":_loc1_,
               "scene":ClassUtils.getNameByObject(_loc7_),
               "locX":_loc2_,
               "locY":_loc4_,
               "direction":_loc8_
            });
            _shellApi.profileManager.save();
         }
         super.complete();
      }
   }
}

