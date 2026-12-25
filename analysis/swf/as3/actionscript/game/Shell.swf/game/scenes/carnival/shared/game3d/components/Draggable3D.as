package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class Draggable3D extends Component
   {
      
      public var singleThrow:Boolean = true;
      
      public var enabled:Boolean = true;
      
      public var dragging:Boolean = false;
      
      public var bounds:Rectangle;
      
      public var onStartDrag:Signal = new Signal(Entity);
      
      public var onDrag:Signal = new Signal(Entity,Number);
      
      public var onEndDrag:Signal = new Signal(Entity);
      
      public function Draggable3D()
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

