class entity.character.Character extends entity.MapEntity
{
   var _followingPath = false;
   var _look = null;
   var _movingToPoint = false;
   var CHARACTER_ASSET_PATH = "char.swf";
   var DIALOG_ASSET_PATH = "externalAssets/say.swf";
   function Character(clip)
   {
      super.__set__clip(clip);
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      delete super.__get__clip().onPress;
      delete super.__get__clip().onRelease;
      delete super.__get__clip().onRollOver;
      delete super.__get__clip().onEnterFrame;
      delete super.__get__clip().avatar.onEnterFrame;
      super.__get__clip()._visible = false;
      super.__get__clip().removeMovieClip();
      this._path = null;
      super.__set__clip(null);
      this._loader = null;
      this._loaderListener = null;
      this._look = null;
   }
   function load()
   {
      this._loader = new MovieClipLoader();
      this._loaderListener = new Object();
      this._loaderListener.onLoadInit = Delegate.create(this, this.init);
      this._loaderListener.onLoadError = Delegate.create(this, this.loadError);
      this._loader.addListener(this._loaderListener);
      this._loader.loadClip(this.CHARACTER_ASSET_PATH, super.__get__clip());
      this._clip._visible = false;
   }
   function followPath(path)
   {
      this._path = path.slice();
      this._followingPath = true;
      this.nextPoint();
   }
   function moveToPoint(targetPoint) /*: 6 3 */
   {
      this._nextPoint = targetPoint;
      this._movingToPoint = true;
      super.__get__clip().canDrop = true;
      super.__get__clip().reachedTargetFunction = Delegate.create(this, this.reachedPoint);
      super.__get__clip().clickClipTarget({_x: targetPoint.x, _y: targetPoint.y});
   }
   function enqueuePath(path)
   {
      if(this._followingPath)
      {
         this._path = this._path.concat(path);
      }
      else
      {
         this.followPath(path);
      }
   }
   function enqueuePoint(targetPoint)
   {
      if(this._followingPath)
      {
         this._path.push(targetPoint);
      }
      else if(this._movingToPoint)
      {
         this.followPath([this._nextPoint, targetPoint]);
      }
      else
      {
         this.moveToPoint(targetPoint);
      }
   }
   function cancelPath()
   {
      this._path = new Array();
      this._movingToPoint = false;
      this._followingPath = false;
      super.__get__clip().reachedTargetFunction = null;
      this._nextPoint = null;
      super.__get__clip().canDrop = false;
   }
   function init() /*: 6 */
   {
      if(this._frameTimer == undefined)
      {
         this._frameTimer = new FrameTimer();
      }
      super.__get__clip()._visible = false;
      if(this.__get__clip().loadingFinished)
      {
         this.setup(super.__get__clip());
         super.__get__clip()._visible = true;
         this.dispatchEvent({type: "Loaded", id: this._id, clip: this.__get__clip()});
         this._frameTimer.destroy();
      }
      else
      {
         this._frameTimer.setTimer(0.1, Delegate.create(this, this.init));
      }
   }
   function setup()
   {
      super.__get__clip().nextFrame();
      super.__get__clip().avatar.nextFrame();
   }
   function convertToNpcFormat(look)
   {
      var _loc1_ = new Array();
      _loc1_[0] = look[0];
      _loc1_[1] = look[2];
      _loc1_[2] = look[3];
      _loc1_[3] = 16777215;
      _loc1_[4] = 2;
      _loc1_[5] = look[4];
      _loc1_[6] = look[6];
      _loc1_[7] = look[10];
      _loc1_[8] = 0.5;
      _loc1_[9] = look[9];
      _loc1_[10] = look[8];
      _loc1_[11] = look[5];
      _loc1_[12] = look[12];
      _loc1_[13] = look[11];
      _loc1_[14] = look[7];
      _loc1_[15] = look[13];
      _loc1_[16] = look[14];
      return _loc1_;
   }
   function convertFromNpcFormat(look)
   {
      var _loc1_ = new Array();
      _loc1_[0] = look[0];
      _loc1_[1] = look[2];
      _loc1_[2] = look[3];
      _loc1_[3] = 16777215;
      _loc1_[4] = 1;
      _loc1_[5] = look[4];
      _loc1_[6] = look[6];
      _loc1_[7] = look[10];
      _loc1_[8] = 0.5;
      _loc1_[9] = look[9];
      _loc1_[10] = look[8];
      _loc1_[11] = look[5];
      _loc1_[12] = look[12];
      _loc1_[13] = look[11];
      _loc1_[14] = look[7];
      _loc1_[15] = look[13];
      _loc1_[16] = look[14];
      return _loc1_;
   }
   function updateLook(look)
   {
      var _loc3_ = look.__get__fullLook();
      if(look.__get__npcFormat())
      {
         _loc3_ = this.convertFromNpcFormat(look.__get__fullLook());
      }
      super.__get__clip().avatar.setLook(_loc3_);
      super.__get__clip().avatar.hair._visible = true;
      super.__get__clip().avatar.body.shirt._visible = true;
      super.__get__clip().avatar.body.pants._visible = true;
      super.__get__clip().avatar.leg1._visible = super.__get__clip().avatar.leg2._visible = true;
      super.__get__clip().avatar.foot1._visible = super.__get__clip().avatar.foot2._visible = true;
      if(super.__get__clip().talking)
      {
         super.__get__clip().avatar.head.mouth.gotoAndStop(this.__get__clip().avatar.mouthFrame);
      }
      super.__get__clip().avatar.hair.gotoAndStop(this.__get__clip().avatar.hairFrame);
      super.__get__clip().avatar.head.eyes.gotoAndStop(this.__get__clip().avatar.eyesFrame);
      super.__get__clip().avatar.head.marks.gotoAndStop(this.__get__clip().avatar.marksFrame);
      super.__get__clip().avatar.body.shirt.gotoAndStop(this.__get__clip().avatar.shirtFrame);
      super.__get__clip().avatar.body.pants.gotoAndStop(this.__get__clip().avatar.pantsFrame);
      if(super.__get__clip().avatar.gender == 1)
      {
         super.__get__clip().avatar.head.eyelashes._visible = false;
      }
      else
      {
         super.__get__clip().avatar.head.eyelashes._visible = true;
         super.__get__clip().avatar.head.eyelashes.gotoAndStop(1);
      }
      super.__get__clip().avatar.head.headSkin.red._alpha = 0;
      super.__get__clip().avatar.head.eyes.eyelids.red._alpha = 0;
      super.__get__clip().avatar.item.gotoAndStop(super.__get__clip().avatar.itemFrame);
      super.__get__clip().avatar.pack.gotoAndStop(super.__get__clip().avatar.packFrame);
      super.__get__clip().avatar.head.facial.gotoAndStop(super.__get__clip().avatar.facialFrame);
      super.__get__clip().avatar.body.overshirt.gotoAndStop(super.__get__clip().avatar.overshirtFrame);
      super.__get__clip().avatar.body.overpants.gotoAndStop(super.__get__clip().avatar.overpantsFrame);
      super.__get__clip().avatar.setColors();
   }
   function say(text, callback)
   {
      var _loc5_ = new MovieClipLoader();
      var _loc4_ = new Object();
      var _loc3_ = super.__get__clip()._parent.createEmptyMovieClip("sayClip" + super.__get__id(), super.__get__clip()._parent.getNextHighestDepth());
      _loc4_.onLoadInit = Delegate.create(this, this.setupSay, text, callback);
      _loc5_.addListener(_loc4_);
      _loc5_.loadClip(this.DIALOG_ASSET_PATH, _loc3_);
      trace("loading say : " + _loc3_);
   }
   function hideSay() /*: 4 */
   {
      com.greensock.TweenLite.to(this._sayClip, 0.25, {_alpha: 0, onComplete: Delegate.create(this, this.sayComplete)});
   }
   function sayComplete()
   {
   }
   function setupSay(clip, text, callback) /*: 10 3 9 0 */
   {
      var _loc4_ = 10;
      this._sayClip = clip;
      clip.label.text = text;
      clip.label.autoSize = "center";
      clip.back._x = clip.label._x + clip.label._width / 2;
      clip.back._y = clip.label._y + clip.label._height / 2;
      clip.back._width = clip.label._width + _loc4_ * 2;
      clip.back._height = clip.label._height + _loc4_ * 2;
      clip.line._y = clip._height;
      clip.line._x = clip.back._x;
      clip.line._xscale = super.__get__clip()._xscale;
      if(super.__get__clip()._xscale > 0)
      {
         clip._x = super.__get__clip()._x - clip._width;
      }
      else
      {
         clip._x = super.__get__clip()._x - clip._width * 0.5;
      }
      clip._y = super.__get__clip()._y - super.__get__clip()._height * 1.55;
      var _loc5_ = clip.line._xscale;
      clip.back._xscale = clip.back._yscale = 0;
      clip.line._xscale = clip.line._yscale = 0;
      clip.label._alpha = 0;
      com.greensock.TweenLite.to(clip.back, 0.25, {_xscale: 100, _yscale: 100});
      com.greensock.TweenLite.to(clip.line, 0.25, {_xscale: _loc5_, _yscale: 100});
      com.greensock.TweenLite.to(clip.label._alpha, 0.4, {_alpha: 100});
   }
   function nextPoint()
   {
      if(this._path.length > 0)
      {
         this.moveToPoint(<flash.geom.Point>(this._path.shift()));
      }
      else
      {
         this.reachedFinalPoint();
      }
   }
   function reachedPoint() /*: 6 */
   {
      this.dispatchEvent({type: "ReachedPoint", id: this._id, point: this._nextPoint});
      if(this._followingPath)
      {
         this.nextPoint();
      }
      else
      {
         this._movingToPoint = false;
         super.__get__clip().canDrop = false;
         super.__get__clip().reachedTargetFunction = null;
      }
   }
   function reachedFinalPoint() /*: 5 */
   {
      this.dispatchEvent({type: "ReachedFinalPoint", id: this._id, point: this._nextPoint});
      this.cancelPath();
   }
   function loadError(clip)
   {
      trace("Character :: Character Load Error : " + clip);
   }
   function set x(x)
   {
      super.__get__clip().targetX = x;
      super.__set__x(x);
   }
   function set y(y)
   {
      super.__get__clip().targetY = y;
      super.__get__clip().ground = y;
      super.__set__y(y);
   }
   function get look()
   {
      return this._look;
   }
   function set look(look)
   {
      this._look = look;
   }
}
