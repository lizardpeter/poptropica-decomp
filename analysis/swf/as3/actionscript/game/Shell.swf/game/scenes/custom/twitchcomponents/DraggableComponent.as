package game.scenes.custom.twitchcomponents
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class DraggableComponent extends Component
   {
      
      public var onStartDrag:Signal;
      
      public var onEndDrag:Signal;
      
      public var onDrag:Signal;
      
      public var bounds:Rectangle;
      
      public var enabled:Boolean = true;
      
      public var dragging:Boolean = false;
      
      public var firstTouch:Boolean = true;
      
      public var shouldShow:Boolean = true;
      
      public var playEndAnimation:Boolean = false;
      
      public var showEndFrame:Boolean = false;
      
      public var scaleRate:Number;
      
      public var jumper:Boolean = false;
      
      public var speedy:Boolean = false;
      
      public var jumpDirection:Number = 1;
      
      public var jumpAmount:Number = 50;
      
      public var canJump:Boolean = true;
      
      public var canSetTimeout:Boolean = true;
      
      public var resetScale:Boolean = true;
      
      public function DraggableComponent()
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

