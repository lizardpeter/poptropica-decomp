package engine.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class Motion extends Component
   {
      
      public var pause:Boolean = false;
      
      public var totalVelocity:Point = new Point(0,0);
      
      public var velocity:Point = new Point(0,0);
      
      public var lastVelocity:Point = new Point(0,0);
      
      public var acceleration:Point = new Point(0,0);
      
      public var previousAcceleration:Point = new Point(0,0);
      
      public var friction:Point = new Point(0,0);
      
      public var maxVelocity:Point = new Point(Infinity,Infinity);
      
      public var minVelocity:Point = new Point(0,0);
      
      private var _rotationVelocity:Number = 0;
      
      public var rotationMaxVelocity:Number = Infinity;
      
      public var rotationMinVelocity:Number = 0;
      
      private var _rotationAcceleration:Number = 0;
      
      public var rotationFriction:Number = 0;
      
      public var parentRotationVelocity:Number = 0;
      
      public var parentVelocity:Point;
      
      public var parentAcceleration:Point;
      
      public var parentFriction:Point;
      
      public var parentMotionFactor:Number = 1;
      
      public var restVelocity:Number = 0;
      
      public var previousX:Number;
      
      public var previousY:Number;
      
      public var previousRotation:Number;
      
      public var _x:Number;
      
      public var _y:Number;
      
      public var _rotation:Number;
      
      public var _updateX:Boolean = false;
      
      public var _updateY:Boolean = false;
      
      public var _updateRotation:Boolean = false;
      
      public var _updateRotationMotion:Boolean = false;
      
      public var smoothPosition:Boolean = true;
      
      public function Motion()
      {
         super();
      }
      
      final public function get rotationAcceleration() : Number
      {
         return _rotationAcceleration;
      }
      
      final public function get rotationVelocity() : Number
      {
         return _rotationVelocity;
      }
      
      final public function set rotationAcceleration(param1:Number) : void
      {
         _rotationAcceleration = param1;
         _updateRotationMotion = true;
      }
      
      final public function set rotationVelocity(param1:Number) : void
      {
         _rotationVelocity = param1;
         _updateRotationMotion = true;
      }
      
      final public function set x(param1:Number) : void
      {
         _x = param1;
         _updateX = true;
      }
      
      final public function get x() : Number
      {
         return _x;
      }
      
      final public function set y(param1:Number) : void
      {
         _y = param1;
         _updateY = true;
      }
      
      final public function get y() : Number
      {
         return _y;
      }
      
      final public function set rotation(param1:Number) : void
      {
         _rotation = param1;
         _updateRotation = true;
      }
      
      final public function get rotation() : Number
      {
         return _rotation;
      }
      
      public function zeroMotion(param1:String = null) : void
      {
         if(param1 == null || param1 == "x")
         {
            acceleration.x = velocity.x = previousAcceleration.x = totalVelocity.x = 0;
         }
         if(param1 == null || param1 == "y")
         {
            acceleration.y = velocity.y = previousAcceleration.y = totalVelocity.y = 0;
         }
         if(param1 == null || param1 == "rotation")
         {
            rotationAcceleration = rotationVelocity = previousRotation = rotation = 0;
         }
      }
      
      public function zeroAcceleration(param1:String = null) : void
      {
         if(param1 == null || param1 == "x")
         {
            acceleration.x = previousAcceleration.x = 0;
         }
         if(param1 == null || param1 == "y")
         {
            acceleration.y = previousAcceleration.y = 0;
         }
      }
   }
}

