class entity.character.Character extends entity.MapEntity
{
   var _id;
   var _loader;
   var _loaderListener;
   var _nextPoint;
   var _path;
   var dispatchEvent;
   var _followingPath = false;
   var _look = null;
   var _movingToPoint = false;
   var CHARACTER_ASSET_PATH = "char.swf";
   function Character(clip)
   {
      super();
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
      this._loaderListener.onLoadInit = Delegate.create(this,this.init);
      this._loaderListener.onLoadError = Delegate.create(this,this.loadError);
      this._loader.addListener(this._loaderListener);
      this._loader.loadClip(this.CHARACTER_ASSET_PATH,this._clip);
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
      this._clip.canDrop = true;
      this._clip.reachedTargetFunction = Delegate.create(this,this.reachedPoint);
      this._clip.clickClipTarget({_x:targetPoint.x,_y:targetPoint.y});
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
      this._clip.reachedTargetFunction = null;
      this._nextPoint = null;
      this._clip.canDrop = false;
   }
   function init()
   {
      this.clip._visible = false;
      if(this.clip.loadingFinished)
      {
         this.setup(this.clip);
         this.clip._visible = true;
         this.dispatchEvent({type:"Loaded",id:this._id,clip:this.clip});
      }
      else
      {
         _global.setTimeout(Delegate.create(this,this.init),100);
      }
   }
   function setup()
   {
      this.clip.nextFrame();
      this.clip.avatar.nextFrame();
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
      trace("dialog : npc look : " + look);
      trace("dialog : standard look : " + _loc1_);
      return _loc1_;
   }
   function updateLook(look)
   {
      var _loc2_ = look.fullLook;
      if(look.npcFormat)
      {
         _loc2_ = this.convertFromNpcFormat(look.fullLook);
      }
      this.clip.avatar.setLook(_loc2_);
      this.clip.avatar.hair._visible = true;
      this.clip.avatar.body.shirt._visible = true;
      this.clip.avatar.body.pants._visible = true;
      this.clip.avatar.leg1._visible = this.clip.avatar.leg2._visible = true;
      this.clip.avatar.foot1._visible = this.clip.avatar.foot2._visible = true;
      if(this.clip.talking)
      {
         this.clip.avatar.head.mouth.gotoAndStop(this.clip.avatar.mouthFrame);
      }
      this.clip.avatar.hair.gotoAndStop(this.clip.avatar.hairFrame);
      this.clip.avatar.head.eyes.gotoAndStop(this.clip.avatar.eyesFrame);
      this.clip.avatar.head.marks.gotoAndStop(this.clip.avatar.marksFrame);
      this.clip.avatar.body.shirt.gotoAndStop(this.clip.avatar.shirtFrame);
      this.clip.avatar.body.pants.gotoAndStop(this.clip.avatar.pantsFrame);
      if(this.clip.avatar.gender == 1)
      {
         this.clip.avatar.head.eyelashes._visible = false;
      }
      else
      {
         this.clip.avatar.head.eyelashes._visible = true;
         this.clip.avatar.head.eyelashes.gotoAndStop(1);
      }
      this.clip.avatar.head.headSkin.red._alpha = 0;
      this.clip.avatar.head.eyes.eyelids.red._alpha = 0;
      this.clip.avatar.item.gotoAndStop(this.clip.avatar.itemFrame);
      this.clip.avatar.pack.gotoAndStop(this.clip.avatar.packFrame);
      this.clip.avatar.head.facial.gotoAndStop(this.clip.avatar.facialFrame);
      this.clip.avatar.body.overshirt.gotoAndStop(this.clip.avatar.overshirtFrame);
      this.clip.avatar.body.overpants.gotoAndStop(this.clip.avatar.overpantsFrame);
      this.clip.avatar.setColors();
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
         this._clip.canDrop = false;
         this._clip.reachedTargetFunction = null;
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
      this._clip.targetX = x;
      this._clip._x = x;
   }
   function set y(y)
   {
      this._clip.targetY = y;
      this._clip._y = y;
      this._clip.ground = y;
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
