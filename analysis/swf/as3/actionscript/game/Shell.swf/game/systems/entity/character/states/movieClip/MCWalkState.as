package game.systems.entity.character.states.movieClip
{
   import game.components.animation.FSMControl;
   import game.util.CharUtils;
   
   public class MCWalkState extends MCState
   {
      
      public var walkLabel:String = "walk";
      
      public function MCWalkState()
      {
         super();
         super.type = "walk";
      }
      
      override public function check() : Boolean
      {
         return Math.abs(node.motion.velocity.x) >= node.charMotionControl.walkSpeed;
      }
      
      override public function start() : void
      {
         this.setLabel(walkLabel);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         node.charMovement.state = "ground";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:FSMControl = node.fsmControl;
         if(_loc2_.check("hurt"))
         {
            _loc2_.setState("hurt");
            return;
         }
         if(_loc2_.check("fall"))
         {
            _loc2_.setState("fall");
            return;
         }
         if(node.motionControl.moveToTarget || !node.motionControl.inputActive)
         {
            if(_loc2_.check("jump"))
            {
               _loc2_.setState("jump");
               return;
            }
            if(_loc2_.check("duck"))
            {
               _loc2_.setState("duck");
               return;
            }
            if(_loc2_.check("push"))
            {
               _loc2_.setState("push");
               return;
            }
            if(_loc2_.check("run"))
            {
               _loc2_.setState("run");
               return;
            }
         }
         else if(_loc2_.hasType("skid"))
         {
            if(CharUtils.getFriction(node.entity) != null)
            {
               _loc2_.setState("skid");
            }
         }
         if(Math.abs(node.motion.velocity.x) < node.charMotionControl.walkSpeed)
         {
            _loc2_.setState("stand");
            return;
         }
      }
   }
}

