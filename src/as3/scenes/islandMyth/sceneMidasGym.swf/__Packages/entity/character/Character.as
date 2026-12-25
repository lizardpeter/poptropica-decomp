class entity.character.Character extends entity.DisplayEntity
{
   var _followingPath = false;
   var _look = null;
   var _movingToPoint = false;
   var _loaded = false;
   var _savedEnterFrame = null;
   var _savedRollOver = null;
   var _savedPress = null;
   var CHARACTER_ASSET_PATH = "char.swf";
   function Character(clip)
   {
      super();
      super.__set__clip(clip);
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
   function load(creature) /*: 13 12 */
   {
      this._loaded = false;
      var _loc4_ = {onLoadError: function(mc, errCode, httpStatus)
      {
         trace("Character: err " + errCode + " loading " + mc);
      }, onLoadStart: function(mc)
      {
         trace("Character: loading has begun for " + mc);
      }, onLoadProgress: function(mc, bytesLoaded, bytesTotal) /*: 4 0 3 2 */
      {
         var _loc1_ = Math.round(100 * bytesLoaded / bytesTotal);
      }, onLoadComplete: function(mc, httpStatus)
      {
         trace("Character completed loading " + mc);
      }};
      _loc4_.onLoadInit = Delegate.create(this, this.init);
      this._loader = new MovieClipLoader();
      this._loader.addListener(_loc4_);
      trace("Character :: load character into : " + super.__get__clip());
      var _loc5_ = creature ? "creature.swf" : this.CHARACTER_ASSET_PATH;
      trace("Character::load() cancheck? " + typeof _root.isChromeBrowser + " isChrome? " + _root.isChromeBrowser);
      if(_root.isChromeBrowser)
      {
      }
      trace("Character :: will load " + _loc5_);
      var _loc6_ = this._loader.loadClip(_loc5_, super.__get__clip());
      trace(this._loader + " reports " + (_loc6_ ? "good" : "bad") + " load, listener supposed to be " + _loc4_);
      super.__get__clip()._visible = false;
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
      trace("Character :: init : clip.loadingFinished : " + this.__get__clip().loadingFinished + " super.clip : " + super.__get__clip());
      if(this instanceof entity.character.Npc)
      {
         super.__get__clip().npc = true;
      }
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
      this._loaded = true;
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
      if(look[14])
      {
         _loc1_[3] = look[14];
      }
      else
      {
         _loc1_[3] = look[1];
      }
      _loc1_[4] = 1;
      _loc1_[5] = look[3];
      _loc1_[6] = look[5];
      _loc1_[7] = look[9];
      _loc1_[8] = 4;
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
      if(look != undefined)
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
      super.__get__clip().avatar.loadPart("hair", super.__get__clip().avatar.hairFrame);
      super.__get__clip().avatar.head.eyes.gotoAndStop(super.__get__clip().avatar.eyesFrame);
      super.__get__clip().avatar.loadPart("marks", super.__get__clip().avatar.marksFrame);
      super.__get__clip().avatar.loadPart("shirt", super.__get__clip().avatar.shirtFrame);
      super.__get__clip().avatar.loadPart("pants", super.__get__clip().avatar.pantsFrame);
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
      super.__get__clip().avatar.loadPart("item", super.__get__clip().avatar.itemFrame);
      super.__get__clip().avatar.loadPart("pack", super.__get__clip().avatar.packFrame);
      super.__get__clip().avatar.loadPart("facial", super.__get__clip().avatar.facialFrame);
      super.__get__clip().avatar.loadPart("overshirt", super.__get__clip().avatar.overshirtFrame);
      super.__get__clip().avatar.loadPart("overpants", super.__get__clip().avatar.overpantsFrame);
      super.__get__clip().avatar.setColors();
   }
   function stun()
   {
      super.__get__clip().speed = 0;
      super.__get__clip().avatar.gotoAndPlay("dizzy");
   }
   function halt()
   {
      super.__get__clip().speed = 0;
      super.__get__clip().vSpeed = 0;
   }
   function knockBack(x, y, spin, sound) /*: 7 6 5 3 4 */
   {
      if(super.__get__clip().charState != "smashed" && !super.__get__clip().hurting)
      {
         super.__get__clip().hurting = true;
         super.__get__clip().ground = super.__get__clip()._parent.baseGround;
         super.__get__clip().jumping = true;
         super.__get__clip().charState = "jump";
         super.__get__clip().avatar.gotoAndPlay("hurt");
         if(x != undefined)
         {
            super.__get__clip().speed = x;
         }
         if(y != undefined)
         {
            super.__get__clip().vSpeed = y;
         }
         if(spin != undefined)
         {
            super.__get__clip().spin = spin;
         }
         if(sound != undefined)
         {
            _root.showSound(sound, super.__get__clip()._x, super.__get__clip()._y - 50);
         }
      }
   }
   function talk(begin)
   {
      trace("engage : " + super.__get__clip() + " : " + begin);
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
      this._savedRollOver = super.__get__clip().onRollOver;
      this._savedPress = super.__get__clip().onPress;
      delete super.__get__clip().onRollOver;
      delete super.__get__clip().onPress;
   }
   function removeDefault()
   {
      this.removeDefaultInteraction();
      this._savedEnterFrame = super.__get__clip().onEnterFrame;
      delete super.__get__clip().onEnterFrame;
   }
   function restoreDefault()
   {
      super.__get__clip().onRollOver = this._savedRollOver;
      super.__get__clip().onPress = this._savedPress;
      super.__get__clip().onEnterFrame = this._savedEnterFrame;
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
   function get loaded()
   {
      return this._loaded;
   }
}
