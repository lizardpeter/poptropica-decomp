package game.scene.template.topDown.boatScene
{
   import engine.ShellApi;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import game.util.Utils;
   
   public class WaterWaveSystem extends GameSystem
   {
      
      private var _baseTime:Number = 0.016666666666666666;
      
      public function WaterWaveSystem()
      {
         super(WaterWaveNode,updateNode,nodeAdded);
         super._defaultPriority = 15;
      }
      
      private function updateNode(param1:WaterWaveNode, param2:Number) : void
      {
         var _loc4_:Number = Math.min(1,param2 / _baseTime);
         param1.wave.frame += param1.wave.step * _loc4_;
         param1.spatial.scaleY = param1.wave.baseScale * 0.5 + Math.sin(param1.wave.frame) * 0.5;
         var _loc3_:Number = 0.5 + 0.5 * Math.sin(param1.wave.frame);
         var _loc5_:Boolean = false;
         if(_loc3_ > param1.display.alpha)
         {
            _loc5_ = true;
         }
         param1.display.alpha = _loc3_;
         if(_loc5_)
         {
            if(!param1.wave.appearing)
            {
               param1.wave.appearing = true;
               setAtRandomLocationInViewport(param1.spatial,super.group.shellApi);
            }
         }
         else
         {
            param1.wave.appearing = false;
         }
      }
      
      private function nodeAdded(param1:WaterWaveNode) : void
      {
         setToInitialPosition(param1.spatial,param1.wave);
      }
      
      private function setToInitialPosition(param1:Spatial, param2:WaterWave) : void
      {
         setAtRandomLocationInViewport(param1,super.group.shellApi);
         param1.rotation = 45 + Utils.randNumInRange(-5,5);
         if(Math.random() < 0.5)
         {
            param1.scaleY *= -1;
         }
         param2.baseScale = param1.scaleX = param1.scaleY = Utils.randNumInRange(0.5,1);
         param2.frame = Math.random() * 6;
      }
      
      private function setAtRandomLocationInViewport(param1:Spatial, param2:ShellApi) : void
      {
         var _loc3_:Number = -param2.camera.x - param2.viewportWidth * 0.5;
         var _loc4_:Number = -param2.camera.y - param2.viewportHeight * 0.5;
         var _loc5_:Point = GeomUtils.getRandomPositionInside(_loc3_,_loc4_,_loc3_ + param2.viewportWidth,_loc4_ + param2.viewportHeight);
         param1.x = _loc5_.x;
         param1.y = _loc5_.y;
      }
   }
}

