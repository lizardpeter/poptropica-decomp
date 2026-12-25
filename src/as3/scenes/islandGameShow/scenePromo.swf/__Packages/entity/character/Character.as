class entity.character.Character extends entity.DisplayEntity
{
   var _followingPath = false;
   var _look = null;
   var _movingToPoint = false;
   var CHARACTER_ASSET_PATH = "char.swf";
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
      if(this._look != undefined)
      {
         this.updateLook(this._look);
      }
   }
   function convertToNpcFormat(look)
   {
      var _loc1_ = new Array();
      _loc1_[0] = look[0];
      _loc1_[1] = look[1];
      _loc1_[2] = look[2];
      _loc1_[3] = look[5];
      _loc1_[4] = look[11];
      _loc1_[5] = look[6];
      _loc1_[6] = look[14];
      _loc1_[7] = look[10];
      _loc1_[8] = look[9];
      _loc1_[9] = look[7];
      _loc1_[10] = look[13];
      _loc1_[11] = look[12];
      _loc1_[12] = look[15];
      _loc1_[13] = look[16];
      return _loc1_;
   }
   function convertFromNpcFormat(look)
   {
      var _loc1_ = new Array();
      _loc1_[0] = look[0];
      _loc1_[1] = look[1];
      _loc1_[2] = look[2];
      _loc1_[3] = 16777215;
      _loc1_[4] = 1;
      _loc1_[5] = look[3];
      _loc1_[6] = look[5];
      _loc1_[7] = look[9];
      _loc1_[8] = 0.5;
      _loc1_[9] = look[8];
      _loc1_[10] = look[7];
      _loc1_[11] = look[4];
      _loc1_[12] = look[11];
      _loc1_[13] = look[10];
      _loc1_[14] = look[6];
      _loc1_[15] = look[12];
      _loc1_[16] = look[13];
      return _loc1_;
   }
   function updateLook(look)
   {
      if(look.__get__npcFormat())
      {
         this._look = new entity.character.Look();
         this._look.__set__fullLook(this.convertFromNpcFormat(look.__get__fullLook()));
      }
      else
      {
         this._look = look;
      }
      super.__get__clip().avatar.setLook(this._look.__get__fullLook());
      super.__get__clip().avatar.hair._visible = true;
      super.__get__clip().avatar.body.shirt._visible = true;
      super.__get__clip().avatar.body.pants._visible = true;
      super.__get__clip().avatar.leg1._visible = super.__get__clip().avatar.leg2._visible = true;
      super.__get__clip().avatar.foot1._visible = super.__get__clip().avatar.foot2._visible = true;
      if(super.__get__clip().talking)
      {
         super.__get__clip().avatar.head.mouth.gotoAndStop(this.__get__clip().avatar.mouthFrame);
      }
      super.__get__clip().avatar.hair.gotoAndStop(this._look.__get__hair());
      super.__get__clip().avatar.head.eyes.gotoAndStop(this._look.__get__eyes());
      super.__get__clip().avatar.head.marks.gotoAndStop(this._look.__get__shirt());
      super.__get__clip().avatar.body.shirt.gotoAndStop(this._look.__get__shirt());
      super.__get__clip().avatar.body.pants.gotoAndStop(this._look.__get__pants());
      if(this._look.__get__gender() == 1)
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
      super.__get__clip().avatar.item.gotoAndStop(this._look.__get__item());
      super.__get__clip().avatar.pack.gotoAndStop(this._look.__get__pack());
      super.__get__clip().avatar.head.facial.gotoAndStop(this._look.__get__facial());
      super.__get__clip().avatar.body.overshirt.gotoAndStop(this._look.__get__overshirt());
      super.__get__clip().avatar.body.overpants.gotoAndStop(this._look.__get__overpants());
      super.__get__clip().avatar.setColors();
   }
   function stun()
   {
      this._clip.speed = 0;
      this._clip.avatar.gotoAndPlay("dizzy");
   }
   function knockBack(x, y, spin, sound) /*: 7 6 5 3 4 */
   {
      if(this._clip.charState != "smashed" && !this._clip.hurting)
      {
         this._clip.hurting = true;
         this._clip.ground = this._clip._parent.baseGround;
         this._clip.jumping = true;
         this._clip.charState = "jump";
         this._clip.avatar.gotoAndPlay("hurt");
         if(x != undefined)
         {
            this._clip.speed = x;
         }
         if(y != undefined)
         {
            this._clip.vSpeed = y;
         }
         if(spin != undefined)
         {
            this._clip.spin = spin;
         }
         if(sound != undefined)
         {
            _root.showSound(sound, this._clip._x, this._clip._y - 50);
         }
      }
   }
   function talk(begin)
   {
      if(begin == undefined)
      {
         begin = true;
      }
      if(begin)
      {
         super.__get__clip().talking = true;
         super.__get__clip().avatar.head.mouth.gotoAndStop("talk");
         super.__get__clip().avatar.head.eyes.pupils.gotoAndStop(2);
      }
      else
      {
         super.__get__clip().talking = false;
         super.__get__clip().avatar.head.mouth.gotoAndStop(super.__get__clip().avatar.mouthFrame);
         super.__get__clip().avatar.head.eyes.pupils.gotoAndStop(1);
      }
   }
   function removeDefaultInteraction()
   {
      delete super.__get__clip().onRollOver;
      delete super.__get__clip().onPress;
   }
   function removeDefault()
   {
      this.removeDefaultInteraction();
      delete super.__get__clip().onEnterFrame;
   }
   function syncLookFromAvatar()
   {
      this._look = new entity.character.Look();
      this._look.__set__gender(super.__get__clip().avatar.gender);
      this._look.__set__skinColor(super.__get__clip().avatar.skinColor);
      this._look.__set__hairColor(super.__get__clip().avatar.hairColor);
      this._look.__set__lineColor(super.__get__clip().avatar.lineColor);
      this._look.__set__eyelidPosition(super.__get__clip().avatar.eyelidsPos);
      this._look.__set__eyes(super.__get__clip().avatar.eyesFrame);
      this._look.__set__marks(super.__get__clip().avatar.marksFrame);
      this._look.__set__pants(super.__get__clip().avatar.pantsFrame);
      this._look.__set__lineWidth(super.__get__clip().avatar.lineWidth);
      this._look.__set__shirt(super.__get__clip().avatar.shirtFrame);
      this._look.__set__hair(super.__get__clip().avatar.hairFrame);
      this._look.__set__mouth(super.__get__clip().avatar.mouthFrame);
      this._look.__set__item(super.__get__clip().avatar.itemFrame);
      this._look.__set__pack(super.__get__clip().avatar.packFrame);
      this._look.__set__facial(super.__get__clip().avatar.facialFrame);
      this._look.__set__overshirt(super.__get__clip().avatar.overshirtFrame);
      this._look.__set__overpants(super.__get__clip().avatar.overpantsFrame);
      this._look.__set__mouth(super.__get__clip().avatar.mouthFrame);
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
