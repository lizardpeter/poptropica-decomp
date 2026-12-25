package game.systems.entity.character.states
{
   import game.components.animation.FSMControl;
   import game.data.animation.entity.character.Disco;
   import game.data.animation.entity.character.LeprechanJig;
   import game.data.animation.entity.character.RobotDance;
   import game.data.animation.entity.character.Think;
   import game.data.animation.entity.character.Wave;
   import game.util.ArrayUtils;
   import game.util.CharUtils;
   
   public class IdleState extends CharacterState
   {
      
      public var idleAnimations:Vector.<Class> = new <Class>[Disco,LeprechanJig,RobotDance,Wave,Think];
      
      public var delayBase:int = 300;
      
      public var delayRange:int = 200;
      
      private var _currentAnimation:Class;
      
      public function IdleState()
      {
         super();
         super.type = "idle";
      }
      
      public function init(param1:Vector.<Class>, param2:int, param3:int) : void
      {
         idleAnimations = param1;
         this.delayBase = param2;
         this.delayRange = param3;
      }
      
      public function getDelay() : int
      {
         return Math.random() * delayRange + delayBase;
      }
      
      override public function start() : void
      {
         _currentAnimation = ArrayUtils.getRandomElementVector(idleAnimations);
         super.setAnim(_currentAnimation,true);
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
         if(node.motionControl.moveToTarget)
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
            if(_loc2_.check("walk"))
            {
               _loc2_.setState("walk");
               return;
            }
         }
         else if(CharUtils.animAtLastFrame(node.entity,_currentAnimation))
         {
            _loc2_.setState("stand");
            return;
         }
      }
   }
}

