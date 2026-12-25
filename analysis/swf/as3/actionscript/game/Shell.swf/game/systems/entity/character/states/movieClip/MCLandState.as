package game.systems.entity.character.states.movieClip
{
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.FrameData;
   import game.util.Utils;
   
   public class MCLandState extends MCState
   {
      
      public var landLabel:String = "land";
      
      public var spinLabel:String = "spin";
      
      public var landSpinLabel:String = "landSpin";
      
      public var swimLandLabel:String = "swimLand";
      
      public var swimLandSpinLabel:String = "swimLandSpin";
      
      private var _transitionTo:String = "";
      
      public function MCLandState()
      {
         super();
         super.type = "land";
      }
      
      override public function start() : void
      {
         var _loc1_:CharacterMotionControl = node.charMotionControl;
         if(node.platformCollider.isHit)
         {
            if(node.fsmControl.check("duck"))
            {
               node.fsmControl.setState("duck");
               return;
            }
            if(_loc1_.spinning)
            {
               if(!node.motionControl.moveToTarget)
               {
                  node.motion.friction.x = _loc1_.frictionStop;
               }
               this.setLabel(this.spinLabel);
               _loc1_.spinSpeed = _loc1_.spinLandRotation * Utils.getCharge(_loc1_.spinSpeed);
               _loc1_.spinEnd = true;
               super.updateStage = this.updateSpin;
            }
            else
            {
               if(!node.fsmControl.check("jump"))
               {
                  if(node.fsmControl.check("run"))
                  {
                     node.fsmControl.setState("run");
                     return;
                  }
                  if(node.fsmControl.check("walk"))
                  {
                     node.fsmControl.setState("walk");
                     return;
                  }
               }
               node.motion.friction.x = _loc1_.frictionStop;
               this.setLabel(this.landLabel);
               super.updateStage = this.updateAnimEnd;
            }
         }
         else if(node.fsmControl.check("swim"))
         {
            if(_loc1_.spinning)
            {
               this.setLabel(this.spinLabel);
               _loc1_.spinSpeed = _loc1_.spinLandRotation * Utils.getCharge(_loc1_.spinSpeed);
               _loc1_.spinEnd = true;
               super.updateStage = this.updateSpin;
            }
            else
            {
               this.setLabel(this.swimLandLabel);
               super.updateStage = this.updateAnimEnd;
            }
         }
         _loc1_.ignoreVelocityDirection = true;
         node.charMovement.state = "none";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(!node.platformCollider.isHit && !node.fsmControl.check("swim"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         super.updateStage(node);
      }
      
      private function updateAnimEnd(param1:MCStateNode) : void
      {
         var _loc2_:FrameData = null;
         param1.charMotionControl.animEnded = false;
         _loc2_ = param1.timeline.data.getPreviousLabel(param1.timeline.currentIndex);
         if(_loc2_)
         {
            if(_loc2_.label == this.swimLandLabel || _loc2_.label == this.swimLandSpinLabel)
            {
               param1.fsmControl.setState("swim");
               return;
            }
            param1.fsmControl.setState("stand");
            return;
         }
      }
      
      private function updateSpin(param1:MCStateNode) : void
      {
         if(param1.charMotionControl.spinStopped)
         {
            if(param1.platformCollider.isHit)
            {
               if(param1.motionControl.moveToTarget)
               {
                  if(param1.fsmControl.check("duck"))
                  {
                     param1.fsmControl.setState("duck");
                     return;
                  }
                  if(param1.fsmControl.check("run"))
                  {
                     param1.fsmControl.setState("run");
                     return;
                  }
                  if(param1.fsmControl.check("walk"))
                  {
                     param1.fsmControl.setState("walk");
                     return;
                  }
               }
               this.setLabel(this.landSpinLabel);
               super.updateStage = updateAnimEnd;
            }
            else if(param1.fsmControl.check("swim"))
            {
               this.setLabel(this.swimLandSpinLabel);
               super.updateStage = updateAnimEnd;
            }
         }
      }
   }
}

