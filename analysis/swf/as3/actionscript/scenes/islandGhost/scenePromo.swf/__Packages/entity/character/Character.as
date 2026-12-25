class entity.character.Character extends entity.DisplayEntity
{
   var _clip;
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
   var CHARACTER_ASSET_PATH = "char.swf";
   function Character(clip)
   {
      super.clip = clip;
      mx.events.EventDispatcher.initialize(this);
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
   function load()
   {
      this._loader = new MovieClipLoader();
      this._loaderListener = new Object();
      this._loaderListener.onLoadInit = Delegate.create(this,this.init);
      this._loaderListener.onLoadError = Delegate.create(this,this.loadError);
      this._loader.addListener(this._loaderListener);
      this._loader.loadClip(this.CHARACTER_ASSET_PATH,super.clip);
      this._clip._visible = false;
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
      if(look.npcFormat)
      {
         this._look = new entity.character.Look();
         this._look.fullLook = this.convertFromNpcFormat(look.fullLook);
      }
      else
      {
         this._look = look;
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
      super.clip.avatar.hair.gotoAndStop(this._look.hair);
      super.clip.avatar.head.eyes.gotoAndStop(this._look.eyes);
      super.clip.avatar.head.marks.gotoAndStop(this._look.shirt);
      super.clip.avatar.body.shirt.gotoAndStop(this._look.shirt);
      super.clip.avatar.body.pants.gotoAndStop(this._look.pants);
      if(this._look.gender == 1)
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
      super.clip.avatar.item.gotoAndStop(this._look.item);
      super.clip.avatar.pack.gotoAndStop(this._look.pack);
      super.clip.avatar.head.facial.gotoAndStop(this._look.facial);
      super.clip.avatar.body.overshirt.gotoAndStop(this._look.overshirt);
      super.clip.avatar.body.overpants.gotoAndStop(this._look.overpants);
      super.clip.avatar.setColors();
   }
   function stun()
   {
      this._clip.speed = 0;
      this._clip.avatar.gotoAndPlay("dizzy");
   }
   function knockBack(x, y, spin, sound)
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
            _root.showSound(sound,this._clip._x,this._clip._y - 50);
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
      delete super.clip.onRollOver;
      delete super.clip.onPress;
   }
   function removeDefault()
   {
      this.removeDefaultInteraction();
      delete super.clip.onEnterFrame;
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
}
