package game.components.motion
{
   import ash.core.Component;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class VelocityListener extends Component
   {
      
      public var velocityHandler:Signal;
      
      public var prevVelocityX:Number = 0;
      
      public var prevVelocityY:Number = 0;
      
      public var alwaysOn:Boolean;
      
      private var handler:Function;
      
      public function VelocityListener(param1:Function, param2:Boolean = false)
      {
         super();
         handler = param1;
         alwaysOn = param2;
         velocityHandler = new Signal(Point);
         velocityHandler.add(handler);
      }
      
      public function removeSignal() : void
      {
         velocityHandler.remove(handler);
      }
   }
}

