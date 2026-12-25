package game.scenes.time.china.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   
   public class RotatingPlatform extends Component
   {
      
      public var pivotPoint:Point;
      
      public var spatial:Spatial;
      
      public var display:Entity;
      
      public var motion:Motion;
      
      public function RotatingPlatform(pivotX:Number, pivotY:Number)
      {
         super();
         pivotPoint = new Point(pivotX,pivotY);
      }
   }
}

