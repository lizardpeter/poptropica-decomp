class Dropper
{
   var mLocked = false;
   var mHit = 0;
   var mMiss = 0;
   var ASSET = "dropper";
   var HIT_COLOR = 65280;
   var MISS_COLOR = 16711680;
   function Dropper(scope, note, position, targetPosition, size, time, color) /*: 9 8 4 6 7 5 2 3 */
   {
      this.mNote = note;
      this.mScope = scope;
      this.mPosition = position;
      this.mTargetPosition = targetPosition;
      this.mSize = size;
      this.mTime = time;
      this.mColor = color;
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      this.display(this.mScope);
   }
   function destroy()
   {
      delete this.mPosition;
      delete this.mTargetPosition;
      delete this.mScope;
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.remove();
   }
   function getNote()
   {
      return this.mNote;
   }
   function toString()
   {
      return "Dropper : " + this.mClip;
   }
   function getPosition()
   {
      return new flash.geom.Point(this.mClip._x, this.mClip._y);
   }
   function setPosition(x, y) /*: 4 3 2 */
   {
      this.mClip._x = x;
      this.mClip._y = y;
   }
   function restoreClipPosition()
   {
      this.mClip._x = this.mPosition.x;
      this.mClip._y = this.mPosition.y;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function getClip()
   {
      return this.mClip;
   }
   function lock()
   {
      this.mLocked = true;
   }
   function unlock()
   {
      this.mLocked = false;
   }
   function isLocked()
   {
      return this.mLocked;
   }
   function display(scope) /*: 9 7 */
   {
      var _loc2_ = scope.getNextHighestDepth();
      this.mClip = scope.attachMovie(this.ASSET, this.ASSET + _loc2_, _loc2_);
      this.mClip._x = this.mPosition.x;
      this.mClip._y = this.mPosition.y;
      this.mClip._width = this.mSize;
      this.mClip._height = this.mSize;
      utils.ColorUtils.setClipColor(this.mClip.colorTarget, this.mColor);
      this.mClip.noteName.text = this.mNote.getName();
      caurina.transitions.Tweener.addTween(this.mClip, {time: this.mTime, _x: this.mTargetPosition.x, _y: this.mTargetPosition.y, transition: "linear", onComplete: Delegate.create(this, this.reachedTarget)});
      return this.mClip;
   }
   function fade(time) /*: 6 2 */
   {
      caurina.transitions.Tweener.addTween(this.mClip, {time: time, _alpha: 0, transition: "linear", onComplete: Delegate.create(this, this.fadeComplete)});
   }
   function create()
   {
      this.mClip = this.display(this.mScope);
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function hit()
   {
      if(this.mHit == 0)
      {
         utils.ColorUtils.setClipColor(this.mClip.colorTarget, this.HIT_COLOR);
      }
      this.mHit++;
   }
   function miss()
   {
      if(this.mMiss == 0)
      {
         utils.ColorUtils.setClipColor(this.mClip.colorTarget, this.MISS_COLOR);
      }
      this.mMiss++;
   }
   function getHits()
   {
      return this.mHit;
   }
   function getMisses()
   {
      return this.mMiss;
   }
   function reachedTarget() /*: 4 */
   {
      this.dispatchEvent({type: "ReachedTarget", id: this.mID});
   }
   function fadeComplete() /*: 4 */
   {
      this.dispatchEvent({type: "FadeComplete", id: this.mID});
   }
}
