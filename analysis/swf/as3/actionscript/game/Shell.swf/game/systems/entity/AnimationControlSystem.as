package game.systems.entity
{
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSlot;
   import game.components.entity.character.animation.RigAnimation;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.AnimationControlNode;
   import game.systems.GameSystem;
   import game.util.ClassUtils;
   
   public class AnimationControlSystem extends GameSystem
   {
      
      public function AnimationControlSystem()
      {
         super(AnimationControlNode,updateNode);
         super._defaultPriority = 47;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      private function updateNode(param1:AnimationControlNode, param2:Number) : void
      {
         var _loc7_:RigAnimation = null;
         var _loc3_:AnimationSlot = null;
         var _loc4_:AnimationControl = null;
         var _loc5_:int = 0;
         var _loc6_:AnimationSlot = param1.animSlot;
         if(!checkActive(param1))
         {
            if(_loc6_.priority == 0)
            {
               _loc7_ = param1.rigAnim;
               if(_loc7_.queue.length > 0)
               {
                  _loc7_.next = _loc7_.queue.shift();
               }
               else
               {
                  if(param1.fsmControl)
                  {
                     param1.fsmControl.active = true;
                     return;
                  }
                  if(_loc7_.previous)
                  {
                     _loc7_.next = ClassUtils.getClassByObject(_loc7_.previous);
                  }
                  else
                  {
                     param1.timeline.reset();
                     _loc7_.end = false;
                  }
               }
            }
            else if(_loc6_.active)
            {
               _loc4_ = param1.animControl;
               _loc5_ = 0;
               while(_loc5_ < _loc4_.numSlots)
               {
                  if(_loc5_ != _loc6_.priority)
                  {
                     _loc3_ = _loc4_.getSlotAt(_loc5_);
                     if(_loc3_.active)
                     {
                        _loc3_.reload = true;
                     }
                  }
                  _loc5_++;
               }
               _loc6_.active = false;
            }
         }
         else
         {
            param1.animSlot.active = true;
         }
      }
      
      private function checkActive(param1:AnimationControlNode) : Boolean
      {
         if(param1.rigAnim.current && !param1.rigAnim.end)
         {
            return true;
         }
         if(param1.rigAnim.next)
         {
            return true;
         }
         return false;
      }
   }
}

