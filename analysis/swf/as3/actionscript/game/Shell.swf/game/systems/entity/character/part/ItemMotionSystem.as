package game.systems.entity.character.part
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.character.part.ItemMotionNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class ItemMotionSystem extends GameSystem
   {
      
      public function ItemMotionSystem()
      {
         super(ItemMotionNode,updateNode);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
         super.onlyApplyLastUpdateOnCatchup = true;
      }
      
      private function updateNode(param1:ItemMotionNode, param2:Number) : void
      {
         if(param1.itemMotion.state == "shoulder")
         {
            rotateToShouder(param1);
         }
         else if(param1.itemMotion.state == "spin")
         {
            spinItem(param1);
         }
      }
      
      private function rotateToShouder(param1:ItemMotionNode) : void
      {
         var _loc3_:Point = null;
         var _loc4_:Number = NaN;
         var _loc2_:Entity = param1.itemMotion.isFront ? param1.rig.getJoint("arm1") : param1.rig.getJoint("arm2");
         if(_loc2_)
         {
            _loc3_ = EntityUtils.getPosition(_loc2_);
            _loc4_ = GeomUtils.degreesBetween(param1.spatial.x,param1.spatial.y,_loc3_.x,_loc3_.y);
            param1.spatial.rotation = _loc4_ + 270;
         }
      }
      
      private function spinItem(param1:ItemMotionNode) : void
      {
         var _loc2_:Spatial = param1.spatial;
         if(param1.itemMotion.isSpinForward)
         {
            _loc2_.rotation -= param1.itemMotion.spinSpeed;
            if(param1.itemMotion.spinCount > 0)
            {
               if(_loc2_.rotation <= -180)
               {
                  param1.itemMotion.spinCount--;
               }
            }
         }
         else
         {
            _loc2_.rotation += param1.itemMotion.spinSpeed;
            if(param1.itemMotion.spinCount > 0)
            {
               if(_loc2_.rotation >= 180)
               {
                  param1.itemMotion.spinCount--;
               }
            }
         }
         if(param1.itemMotion.spinCount == 0)
         {
            if(Math.abs(_loc2_.rotation % 360) < Math.abs(param1.itemMotion.spinSpeed) * 1.5)
            {
               param1.itemMotion.state = "shoulder";
            }
         }
      }
   }
}

