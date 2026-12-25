package game.scenes.map.map.swipe
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class Swipe extends Component
   {
      
      internal var _invalidate:Boolean = false;
      
      internal var _swiping:Boolean = false;
      
      internal var _active:Boolean = false;
      
      internal var _startX:int;
      
      internal var _startY:int;
      
      internal var _stopX:int;
      
      internal var _stopY:int;
      
      internal var _time:Number = 0;
      
      public var swipeTime:Number = 0.5;
      
      public var rectangles:Vector.<Rectangle> = new Vector.<Rectangle>();
      
      public var swipeOnOut:Boolean = false;
      
      public var start:Signal = new Signal(Entity);
      
      public var stop:Signal = new Signal(Entity);
      
      public function Swipe()
      {
         super();
      }
      
      override public function destroy() : void
      {
         this.start.removeAll();
         this.start = null;
         this.stop.removeAll();
         this.stop = null;
         super.destroy();
      }
      
      final public function get startX() : int
      {
         return this._startX;
      }
      
      final public function get startY() : int
      {
         return this._startY;
      }
      
      final public function get stopX() : int
      {
         return this._stopX;
      }
      
      final public function get stopY() : int
      {
         return this._stopY;
      }
      
      final internal function onDown(entity:Entity) : void
      {
         this._invalidate = true;
         this._swiping = true;
      }
      
      final internal function onUp(entity:Entity) : void
      {
         if(this._active)
         {
            this._invalidate = true;
            this._swiping = false;
            this._active = false;
         }
      }
      
      final internal function onOut(entity:Entity) : void
      {
         if(this._active && this.swipeOnOut)
         {
            this._invalidate = true;
            this._swiping = false;
            this._active = false;
         }
      }
   }
}

