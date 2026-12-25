package game.systems.entity.character.states.touch
{
   import game.nodes.entity.character.CharacterStateNode;
   import game.systems.entity.character.states.JumpState;
   import game.util.MotionUtils;
   
   public class JumpState extends game.systems.entity.character.states.JumpState
   {
      
      private var _targetOn:Boolean = false;
      
      private var _forceDirection:Boolean = true;
      
      public function JumpState()
      {
         super();
      }
      
      override public function start() : void
      {
         _targetOn = false;
         _forceDirection = true;
         super.start();
      }
      
      override public function exit() : void
      {
         node.charMotionControl.allowAutoTarget = true;
         _targetOn = false;
         super.exit();
      }
      
      override protected function applyJumpVelocity(param1:CharacterStateNode, param2:Number = 1) : void
      {
         var _loc6_:Number = MotionUtils.GRAVITY;
         var _loc4_:Number = Math.abs(param1.motionTarget.targetDeltaX) + param1.edge.rectangle.right;
         var _loc5_:Number = -param1.motionTarget.targetDeltaY;
         var _loc8_:Number = createVelocity(_loc4_,_loc5_) * param2;
         var _loc3_:Number = _loc8_ * _loc8_;
         var _loc7_:Number = Math.sqrt(Math.abs(_loc3_ * _loc3_ - _loc6_ * (_loc6_ * _loc4_ * _loc4_ + 2 * _loc5_ * _loc3_)));
         var _loc9_:Number = Math.atan((_loc3_ + _loc7_) / (_loc6_ * _loc4_));
         param1.motion.velocity.x = Math.cos(_loc9_) * _loc8_;
         param1.motion.velocity.y = -Math.sin(_loc9_) * _loc8_;
         if(param1.motionTarget.targetDeltaX < 0)
         {
            param1.motion.velocity.x *= -1;
         }
         super.directionByVelocity();
         _targetOn = true;
      }
      
      override protected function move() : void
      {
         if(node.motionControl.inputActive)
         {
            _targetOn = false;
         }
      }
      
      override protected function updateCheckLand() : void
      {
         if(node.platformCollider.isHit)
         {
            if(Math.abs(node.motion.velocity.x) > node.charMotionControl.runSpeed)
            {
               super.directionByVelocity();
            }
            if(_targetOn)
            {
               node.motion.velocity.x = 0;
            }
            node.fsmControl.setState("land");
            return;
         }
         if(node.fsmControl.check("swim"))
         {
            node.fsmControl.setState("land");
            return;
         }
         if(node.motion.velocity.y < 0 && node.fsmControl.check("fall"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         super.move();
      }
      
      private function createVelocity(param1:Number, param2:Number) : int
      {
         var _loc4_:Number = NaN;
         param2 += node.edge.rectangle.bottom;
         var _loc5_:Number = param2 / param1;
         var _loc3_:Number = Math.sqrt(param1 * param1 + param2 * param2) / 300;
         if(_loc5_ < 0)
         {
            if(_loc5_ < -1)
            {
               _loc4_ = 0.65;
            }
            else
            {
               _loc4_ = 0.3 + (1 + _loc5_) * 0.3 + _loc3_ * 0.2;
            }
         }
         else
         {
            _loc4_ = 0.6 + Math.min(1,_loc5_) * 0.2 + _loc3_ * 0.2;
         }
         return node.charMotionControl.jumpTargetVelocity * Math.min(1,_loc4_);
      }
   }
}

