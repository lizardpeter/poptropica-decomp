package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   
   public class RotateControl extends Component
   {
      
      public var originInLocal:Boolean = false;
      
      public var targetInLocal:Boolean = true;
      
      public var rotationRange:Point;
      
      public var origin:Spatial;
      
      public var velocity:Number;
      
      public var ease:Number;
      
      public var manualTargetRotation:Number;
      
      public var lock:Boolean = false;
      
      public var fromTargetToOrigin:Boolean = true;
      
      public var syncHorizontalFlipping:Boolean = false;
      
      public function RotateControl()
      {
         super();
      }
      
      public function setRange(param1:int, param2:int) : void
      {
         if(!rotationRange)
         {
            rotationRange = new Point();
         }
         rotationRange.x = param1;
         rotationRange.y = param2;
      }
   }
}

