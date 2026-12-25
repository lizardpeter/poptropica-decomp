package game.systems.entity
{
   import engine.components.Spatial;
   import game.components.entity.character.part.Joint;
   import game.data.animation.entity.PartAnimationData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.JointAnimationNode;
   import game.systems.GameSystem;
   
   public class JointAnimationSystem extends GameSystem
   {
      
      public function JointAnimationSystem()
      {
         super(JointAnimationNode,updateNode);
         super._defaultPriority = 6;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
         super.onlyApplyLastUpdateOnCatchup = true;
      }
      
      private function updateNode(param1:JointAnimationNode, param2:Number) : void
      {
         if(param1.timeline.frameAdvance && param1.joint.partAnimData)
         {
            if(!param1.joint.ignoreRig)
            {
               updateSpatial(param1);
            }
         }
      }
      
      private function updateSpatial(param1:JointAnimationNode) : void
      {
         var _loc4_:Spatial = param1.spatial;
         var _loc3_:Joint = param1.joint;
         var _loc5_:PartAnimationData = _loc3_.partAnimData;
         var _loc2_:int = param1.timeline.currentIndex;
         if(_loc2_ <= 0)
         {
            _loc4_.x = _loc5_.x;
            _loc4_.y = _loc5_.y;
            if(!_loc3_.ignoreRotation)
            {
               _loc4_.rotation = _loc5_.rotation;
            }
         }
         else
         {
            _loc4_.x = _loc5_.x + Number(_loc5_.kframes[_loc2_].x);
            _loc4_.y = _loc5_.y + Number(_loc5_.kframes[_loc2_].y);
            if(!_loc3_.ignoreRotation)
            {
               _loc4_.rotation = _loc5_.rotation + Number(_loc5_.kframes[_loc2_].rotation);
            }
         }
      }
   }
}

