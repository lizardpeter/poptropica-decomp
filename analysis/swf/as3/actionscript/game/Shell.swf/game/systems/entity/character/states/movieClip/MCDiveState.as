package game.systems.entity.character.states.movieClip
{
   import game.components.entity.character.CharacterMotionControl;
   
   public class MCDiveState extends MCState
   {
      
      public var swimLabel:String = "swim";
      
      public function MCDiveState()
      {
         super();
         super.type = "dive";
      }
      
      override public function start() : void
      {
         node.motion.acceleration.x = 0;
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         this.setLabel(this.swimLabel);
         node.charMovement.state = "dive";
      }
      
      private function end() : void
      {
         node.spatial.rotation = 0;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(!node.waterCollider.isHit)
         {
            if(node.platformCollider.isHit)
            {
               end();
               node.fsmControl.setState("land");
               return;
            }
            if(!node.wallCollider.isHit)
            {
               end();
               node.fsmControl.setState("fall");
               return;
            }
         }
         else if(node.waterCollider.surface)
         {
            if(node.platformCollider.isHit)
            {
               end();
               node.fsmControl.setState("land");
               return;
            }
            if(node.fsmControl.check("jump"))
            {
               end();
               node.fsmControl.setState("jump");
               return;
            }
         }
         else if(node.motion.velocity.y >= 0)
         {
            if(node.platformCollider.isHit)
            {
               end();
               node.fsmControl.setState("land");
               return;
            }
         }
      }
   }
}

