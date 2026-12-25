package game.scenes.carnival.shared.ferrisWheel.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class StickyPlatform extends Component
   {
      
      public var prevX:Number;
      
      public var prevY:Number;
      
      public var _velocity:Point;
      
      public var motionFactorX:Number = 1;
      
      public var motionFactorY:Number = 1;
      
      public function StickyPlatform()
      {
         super();
         _velocity = new Point();
      }
   }
}

