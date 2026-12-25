package game.scenes.poptropolis.archery.components
{
   import ash.core.Component;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class Arrow extends Component
   {
      
      public var wait:Number = 0;
      
      public var mouse:Point;
      
      public var mouseX:Number;
      
      public var mouseY:Number;
      
      public var firing:Boolean = false;
      
      public var fired:Boolean = false;
      
      public var targetX:Number;
      
      public var targetY:Number;
      
      public var finalScale:Number = 0.15;
      
      public var arrowReady:Signal;
      
      public function Arrow(mouse:Point)
      {
         super();
         this.mouse = mouse;
         this.mouseX = mouse.x;
         this.mouseY = mouse.y;
         arrowReady = new Signal();
      }
   }
}

