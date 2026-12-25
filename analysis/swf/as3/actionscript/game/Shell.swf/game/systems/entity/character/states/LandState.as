package game.systems.entity.character.states
{
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Land;
   import game.data.animation.entity.character.LandSpin;
   import game.data.animation.entity.character.Spin;
   import game.data.animation.entity.character.SwimLand;
   import game.data.animation.entity.character.SwimLandSpin;
   import game.nodes.entity.character.CharacterStateNode;
   import game.util.ClassUtils;
   import game.util.Utils;
   
   public class LandState extends CharacterState
   {
      
      private var _transitionTo:String = "";
      
      public function LandState()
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
               super.setAnim(Spin);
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
               setAnim(Land,true);
               super.updateStage = this.updateAnimEnd;
            }
         }
         else if(node.fsmControl.check("swim"))
         {
            if(_loc1_.spinning)
            {
               setAnim(Spin);
               _loc1_.spinSpeed = _loc1_.spinLandRotation * Utils.getCharge(_loc1_.spinSpeed);
               _loc1_.spinEnd = true;
               super.updateStage = this.updateSpin;
            }
            else
            {
               setAnim(SwimLand,true);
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
      
      private function updateAnimEnd(param1:CharacterStateNode) : void
      {
         var _loc2_:Class = null;
         if(param1.charMotionControl.animEnded)
         {
            param1.charMotionControl.animEnded = false;
            _loc2_ = ClassUtils.getClassByObject(param1.primary.current);
            if(_loc2_ == Land || _loc2_ == LandSpin)
            {
               param1.fsmControl.setState("stand");
               return;
            }
            if(_loc2_ == SwimLand || _loc2_ == SwimLandSpin)
            {
               param1.fsmControl.setState("swim");
               return;
            }
         }
      }
      
      private function updateSpin(param1:CharacterStateNode) : void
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
               super.setAnim(LandSpin,true);
               super.updateStage = updateAnimEnd;
            }
            else if(param1.fsmControl.check("swim"))
            {
               super.setAnim(SwimLandSpin,true);
               super.updateStage = updateAnimEnd;
            }
         }
      }
   }
}

