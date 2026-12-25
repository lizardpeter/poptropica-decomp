package game.scenes.virusHunter.condoInterior.components
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class Draggable extends Component
   {
      
      public var onStartDrag:Signal;
      
      public var onEndDrag:Signal;
      
      public var onDrag:Signal;
      
      public var bounds:Rectangle;
      
      public var enabled:Boolean = true;
      
      public var dragging:Boolean = false;
      
      public function Draggable()
      {
         super();
      }
      
      public function stopDrag() : void
      {
         this.dragging = false;
      }
      
      public function disable() : void
      {
         this.enabled = false;
         this.dragging = false;
      }
      
      public function enable() : void
      {
         this.enabled = true;
      }
   }
}

