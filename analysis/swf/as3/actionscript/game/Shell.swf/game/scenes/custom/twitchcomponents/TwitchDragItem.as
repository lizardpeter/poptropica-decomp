package game.scenes.custom.twitchcomponents
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.scenes.virusHunter.condoInterior.components.SimpleEdge;
   
   public class TwitchDragItem
   {
      
      private var _entity:Entity;
      
      private var _draggable:DraggableComponent;
      
      private var _timer:Number;
      
      public var findDelay:Number = 0.25;
      
      public var onFound:Function;
      
      public var onTouched:Function;
      
      public var popped:Boolean = false;
      
      public var firstTouch:Boolean = true;
      
      public function TwitchDragItem(group:Group, clip:DisplayObjectContainer)
      {
         super();
         var e:Entity = new Entity();
         var d:Display = new Display(clip);
         d.interactive = true;
         e.add(d);
         e.add(new Spatial(clip.x,clip.y));
         e.add(new SimpleEdge(clip.width / 2,clip.height / 2,clip.width / 2,clip.height / 2));
         e.add(new Interaction());
         group.addEntity(e);
         this._draggable = new DraggableComponent();
         e.add(_draggable);
         _draggable.onStartDrag.add(this.doStartDrag);
         _draggable.onEndDrag.add(this.doEndDrag);
         this._entity = e;
      }
      
      public function disable() : void
      {
         _draggable.disable();
      }
      
      public function enable() : void
      {
         _draggable.enable();
      }
      
      public function bringToFront() : void
      {
         var clip:DisplayObjectContainer = _entity.get(Display).displayObject as DisplayObjectContainer;
         clip.parent.setChildIndex(clip,clip.parent.numChildren - 1);
      }
      
      private function doStartDrag(e:Entity) : void
      {
         if(this.onTouched != null)
         {
            onTouched(this);
         }
         if(findDelay > 0 && this.firstTouch == false)
         {
            _timer = findDelay;
            _draggable.onDrag.add(this.doDrag);
         }
         if(this.firstTouch == true)
         {
            this.popped = true;
            this.firstTouch = false;
         }
      }
      
      private function doDrag(e:Entity, time:Number) : void
      {
         this._timer -= time;
         if(this._timer <= 0)
         {
            this._draggable.onDrag.remove(this.doDrag);
         }
      }
      
      private function doEndDrag(e:Entity) : void
      {
         _draggable.onDrag.remove(this.doDrag);
      }
      
      public function get entity() : Entity
      {
         return _entity;
      }
      
      public function get draggable() : DraggableComponent
      {
         return _draggable;
      }
      
      public function destroy() : void
      {
         _entity = null;
      }
   }
}

