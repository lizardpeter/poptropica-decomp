package game.components.entity.character.part
{
   import ash.core.Entity;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.character.part.RotateToJointNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class RotateToJointSystem extends GameSystem
   {
      
      public function RotateToJointSystem()
      {
         super(RotateToJointNode,updateNode);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
         super.onlyApplyLastUpdateOnCatchup = true;
      }
      
      private function updateNode(param1:RotateToJointNode, param2:Number) : void
      {
         var _loc3_:Point = null;
         var _loc6_:Number = NaN;
         var _loc4_:Entity = param1.rotateToJoint.isFront ? param1.rig.getJoint("foot1") : param1.rig.getJoint("foot2");
         var _loc5_:MovieClip = param1.rotateToJoint.instanceData.getInstanceFrom(param1.display.displayObject) as MovieClip;
         if(_loc4_ && _loc5_)
         {
            _loc3_ = EntityUtils.getPosition(_loc4_);
            _loc6_ = GeomUtils.degreesBetween(param1.spatial.x,param1.spatial.y,_loc3_.x,_loc3_.y);
            _loc5_.rotation = _loc6_ + 105;
         }
      }
   }
}

