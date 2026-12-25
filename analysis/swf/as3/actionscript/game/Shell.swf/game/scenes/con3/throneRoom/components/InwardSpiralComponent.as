package game.scenes.con3.throneRoom.components
{
   import ash.core.Component;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class InwardSpiralComponent extends Component
   {
      
      public var radius:Number;
      
      public var angle:Number;
      
      public var centerPoint:Point;
      
      public var reachedCenter:Signal;
      
      public var rotation:Number = 5;
      
      public var angleStep:Number = 0.06;
      
      public var radiusStep:Number = 0.8;
      
      public function InwardSpiralComponent(centerPoint:Point, handler:Function = null)
      {
         super();
         this.centerPoint = centerPoint;
         if(Boolean(handler))
         {
            this.reachedCenter = new Signal();
            this.reachedCenter.addOnce(handler);
         }
      }
   }
}

