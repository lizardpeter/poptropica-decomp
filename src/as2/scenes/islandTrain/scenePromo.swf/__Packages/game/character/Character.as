class game.character.Character
{
   var _followingPath = false;
   var _look = null;
   var _movingToPoint = false;
   var CHARACTER_ASSET_PATH = "char.swf";
   function Character(clip)
   {
      this._clip = clip;
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      delete this._clip.onPress;
      delete this._clip.onRelease;
      delete this._clip.onRollOver;
      delete this._clip.onEnterFrame;
      delete this._clip.avatar.onEnterFrame;
      this._clip._visible = false;
      this._clip.removeMovieClip();
      this._path = null;
      this._clip = null;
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
      this._loader.loadClip(this.CHARACTER_ASSET_PATH, this._clip);
      this._clip._visible = false;
   }
   function followPath(path)
   {
      this._path = path.slice();
      this._followingPath = true;
      this.nextPoint();
   }
   function moveToPoint(targetPoint) /*: 5 2 */
   {
      this._nextPoint = targetPoint;
      this._movingToPoint = true;
      this._clip.reachedTargetFunction = Delegate.create(this, this.reachedPoint);
      this._clip.clickClipTarget({_x: targetPoint.x, _y: targetPoint.y});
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
      this._clip.reachedTargetFunction = null;
      this._nextPoint = null;
   }
   function init() /*: 6 */
   {
      this.__get__clip()._visible = false;
      if(this.__get__clip().loadingFinished)
      {
         this.setup(this.__get__clip());
         this.__get__clip()._visible = true;
         this.dispatchEvent({type: "Loaded", id: this._id, clip: this.__get__clip()});
      }
      else
      {
         _global.setTimeout(Delegate.create(this, this.init), 100);
      }
   }
   function setup()
   {
      this.__get__clip().nextFrame();
      this.__get__clip().avatar.nextFrame();
   }
   function updateLook(look)
   {
      var _loc2_ = new Array();
      _loc2_[0] = look[0];
      _loc2_[1] = look[2];
      _loc2_[2] = look[3];
      _loc2_[5] = look[4];
      _loc2_[6] = look[6];
      _loc2_[7] = look[10];
      _loc2_[9] = look[9];
      _loc2_[10] = look[8];
      _loc2_[11] = look[5];
      _loc2_[12] = look[12];
      _loc2_[13] = look[11];
      _loc2_[14] = look[7];
      _loc2_[15] = look[13];
      _loc2_[16] = look[14];
      this.__get__clip().avatar.setLook(_loc2_);
      this.__get__clip().avatar.hair._visible = true;
      this.__get__clip().avatar.body.shirt._visible = true;
      this.__get__clip().avatar.body.pants._visible = true;
      this.__get__clip().avatar.leg1._visible = this.__get__clip().avatar.leg2._visible = true;
      this.__get__clip().avatar.foot1._visible = this.__get__clip().avatar.foot2._visible = true;
      if(this.__get__clip().talking)
      {
         this.__get__clip().avatar.head.mouth.gotoAndStop(this.__get__clip().avatar.mouthFrame);
      }
      this.__get__clip().avatar.loadPart("hair", this.__get__clip().avatar.hairFrame);
      this.__get__clip().avatar.head.eyes.gotoAndStop(this.__get__clip().avatar.eyesFrame);
      this.__get__clip().avatar.loadPart("marks", this.__get__clip().avatar.marksFrame);
      this.__get__clip().avatar.loadPart("shirt", this.__get__clip().avatar.shirtFrame);
      this.__get__clip().avatar.loadPart("pants", this.__get__clip().avatar.pantsFrame);
      if(this.__get__clip().avatar.gender == 1)
      {
         this.__get__clip().avatar.head.eyelashes._visible = false;
      }
      else
      {
         this.__get__clip().avatar.head.eyelashes._visible = true;
         this.__get__clip().avatar.head.eyelashes.gotoAndStop(1);
      }
      this.__get__clip().avatar.head.headSkin.red._alpha = 0;
      this.__get__clip().avatar.head.eyes.eyelids.red._alpha = 0;
      this.__get__clip().avatar.loadPart("item", this.__get__clip().avatar.itemFrame);
      this.__get__clip().avatar.loadPart("pack", this.__get__clip().avatar.packFrame);
      this.__get__clip().avatar.loadPart("facial", this.__get__clip().avatar.facialFrame);
      this.__get__clip().avatar.loadPart("overshirt", this.__get__clip().avatar.overshirtFrame);
      this.__get__clip().avatar.loadPart("overpants", this.__get__clip().avatar.overpantsFrame);
      this.__get__clip().avatar.setColors();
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
   function reachedPoint() /*: 5 */
   {
      this.dispatchEvent({type: "ReachedPoint", id: this._id, point: this._nextPoint});
      if(this._followingPath)
      {
         this.nextPoint();
      }
      else
      {
         this._movingToPoint = false;
         this._clip.reachedTargetFunction = null;
      }
   }
   function reachedFinalPoint() /*: 5 */
   {
      this.dispatchEvent({type: "ReachedFinalPoint", id: this._id, point: this._nextPoint});
      this.cancelPath();
   }
   function loadError(clip)
   {
      trace("Character :: Guest Load Error : " + clip);
   }
   function set x(x)
   {
      this._clip.targetX = x;
      this._clip._x = x;
   }
   function set y(y)
   {
      this._clip.targetY = y;
      this._clip._y = y;
      this._clip.ground = y;
   }
   function get x()
   {
      return this._clip._x;
   }
   function get y()
   {
      return this._clip._y;
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
   function get type()
   {
      return this._type;
   }
   function set type(type)
   {
      this._type = type;
   }
   function get clip()
   {
      return this._clip;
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
