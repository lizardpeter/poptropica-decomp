class mapElement.Player
{
   var mEnclosed = false;
   var mDestroyed = false;
   var mDamage = 0;
   var mFireReady = true;
   var mHitDamage = 50;
   var MAX_DAMAGE = 100;
   var FIRE_ASSET = "bolt";
   var COOLDOWN = 400;
   var FIRE_TIME = 300;
   var REMOVE_TIME = 400;
   function Player(scope, clip, position)
   {
      this.mScope = scope;
      this.mClip = clip;
      this.mPosition = position;
      this.mEnclosure = new Array();
      this.mActiveBolts = new Array();
      this.mPyro = new fx.Pyro(scope);
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this.mPyro.destroy();
      this.mClip.removeMovieClip();
      for(var _loc2_ = 0; _loc2_ < this.mActiveBolts.length; _loc2_++)
      {
         this.mActiveBolts[_loc2_].removeMovieClip();
      }
      this.mPyro = null;
      this.mClip = null;
      this.mScope = null;
      this.mEnclosure = null;
      this.mActiveBolts = null;
   }
   function update()
   {
      this.mPyro.update();
   }
   function addToEnclosure(clip)
   {
      this.mEnclosure.push(clip);
   }
   function enclose()
   {
      this.mEnclosed = true;
   }
   function takeDamage(damage) /*: 4 3 */
   {
      if(!this.mDestroyed)
      {
         if(this.mDamage < this.MAX_DAMAGE)
         {
            this.mDamage += damage;
            this.showDamage();
         }
         else
         {
            this.mDestroyed = true;
            this.dispatchEvent({type: "Destroyed"});
         }
      }
   }
   function fire(x, y) /*: 5 4 3 */
   {
      if(this.mFireReady)
      {
         this.mFireReady = false;
         this.mClip.gotoAndPlay("cast");
         _global.setTimeout(Delegate.create(this, this.showBolt, x, y), this.FIRE_TIME);
         _global.setTimeout(Delegate.create(this, this.setFireReady), this.COOLDOWN);
      }
   }
   function setFireReady()
   {
      this.mFireReady = true;
   }
   function showBolt(x, y) /*: 10 9 8 */
   {
      var _loc4_ = this.mScope.getNextHighestDepth();
      var _loc3_ = this.mScope.attachMovie(this.FIRE_ASSET, this.FIRE_ASSET + _loc4_, _loc4_, {_x: x, _y: y});
      this.mActiveBolts.push(_loc3_);
      _global.setTimeout(Delegate.create(this, this.removeBolt, _loc3_), this.REMOVE_TIME);
      this.mPyro.createParticleBurst(x, y, 10, "spark", undefined, {gravity: 0.07});
   }
   function removeBolt(clip)
   {
      utils.ArrayUtils.removeElement(clip, this.mActiveBolts);
      clip.removeMovieClip();
   }
   function checkForBolt(target)
   {
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mActiveBolts.length; _loc2_++)
      {
         _loc3_ = this.mActiveBolts[_loc2_];
         if(CollisionDetection.pointHitTest(target, _loc3_._x, _loc3_._y))
         {
            return true;
         }
      }
      return false;
   }
   function getClip()
   {
      return this.mClip;
   }
   function isEnclosed()
   {
      return this.mEnclosed;
   }
   function getEnclosure()
   {
      return this.mEnclosure;
   }
   function clearEnclosure()
   {
      this.mEnclosure = new Array();
      this.mEnclosed = false;
   }
   function showDamage() /*: 6 */
   {
      if(!caurina.transitions.Tweener.isTweening(this.mClip))
      {
         caurina.transitions.Tweener.addTween(this.mClip, {_color: 16750848, time: 0.25, transition: "linear"});
         caurina.transitions.Tweener.addTween(this.mClip, {delay: 0.25, _color: null, time: 0.5, transition: "linear"});
      }
   }
   function attack(clip) /*: 5 2 */
   {
      this.dispatchEvent({type: "Attack", clip: clip, damage: this.mHitDamage});
   }
   function fireReady()
   {
      this.mFireReady = true;
   }
}
