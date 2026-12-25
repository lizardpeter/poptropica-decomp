package game.components.motion
{
   import ash.core.Component;
   
   public class AccelerateToTargetRotation extends Component
   {
      
      public var rotationAcceleration:Number;
      
      public var deadZone:Number;
      
      public var lock:Boolean = false;
      
      public function AccelerateToTargetRotation(param1:Number = 200, param2:Number = 0)
      {
         super();
         this.rotationAcceleration = param1;
         this.deadZone = param2;
      }
   }
}

