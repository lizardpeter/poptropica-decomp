class game.character.Bubble
{
   var _clip;
   var _container;
   var _icon;
   var _positions;
   var _target;
   var dispatchEvent;
   var _period = 0;
   var ASSET = "bubble";
   function Bubble(target, container)
   {
      this._target = target;
      this._container = container;
      this._positions = new Array();
      this._positions[0] = {x:0,y:0,scale:10};
      this._positions[1] = {x:10,y:-10,scale:15};
      this._positions[2] = {x:15,y:-25,scale:20};
      this._positions[3] = {x:0,y:-70,scale:100};
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this._target = null;
      this._container = null;
      caurina.transitions.Tweener.removeTweens(this._clip);
      this.remove();
   }
   function show(icon)
   {
      if(this._container == null)
      {
         return undefined;
      }
      var _loc2_;
      if(this._clip != null)
      {
         this.hide(icon);
      }
      else
      {
         _loc2_ = this._container.getNextHighestDepth();
         this._clip = this._container.createEmptyMovieClip("bubbleContainer" + _loc2_,_loc2_);
         this._clip.onRollOver = Delegate.create(this,this.rollOverEvent);
         this._clip.onPress = Delegate.create(this,this.clickEvent);
         this._clip.onEnterFrame = Delegate.create(this,this.update);
         this._clip._x = this._target._x + this._target._width * 0.4;
         this._clip._y = this._target._y - this._target._height * 1.1;
         this._icon = icon;
         this.createBubble(0);
      }
   }
   function update()
   {
      this._clip._x = this._target._x + 50;
      this._clip._y = this._target._y - 100 + Math.sin(this._period) * 2;
      this._period += 0.1;
   }
   function hide(icon)
   {
      if(this._clip != null)
      {
         if(icon == undefined)
         {
            caurina.transitions.Tweener.addTween(this._clip,{time:0.25,_alpha:0,onComplete:Delegate.create(this,this.remove)});
         }
         else
         {
            caurina.transitions.Tweener.addTween(this._clip,{time:0.25,_alpha:0,onComplete:Delegate.create(this,this.removeAndShow,icon)});
         }
      }
      else if(icon)
      {
         this.show(icon);
      }
   }
   function remove()
   {
      delete this._clip.onRollOver;
      delete this._clip.onPress;
      delete this._clip.onEnterFrame;
      this._clip.removeMovieClip();
      this._clip = null;
   }
   function createBubble(current)
   {
      var _loc2_;
      var _loc3_;
      if(current < this._positions.length)
      {
         _loc2_ = this._clip.attachMovie(this.ASSET,this.ASSET + current,this._clip.getNextHighestDepth());
         _loc3_ = this._positions[current];
         if(current == this._positions.length - 1)
         {
            _loc2_.attachMovie(this._icon,this._icon,_loc2_.getNextHighestDepth());
         }
         _loc2_._x = _loc3_.x;
         _loc2_._y = _loc3_.y;
         _loc2_._alpha = 0;
         _loc2_._xscale = _loc2_._yscale = 0;
         caurina.transitions.Tweener.addTween(_loc2_,{transition:"linear",time:0.1,_alpha:100,onComplete:Delegate.create(this,this.createBubble,current + 1)});
         caurina.transitions.Tweener.addTween(_loc2_,{transition:"easeOutElastic",time:0.75,_xscale:_loc3_.scale,_yscale:_loc3_.scale});
      }
   }
   function removeAndShow(asset)
   {
      this.remove();
      this.show(asset);
   }
   function rollOverEvent(event)
   {
      this.dispatchEvent({type:"RollOver",clip:this._clip});
   }
   function clickEvent(event)
   {
      this.dispatchEvent({type:"Click",clip:this._clip});
   }
}
