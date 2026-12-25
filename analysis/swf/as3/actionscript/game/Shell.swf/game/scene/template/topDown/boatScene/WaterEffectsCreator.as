package game.scene.template.topDown.boatScene
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import game.util.EntityUtils;
   
   public class WaterEffectsCreator
   {
      
      public function WaterEffectsCreator()
      {
         super();
      }
      
      public function createWave(param1:String, param2:Scene, param3:DisplayObjectContainer) : Entity
      {
         var _loc4_:Entity = new Entity();
         _loc4_.add(new Spatial());
         _loc4_.add(new WaterWave(0.025));
         EntityUtils.loadAndSetToDisplay(param3,param1,_loc4_,param2);
         param2.addEntity(_loc4_);
         return _loc4_;
      }
      
      public function createWaves(param1:String, param2:Scene, param3:DisplayObjectContainer, param4:int) : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param4)
         {
            createWave(param1,param2,param3);
            _loc5_++;
         }
      }
      
      public function addWake(param1:Entity, param2:DisplayObjectContainer, param3:String, param4:Number = 1, param5:Number = 1) : Entity
      {
         var _loc6_:BoatWake = new BoatWake(param2,param3);
         _loc6_.rippleScaleX = param4;
         _loc6_.rippleScaleY = param5;
         param1.add(_loc6_);
         return param1;
      }
   }
}

