package game.systems.entity.character.states.movieClip
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   
   public class MCSwimState extends MCState
   {
      
      public var swimLabel:String = "swim";
      
      public var swimTreadLabel:String = "swimTread";
      
      public function MCSwimState()
      {
         super();
         super.type = "swim";
      }
      
      override public function check() : Boolean
      {
         return node.waterCollider.isHit;
      }
      
      override public function start() : void
      {
         if(0.8 > node.waterCollider.densityHit)
         {
            node.fsmControl.setState("dive");
            return;
         }
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         node.charMovement.state = "ground";
         if(Math.abs(node.motion.velocity.x) >= node.charMotionControl.swimSpeed)
         {
            this.setLabel(this.swimLabel);
            super.updateStage = updateSwimming;
         }
         else
         {
            this.setLabel(this.swimTreadLabel);
            super.updateStage = updateTreading;
         }
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         var _loc3_:FSMControl = node.fsmControl;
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
               if(_loc3_.check("jump"))
               {
                  _loc3_.setState("jump");
                  return;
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
      
      public function updateSwimming() : void
      {
         if(node.waterCollider.surface)
         {
            if(Math.abs(node.motion.velocity.x) < node.charMotionControl.swimSpeed)
            {
               if(node.timeline.looped)
               {
                  this.setLabel(this.swimTreadLabel);
                  super.updateStage = updateTreading;
               }
            }
         }
      }
      
      public function updateTreading() : void
      {
         if(node.waterCollider.surface)
         {
            if(Math.abs(node.motion.velocity.x) >= node.charMotionControl.swimSpeed)
            {
               if(node.timeline.looped)
               {
                  this.setLabel(this.swimLabel);
                  super.updateStage = updateSwimming;
               }
            }
         }
         else if(node.timeline.looped)
         {
            this.setLabel(this.swimLabel);
            super.updateStage = updateSwimming;
         }
      }
      
      public function transitionToPlatform() : void
      {
         var _loc1_:Number = Math.abs(node.motion.velocity.x);
         if(_loc1_ >= node.charMotionControl.runSpeed)
         {
            node.fsmControl.setState("run");
         }
         else if(_loc1_ >= node.charMotionControl.walkSpeed)
         {
            node.fsmControl.setState("walk");
         }
         else
         {
            node.fsmControl.setState("stand");
         }
      }
   }
}

