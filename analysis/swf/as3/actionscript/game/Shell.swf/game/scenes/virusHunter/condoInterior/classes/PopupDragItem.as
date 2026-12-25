package game.scenes.virusHunter.condoInterior.classes
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.scenes.virusHunter.condoInterior.components.Draggable;
   import game.scenes.virusHunter.condoInterior.components.ScaleBounce;
   import game.scenes.virusHunter.condoInterior.components.SimpleEdge;
   
   public class PopupDragItem
   {
      
      private var _entity:Entity;
      
      private var _draggable:Draggable;
      
      public var isPrize:Boolean = false;
      
      public var prizeScale:Number = 2;
      
      private var _timer:Number;
      
      public var findDelay:Number = 0.25;
      
      public var onFound:Function;
      
      public var onTouched:Function;
      
      public function PopupDragItem(group:Group, clip:DisplayObjectContainer)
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
         this._draggable = new Draggable();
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
      
      public function makePrize(zoomScale:Number = NaN) : void
      {
         if(!isNaN(zoomScale))
         {
            this.prizeScale = zoomScale;
         }
         this.isPrize = true;
      }
      
      public function zoomItem(endScale:Number) : void
      {
         _draggable.disable();
         var scaleBounce:ScaleBounce = _entity.get(ScaleBounce);
         if(!scaleBounce)
         {
            scaleBounce = new ScaleBounce(endScale,zoomDone);
            _entity.add(scaleBounce);
         }
         else
         {
            scaleBounce.targetScale = endScale;
            scaleBounce.onScaleDone = this.zoomDone;
            scaleBounce.enabled = true;
         }
      }
      
      public function unzoomItem() : void
      {
         var scaleBounce:ScaleBounce = _entity.get(ScaleBounce);
         if(!scaleBounce)
         {
            scaleBounce = new ScaleBounce(1,this.unzoomDone);
            _entity.add(scaleBounce);
         }
         else
         {
            scaleBounce.targetScale = 1;
            scaleBounce.onScaleDone = this.unzoomDone;
            scaleBounce.enabled = true;
         }
         scaleBounce.damping = 0.2;
      }
      
      private function unzoomDone(e:Entity) : void
      {
         this.enable();
      }
      
      private function zoomDone(e:Entity) : void
      {
         if(onFound != null)
         {
            onFound(this);
         }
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
         if(onFound == null && isPrize == false)
         {
            return;
         }
         if(findDelay > 0)
         {
            _timer = findDelay;
            _draggable.onDrag.add(this.doDrag);
         }
         else
         {
            itemFound();
         }
      }
      
      private function itemFound() : void
      {
         if(isPrize)
         {
            bringToFront();
            zoomItem(prizeScale);
         }
         else if(onFound != null)
         {
            onFound(this);
         }
      }
      
      private function doDrag(e:Entity, time:Number) : void
      {
         this._timer -= time;
         if(this._timer <= 0)
         {
            this._draggable.onDrag.remove(this.doDrag);
            this.itemFound();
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
      
      public function get draggable() : Draggable
      {
         return _draggable;
      }
      
      public function destroy() : void
      {
         _entity = null;
      }
   }
}

