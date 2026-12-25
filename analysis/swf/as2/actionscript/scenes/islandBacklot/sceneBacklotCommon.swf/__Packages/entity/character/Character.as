class entity.character.Character extends entity.DisplayEntity
{
   var _frameTimer;
   var _id;
   var _loader;
   var _loaderListener;
   var _nextPoint;
   var _path;
   var clip;
   var dispatchEvent;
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
      super.clip = clip;
   }
   function destroy()
   {
      delete super.clip.onPress;
      delete super.clip.onRelease;
      delete super.clip.onRollOver;
      delete super.clip.onEnterFrame;
      delete super.clip.avatar.onEnterFrame;
      super.clip._visible = false;
      super.clip.removeMovieClip();
      this._path = null;
      super.clip = null;
      this._loader = null;
      this._loaderListener = null;
      this._look = null;
   }
   function load(creature)
   {
      this._loaded = false;
      var _loc4_ = {onLoadError:function(mc, errCode, httpStatus)
      {
         trace("Character: err " + errCode + " loading " + mc);
      },onLoadStart:function(mc)
      {
         trace("Character: loading has begun for " + mc);
      },onLoadProgress:function(mc, bytesLoaded, bytesTotal)
      {
         var _loc1_ = Math.round(100 * bytesLoaded / bytesTotal);
      },onLoadComplete:function(mc, httpStatus)
      {
         trace("Character completed loading " + mc);
      }};
      _loc4_.onLoadInit = Delegate.create(this,this.init);
      this._loader = new MovieClipLoader();
      this._loader.addListener(_loc4_);
      trace("Character :: load character into : " + super.clip);
      var _loc5_ = !creature ? this.CHARACTER_ASSET_PATH : "creature.swf";
      trace("Character::load() cancheck? " + typeof _root.isChromeBrowser + " isChrome? " + _root.isChromeBrowser);
      if(!_root.isChromeBrowser)
      {
      }
      trace("Character :: will load " + _loc5_);
      var _loc6_ = this._loader.loadClip(_loc5_,super.clip);
      trace(this._loader + " reports " + (!_loc6_ ? "bad" : "good") + " load, listener supposed to be " + _loc4_);
      super.clip._visible = false;
   }
   function followPath(path)
   {
      this._path = path.slice();
      this._followingPath = true;
      this.nextPoint();
   }
   function moveToPoint(targetPoint)
   {
      this._nextPoint = targetPoint;
      this._movingToPoint = true;
      super.clip.canDrop = true;
      super.clip.reachedTargetFunction = Delegate.create(this,this.reachedPoint);
      super.clip.clickClipTarget({_x:targetPoint.x,_y:targetPoint.y});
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
         this.followPath([this._nextPoint,targetPoint]);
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
      super.clip.reachedTargetFunction = null;
      this._nextPoint = null;
      super.clip.canDrop = false;
   }
   function init()
   {
      trace("Character :: init : clip.loadingFinished : " + this.clip.loadingFinished + " super.clip : " + super.clip);
      if(this instanceof entity.character.Npc)
      {
         super.clip.npc = true;
      }
      if(this._frameTimer == undefined)
      {
         this._frameTimer = new FrameTimer();
      }
      super.clip._visible = false;
      if(this.clip.loadingFinished)
      {
         this.setup(super.clip);
         super.clip._visible = true;
         this.dispatchEvent({type:"Loaded",id:this._id,clip:this.clip});
         this._frameTimer.destroy();
      }
      else
      {
         this._frameTimer.setTimer(0.1,Delegate.create(this,this.init));
      }
   }
   function setup()
   {
      this._loaded = true;
      super.clip.nextFrame();
      super.clip.avatar.nextFrame();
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
         if(look.npcFormat)
         {
            this._look = new entity.character.Look();
            this._look.fullLook = this.convertFromNpcFormat(look.fullLook);
         }
         else
         {
            this._look = look;
         }
      }
      super.clip.avatar.setLook(this._look.fullLook);
      super.clip.avatar.hair._visible = true;
      super.clip.avatar.body.shirt._visible = true;
      super.clip.avatar.body.pants._visible = true;
      super.clip.avatar.leg1._visible = super.clip.avatar.leg2._visible = true;
      super.clip.avatar.foot1._visible = super.clip.avatar.foot2._visible = true;
      if(super.clip.talking)
      {
         super.clip.avatar.head.mouth.gotoAndStop(this.clip.avatar.mouthFrame);
      }
      super.clip.avatar.loadPart("hair",super.clip.avatar.hairFrame);
      super.clip.avatar.head.eyes.gotoAndStop(super.clip.avatar.eyesFrame);
      super.clip.avatar.loadPart("marks",super.clip.avatar.marksFrame);
      super.clip.avatar.loadPart("shirt",super.clip.avatar.shirtFrame);
      super.clip.avatar.loadPart("pants",super.clip.avatar.pantsFrame);
      if(super.clip.avatar.gender == 1)
      {
         super.clip.avatar.head.eyelashes._visible = false;
      }
      else
      {
         super.clip.avatar.head.eyelashes._visible = true;
         super.clip.avatar.head.eyelashes.gotoAndStop(1);
      }
      super.clip.avatar.head.headSkin.red._alpha = 0;
      super.clip.avatar.head.eyes.eyelids.red._alpha = 0;
      super.clip.avatar.loadPart("item",super.clip.avatar.itemFrame);
      super.clip.avatar.loadPart("pack",super.clip.avatar.packFrame);
      super.clip.avatar.loadPart("facial",super.clip.avatar.facialFrame);
      super.clip.avatar.loadPart("overshirt",super.clip.avatar.overshirtFrame);
      super.clip.avatar.loadPart("overpants",super.clip.avatar.overpantsFrame);
      super.clip.avatar.setColors();
   }
   function stun()
   {
      super.clip.speed = 0;
      super.clip.avatar.gotoAndPlay("dizzy");
   }
   function halt()
   {
      super.clip.speed = 0;
      super.clip.vSpeed = 0;
   }
   function knockBack(x, y, spin, sound)
   {
      if(super.clip.charState != "smashed" && !super.clip.hurting)
      {
         super.clip.hurting = true;
         super.clip.ground = super.clip._parent.baseGround;
         super.clip.jumping = true;
         super.clip.charState = "jump";
         super.clip.avatar.gotoAndPlay("hurt");
         if(x != undefined)
         {
            super.clip.speed = x;
         }
         if(y != undefined)
         {
            super.clip.vSpeed = y;
         }
         if(spin != undefined)
         {
            super.clip.spin = spin;
         }
         if(sound != undefined)
         {
            _root.showSound(sound,super.clip._x,super.clip._y - 50);
         }
      }
   }
   function talk(begin)
   {
      trace("engage : " + super.clip + " : " + begin);
      if(begin == undefined)
      {
         begin = true;
      }
      if(begin)
      {
         super.clip.talking = true;
         super.clip.avatar.head.mouth.gotoAndStop("talk");
         super.clip.avatar.head.eyes.pupils.gotoAndStop(2);
      }
      else
      {
         super.clip.talking = false;
         super.clip.avatar.head.mouth.gotoAndStop(super.clip.avatar.mouthFrame);
         super.clip.avatar.head.eyes.pupils.gotoAndStop(1);
      }
   }
   function removeDefaultInteraction()
   {
      this._savedRollOver = super.clip.onRollOver;
      this._savedPress = super.clip.onPress;
      delete super.clip.onRollOver;
      delete super.clip.onPress;
   }
   function removeDefault()
   {
      this.removeDefaultInteraction();
      this._savedEnterFrame = super.clip.onEnterFrame;
      delete super.clip.onEnterFrame;
   }
   function restoreDefault()
   {
      super.clip.onRollOver = this._savedRollOver;
      super.clip.onPress = this._savedPress;
      super.clip.onEnterFrame = this._savedEnterFrame;
   }
   function syncLookFromAvatar()
   {
      this._look = new entity.character.Look();
      this._look.gender = super.clip.avatar.gender;
      this._look.skinColor = super.clip.avatar.skinColor;
      this._look.hairColor = super.clip.avatar.hairColor;
      this._look.lineColor = super.clip.avatar.lineColor;
      this._look.eyelidPosition = super.clip.avatar.eyelidsPos;
      this._look.eyes = super.clip.avatar.eyesFrame;
      this._look.marks = super.clip.avatar.marksFrame;
      this._look.pants = super.clip.avatar.pantsFrame;
      this._look.lineWidth = super.clip.avatar.lineWidth;
      this._look.shirt = super.clip.avatar.shirtFrame;
      this._look.hair = super.clip.avatar.hairFrame;
      this._look.mouth = super.clip.avatar.mouthFrame;
      this._look.item = super.clip.avatar.itemFrame;
      this._look.pack = super.clip.avatar.packFrame;
      this._look.facial = super.clip.avatar.facialFrame;
      this._look.overshirt = super.clip.avatar.overshirtFrame;
      this._look.overpants = super.clip.avatar.overpantsFrame;
      this._look.mouth = super.clip.avatar.mouthFrame;
   }
   function nextPoint()
   {
      if(this._path.length > 0)
      {
         this.moveToPoint(flash.geom.Point(this._path.shift()));
      }
      else
      {
         this.reachedFinalPoint();
      }
   }
   function reachedPoint()
   {
      this.dispatchEvent({type:"ReachedPoint",id:this._id,point:this._nextPoint});
      if(this._followingPath)
      {
         this.nextPoint();
      }
      else
      {
         this._movingToPoint = false;
         super.clip.canDrop = false;
         super.clip.reachedTargetFunction = null;
      }
   }
   function reachedFinalPoint()
   {
      this.dispatchEvent({type:"ReachedFinalPoint",id:this._id,point:this._nextPoint});
      this.cancelPath();
   }
   function loadError(clip)
   {
      trace("Character :: Character Load Error : " + clip);
   }
   function set x(x)
   {
      super.clip.targetX = x;
      super.x = x;
   }
   function set y(y)
   {
      super.clip.targetY = y;
      super.clip.ground = y;
      super.y = y;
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
