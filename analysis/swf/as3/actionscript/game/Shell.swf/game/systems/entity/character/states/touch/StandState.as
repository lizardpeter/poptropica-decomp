package game.systems.entity.character.states.touch
{
   import game.components.entity.character.CharacterMotionControl;
   import game.systems.entity.character.states.StandState;
   
   public class StandState extends game.systems.entity.character.states.StandState
   {
      
      private var _clickCounter:Number = 0;
      
      public function StandState()
      {
         super();
      }
      
      override public function start() : void
      {
         super.start();
         node.charMovement.state = "none";
         _clickCounter = 0;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         _loc2_.waitingForRelease = false;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.fsmControl.check("fall"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         if(node.motionControl.moveToTarget)
         {
            if(node.motionControl.forceTarget)
            {
               if(node.fsmControl.check("jump"))
               {
                  node.fsmControl.setState("jump");
                  return;
               }
               if(node.fsmControl.check("duck"))
               {
                  node.fsmControl.setState("duck");
                  return;
               }
               if(node.fsmControl.check("push"))
               {
                  node.fsmControl.setState("push");
                  return;
               }
               if(node.fsmControl.check("walk"))
               {
                  node.fsmControl.setState("walk");
                  return;
               }
               node.charMovement.state = "ground";
            }
            else
            {
               _clickCounter += param1;
               _loc2_.waitingForRelease = true;
               node.charMovement.state = "none";
               if(_clickCounter >= 0.15)
               {
                  node.charMotionControl.waitingForRelease = false;
                  if(node.fsmControl.check("jump"))
                  {
                     node.motion.zeroMotion("x");
                     node.fsmControl.setState("jump");
                     return;
                  }
                  if(node.fsmControl.check("duck"))
                  {
                     node.fsmControl.setState("duck");
                     return;
                  }
                  if(node.fsmControl.check("push"))
                  {
                     node.fsmControl.setState("push");
                     return;
                  }
                  if(node.fsmControl.check("walk"))
                  {
                     node.fsmControl.setState("walk");
                     return;
                  }
                  node.charMovement.state = "ground";
               }
            }
         }
         else if(_clickCounter > 0 && _clickCounter < 0.15)
         {
            _clickCounter = 0;
            if(!node.motionControl.inputActive && !checkJumpTargetDeadzone())
            {
               if(node.fsmControl.hasType("jump"))
               {
                  node.motion.zeroMotion("x");
                  node.charMotionControl.jumpTargetTrigger = true;
                  node.fsmControl.setState("jump");
                  return;
               }
            }
            else
            {
               node.charMovement.state = "ground";
            }
         }
         else
         {
            node.charMovement.state = "ground_friction";
         }
      }
      
      private function checkJumpTargetDeadzone() : Boolean
      {
         if(Math.abs(node.motionTarget.targetDeltaX) < node.charMotionControl.inputDeadzoneX * 4)
         {
            if(-node.motionTarget.targetDeltaY < -node.edge.rectangle.top / 2 && node.motionTarget.targetDeltaY < node.edge.rectangle.bottom * 2)
            {
               return true;
            }
         }
         return false;
      }
   }
}

