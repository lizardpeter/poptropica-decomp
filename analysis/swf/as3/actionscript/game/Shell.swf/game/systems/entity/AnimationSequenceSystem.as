package game.systems.entity
{
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSequencer;
   import game.data.animation.AnimationData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.AnimationSequenceNode;
   import game.systems.GameSystem;
   import game.util.ClassUtils;
   
   public class AnimationSequenceSystem extends GameSystem
   {
      
      public function AnimationSequenceSystem()
      {
         super(AnimationSequenceNode,updateNode);
         super._defaultPriority = 36;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      private function updateNode(param1:AnimationSequenceNode, param2:Number) : void
      {
         var _loc3_:AnimationSequencer = param1.animSequencer;
         if(_loc3_.active)
         {
            if(_loc3_.start)
            {
               _loc3_.index = -1;
               setNextAnim(param1);
               _loc3_.start = false;
            }
            else if(param1.rigAnim.end && param1.rigAnim.next == null)
            {
               if(param1.animSlot.priority == 0)
               {
                  if(param1.fsmControl)
                  {
                     if(param1.fsmControl.active)
                     {
                        if(param1.rigAnim.duration == 0)
                        {
                           setNextAnim(param1);
                        }
                        return;
                     }
                  }
               }
               setNextAnim(param1);
            }
         }
      }
      
      private function setNextAnim(param1:AnimationSequenceNode) : void
      {
         if(param1.animSequencer.interrupt)
         {
            param1.animSequencer.interrupt = false;
            return;
         }
         var _loc4_:AnimationSequencer = param1.animSequencer;
         var _loc3_:AnimationControl = param1.animControl;
         var _loc2_:AnimationData = getNextAnimData(param1);
         if(_loc2_)
         {
            if(_loc2_.animClass)
            {
               if(param1.animSlot.priority == 0)
               {
                  if(param1.fsmControl)
                  {
                     param1.fsmControl.active = false;
                  }
                  if(param1.charMovement)
                  {
                     param1.charMovement.active = false;
                  }
               }
               if(_loc2_.animClass == ClassUtils.getClassByObject(param1.rigAnim.current))
               {
                  param1.timeline.nextIndex = 0;
                  param1.timeline.playing = true;
                  param1.rigAnim.end = false;
               }
               else
               {
                  param1.rigAnim.next = _loc2_.animClass;
               }
            }
         }
         param1.rigAnim.duration = getDuration(_loc2_);
      }
      
      private function getNextAnimData(param1:AnimationSequenceNode) : AnimationData
      {
         var _loc2_:AnimationSequencer = param1.animSequencer;
         if(!_loc2_.currentSequence)
         {
            param1.animSequencer.currentSequence = param1.animSequencer.defaultSequence;
         }
         if(_loc2_.currentSequence.sequence.length == 0)
         {
            return null;
         }
         if(_loc2_.currentSequence.random)
         {
            if(_loc2_.currentSequence.sequence.length > 1)
            {
               _loc2_.index = Math.floor(Math.random() * _loc2_.currentSequence.sequence.length);
            }
            else
            {
               _loc2_.index = 0;
            }
         }
         else
         {
            _loc2_.index++;
            if(_loc2_.index >= _loc2_.currentSequence.sequence.length)
            {
               if(!_loc2_.currentSequence.loop)
               {
                  if(_loc2_.currentSequence != _loc2_.defaultSequence && _loc2_.defaultSequence)
                  {
                     _loc2_.currentSequence = _loc2_.defaultSequence;
                     _loc2_.index = -1;
                     return getNextAnimData(param1);
                  }
                  return null;
               }
               _loc2_.index = 0;
            }
         }
         return _loc2_.currentSequence.getAnimDataAt(_loc2_.index);
      }
      
      private function getDuration(param1:AnimationData) : int
      {
         if(param1)
         {
            if(param1.duration > 0)
            {
               return param1.duration;
            }
         }
         return 0;
      }
   }
}

