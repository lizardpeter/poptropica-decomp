package game.components.entity.character
{
   import ash.core.Component;
   import flash.geom.Point;
   import game.components.Viewport;
   import game.util.MotionUtils;
   
   public class CharacterMotionControl extends Component
   {
      
      public static const MIN_DIST_POINT:int = 25;
      
      public static const MIN_DIST_ENTITY:int = 200;
      
      public var allowAutoTarget:Boolean = false;
      
      public var directionByVelocity:Boolean = false;
      
      public var jumpTargetTrigger:Boolean = false;
      
      public var targetJumping:Boolean = false;
      
      public var waitingForRelease:Boolean = false;
      
      private var _directionFace:String = "";
      
      private var _directionTarget:Point;
      
      private var _inputXPercent:Number = 0.02;
      
      private var _inputYPercent:Number = 0.14;
      
      private var _inputDeadzoneX:Number;
      
      private var _inputDeadzoneY:Number;
      
      private var _moveXPercent:Number = 0.25;
      
      private var _moveFactorX:Number;
      
      public var ignoreVelocityDirection:Boolean = false;
      
      public var animEnded:Boolean = false;
      
      public var climbingUp:Boolean = false;
      
      private var _spinning:Boolean = false;
      
      public var spinEnd:Boolean = false;
      
      public var spinStopped:Boolean = false;
      
      public var spinCount:int = 0;
      
      public var spinSpeed:Number = 0;
      
      public var headOffsetMax:Number = 40;
      
      public var walkSpeed:Number = 10;
      
      public var runSpeed:Number = 440;
      
      public var skidSpeed:Number = 320;
      
      public var swimSpeed:Number = 256;
      
      public var diveSpeed:Number = 225;
      
      public var gravity:Number = MotionUtils.GRAVITY;
      
      public var maxVelocityX:Number = 800;
      
      public var maxVelocityY:Number = 1.7976931348623157e+308;
      
      public var velocityDampen:Number = 0.6;
      
      public var baseAcceleration:Number = 850;
      
      public var frictionAccel:Number = 1000;
      
      public var frictionStop:Number = 5000;
      
      public var minRunVelocity:Number = 200;
      
      public var maxFallingVelocity:Number = 1000;
      
      public var duckBufferY:Number = 50;
      
      public var duckDeltaX:Number = 100;
      
      public var duckRotation:Number = 900;
      
      public var duckSpeed:Number = 140;
      
      public var duckFriction:Number = 400;
      
      public var spinJumpRotation:Number = 384;
      
      public var spinLandRotation:Number = 1536;
      
      public var spinSpeedAdjust:int = 500;
      
      public var jumpVelocity:Number = -900;
      
      public var jumpTargetVelocity:Number = 950;
      
      public var jumpDampener:Number = 1;
      
      public var jumpDampenerWater:Number = 0.96;
      
      public var maxAirVelocityX:Number = 500;
      
      public var airMultiplier:Number = 2;
      
      public var climbUpVelocity:int = -200;
      
      public var climbDownVelocity:int = 300;
      
      public var climbDampen:Number = 0.9;
      
      private var _climbMinXDistance:Number;
      
      public const invincibleInterval:Number = 400;
      
      public function CharacterMotionControl()
      {
         super();
      }
      
      public function get directionFace() : String
      {
         return _directionFace;
      }
      
      public function set directionFace(param1:String) : void
      {
         if(param1 == "left" || param1 == "right")
         {
            _directionFace = param1;
            directionTarget = null;
         }
         else
         {
            _directionFace = "";
         }
      }
      
      public function get directionTarget() : Point
      {
         return _directionTarget;
      }
      
      public function set directionTarget(param1:Point) : void
      {
         if(param1)
         {
            _directionFace = "";
            _directionTarget = param1;
         }
      }
      
      public function set inputXPercent(param1:Number) : void
      {
         _inputXPercent = param1;
      }
      
      public function set inputYPercent(param1:Number) : void
      {
         _inputYPercent = param1;
      }
      
      public function get inputDeadzoneX() : Number
      {
         return _inputDeadzoneX;
      }
      
      public function get inputDeadzoneY() : Number
      {
         return _inputDeadzoneY;
      }
      
      public function set inputDeadzoneX(param1:Number) : void
      {
         _inputDeadzoneX = param1;
      }
      
      public function set inputDeadzoneY(param1:Number) : void
      {
         _inputDeadzoneY = param1;
      }
      
      public function set moveXPercent(param1:Number) : void
      {
         _moveXPercent = param1;
      }
      
      public function get moveFactorX() : Number
      {
         return _moveFactorX;
      }
      
      public function viewportChanged(param1:Viewport) : void
      {
         _inputDeadzoneX = param1.width * _inputXPercent;
         _inputDeadzoneY = param1.height * _inputYPercent;
         _moveFactorX = param1.width * _moveXPercent;
         _climbMinXDistance = param1.width * 0.15;
      }
      
      public function set spinning(param1:Boolean) : void
      {
         _spinning = param1;
         spinStopped = !_spinning;
      }
      
      public function get spinning() : Boolean
      {
         return _spinning;
      }
      
      public function get climbMinXDistance() : Number
      {
         return _climbMinXDistance;
      }
   }
}

