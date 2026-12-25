package game.systems.entity.character.states
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Skid;
   import game.util.CharUtils;
   
   public class SkidState extends CharacterState
   {
      
      protected var _previousDirection:int = 0;
      
      public function SkidState()
      {
         super();
         super.type = "skid";
      }
      
      override public function start() : void
      {
         super.setAnim(Skid);
         node.charMotionControl.ignoreVelocityDirection = false;
         _previousDirection = node.spatial.scaleX > 0 ? 0 : 1;
         node.charMovement.state = "ground";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc3_:CharacterMotionControl = node.charMotionControl;
         var _loc4_:FSMControl = node.fsmControl;
         var _loc2_:Boolean = checkDirection();
         if(_loc4_.check("hurt"))
         {
            _loc4_.setState("hurt");
            return;
         }
         if(_loc4_.check("fall"))
         {
            _loc4_.setState("fall");
            return;
         }
         if(_loc4_.check("jump"))
         {
            _loc4_.setState("jump");
            return;
         }
         if(_loc2_)
         {
            _loc4_.setState("walk");
            return;
         }
         if(CharUtils.getFriction(node.entity) != null)
         {
            if(node.motion.velocity.x == 0)
            {
               _loc4_.setState("stand");
            }
         }
         else if(CharUtils.animAtLastFrame(node.entity,Skid))
         {
            node.motion.velocity.x = 0;
            _loc4_.setState("stand");
            return;
         }
      }
      
      private function checkDirection() : Boolean
      {
         var _loc2_:int = node.spatial.scaleX > 0 ? 0 : 1;
         var _loc1_:Boolean = _previousDirection != _loc2_;
         _previousDirection = _loc2_;
         return _loc1_;
      }
   }
}

