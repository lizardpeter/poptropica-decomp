package game.systems.entity.character.states.touch
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.systems.entity.character.states.SwimState;
   
   public class SwimState extends game.systems.entity.character.states.SwimState
   {
      
      private var _clickCounter:Number = 0;
      
      public function SwimState()
      {
         super();
      }
      
      override public function start() : void
      {
         _clickCounter = 0;
         super.start();
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         var _loc3_:FSMControl = node.fsmControl;
         _loc2_.waitingForRelease = false;
         if(_loc3_.check("hurt"))
         {
            _loc3_.setState("hurt");
            return;
         }
         if(!node.waterCollider.isHit)
         {
            if(node.platformCollider.isHit)
            {
               transitionToPlatform();
               return;
            }
            if(!node.wallCollider.isHit)
            {
               _loc3_.setState("fall");
               return;
            }
         }
         else
         {
            if(node.waterCollider.surface)
            {
               if(node.platformCollider.isHit)
               {
                  transitionToPlatform();
                  return;
               }
               if(node.motionControl.moveToTarget)
               {
                  if(node.motionControl.forceTarget)
                  {
                     if(_loc3_.check("jump"))
                     {
                        _loc3_.setState("jump");
                        return;
                     }
                  }
                  else
                  {
                     _clickCounter += param1;
                     _loc2_.waitingForRelease = true;
                     if(_clickCounter >= 0.15)
                     {
                        node.charMotionControl.waitingForRelease = false;
                        if(node.fsmControl.check("jump"))
                        {
                           node.fsmControl.setState("jump");
                           return;
                        }
                     }
                  }
               }
               else if(_clickCounter > 0 && _clickCounter < 0.15)
               {
                  _clickCounter = 0;
                  if(node.fsmControl.check("jump"))
                  {
                     node.charMotionControl.jumpTargetTrigger = true;
                     node.fsmControl.setState("jump");
                     return;
                  }
               }
            }
            if(!node.waterCollider.float)
            {
               _loc3_.setState("dive");
               return;
            }
            super.updateStage();
         }
      }
   }
}

