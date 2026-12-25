package game.components.motion
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class RadiusControl extends Component
   {
      
      public var radius:int;
      
      public var center:Point;
      
      public var rotationRange:Point;
      
      public var cameraOffset:Boolean;
      
      public var ease:Number;
      
      public function RadiusControl(param1:int = 0, param2:int = 0, param3:int = 0)
      {
         super();
         this.radius = param1;
         center = new Point();
         center.x = param2;
         center.y = param3;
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

