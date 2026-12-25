class ActivationBar
{
   var _time = 0;
   var _activationTime = 0;
   var _asset = "activationBar";
   var _activating = false;
   var _clip = null;
   var _x = 0;
   var _y = 0;
   var _empty = false;
   function ActivationBar(container, asset, activationTime) /*: 5 4 3 2 */
   {
      this._container = container;
      this._asset = asset;
      this._activationTime = activationTime;
      mx.events.EventDispatcher.initialize(this);
   }
   function reset()
   {
      caurina.transitions.Tweener.removeTweens(this._clip);
      this._clip._alpha = 0;
      this._activating = false;
      this._time = 0;
      this._total._xscale = 100;
   }
   function update() /*: 3 */
   {
      if(this._clip != null)
      {
         if(this._activating)
         {
            if(this._time >= this._activationTime)
            {
               this.dispatchEvent({type: "ActivationComplete"});
               this.hide();
            }
            else
            {
               this._time++;
               if(this._empty)
               {
                  this._total._xscale = (this._activationTime - this._time) / this._activationTime * 100;
               }
               else
               {
                  this._total._xscale = this._time / this._activationTime * 100;
               }
            }
         }
         else if(this._time > 0)
         {
            this._time--;
            this._total._xscale = this._time / this._activationTime * 100;
         }
         else
         {
            this.hide();
         }
      }
   }
   function begin() /*: 5 */
   {
      trace("ActivationBar :: begin");
      if(this._clip == null)
      {
         _loc2_ = this._container.getNextHighestDepth();
         this._clip = this._container.attachMovie(this._asset, this._asset + _loc2_, _loc2_, {_x: this.__get__x(), _y: this.__get__y()});
         this._total = this._clip.total;
         this._total._xscale = 0;
         this._clip._alpha = 0;
      }
      caurina.transitions.Tweener.removeTweens(this._clip);
      this.show();
      this._activating = true;
   }
   function end()
   {
      trace("ActivationBar :: stop activation");
      this._activating = false;
   }
   function show() /*: 5 */
   {
      caurina.transitions.Tweener.addTween(this._clip, {transition: "linear", _alpha: 100, time: 0.25});
   }
   function hide() /*: 5 */
   {
      this._activating = false;
      this._total._xscale = 0;
      this._time = 0;
      caurina.transitions.Tweener.addTween(this._clip, {transition: "linear", _alpha: 0, time: 0.25});
   }
   function removeClip()
   {
      caurina.transitions.Tweener.removeTweens(this._clip);
      this._clip.removeMovieClip();
      this._clip = null;
   }
   function get x()
   {
      return this._x;
   }
   function get y()
   {
      return this._y;
   }
   function set x(x)
   {
      this._x = x;
      if(this._clip != null)
      {
         this._clip._x = x;
      }
   }
   function set y(y)
   {
      this._y = y;
      if(this._clip != null)
      {
         this._clip._y = y;
      }
   }
   function setClip(clip, bar)
   {
      this._clip = clip;
      this._total = bar;
   }
   function set activationTime(activationTime)
   {
      this._activationTime = activationTime;
   }
   function set empty(empty)
   {
      this._empty = empty;
   }
}
