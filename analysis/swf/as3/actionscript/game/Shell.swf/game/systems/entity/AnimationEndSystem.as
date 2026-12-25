package game.systems.entity
{
   import game.components.entity.character.animation.RigAnimation;
   import game.data.animation.entity.RigAnimationData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.AnimationEndNode;
   import game.systems.GameSystem;
   
   public class AnimationEndSystem extends GameSystem
   {
      
      public function AnimationEndSystem()
      {
         super(AnimationEndNode,updateNode);
         super._defaultPriority = 25;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      private function updateNode(param1:AnimationEndNode, param2:Number) : void
      {
         var _loc3_:RigAnimation = param1.rigAnim;
         if(_loc3_.current)
         {
            if(_loc3_.next == null)
            {
               if(!_loc3_.manualEnd)
               {
                  checkLastFrame(param1);
                  updateDuration(param1);
               }
               else
               {
                  _loc3_.end = true;
                  _loc3_.duration = 0;
                  _loc3_.manualEnd = false;
               }
            }
         }
      }
      
      private function checkLastFrame(param1:AnimationEndNode) : void
      {
         var _loc3_:RigAnimation = param1.rigAnim;
         var _loc2_:RigAnimationData = _loc3_.current.data;
         if(!_loc2_.noEnd && !_loc3_.loop)
         {
            if(param1.timeline.currentIndex == _loc2_.duration - 1 && !param1.timeline.playing)
            {
               _loc3_.end = true;
               _loc3_.duration = 0;
            }
         }
      }
      
      private function updateDuration(param1:AnimationEndNode) : void
      {
         var _loc2_:RigAnimation = param1.rigAnim;
         if(_loc2_.duration > 0)
         {
            if(param1.timeline.frameAdvance)
            {
               _loc2_.duration--;
               if(_loc2_.duration <= 0)
               {
                  _loc2_.duration = 0;
                  _loc2_.end = true;
               }
            }
         }
      }
   }
}

