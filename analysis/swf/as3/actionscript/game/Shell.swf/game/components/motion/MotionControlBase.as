package game.components.motion
{
   import ash.core.Component;
   
   public class MotionControlBase extends Component
   {
      
      public static const X:String = "X";
      
      public static const Y:String = "Y";
      
      public var acceleration:Number = 0;
      
      public var stoppingFriction:Number = 0;
      
      public var accelerationFriction:Number = 0;
      
      public var maxVelocityByTargetDistance:Number = 0;
      
      public var freeMovement:Boolean = false;
      
      public var accelerate:Boolean = false;
      
      public var rotationDeterminesAcceleration:Boolean = false;
      
      public var lockAxis:String = "";
      
      public var moveFactorX:Number;
      
      public var moveFactorY:Number;
      
      public var minDistanceX:Number;
      
      public var minDistanceY:Number;
      
      public var moveFactor:Number;
      
      public var minDistance:Number;
      
      public var moveFactorMultiplier:Number = 0.25;
      
      public var minDistanceMultiplier:Number = 0.05;
      
      public function MotionControlBase()
      {
         super();
      }
   }
}

