class ExternalSoundstage3 extends BacklotScene
{
   var _player;
   function ExternalSoundstage3(container, base)
   {
      super(container,base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.panBoundingBox;
      super.baseGround = 1137;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "External Soundstage 3";
      super.roomNo = 793;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._player.clip.avatar.FunBrain_so.data.backlot_prevScene = _root.desc;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.followCursor);
      super.sceneContainer.cactus.onRollOver = _root.useArrow;
      super.sceneContainer.cactus.onRelease = Delegate.create(this,this.cactusOnRelease);
      super.sceneContainer.paperhit.onRollOver = _root.useArrow;
      super.sceneContainer.paperhit.onRelease = Delegate.create(this,this.paperhitOnRelease);
      super.sceneContainer.ketchuphit.onRollOver = _root.useArrow;
      super.sceneContainer.ketchuphit.onRelease = Delegate.create(this,this.ketchuphitOnRelease);
      super.sceneContainer.mustardhit.onRollOver = _root.useArrow;
      super.sceneContainer.mustardhit.onRelease = Delegate.create(this,this.mustardhitOnRelease);
      if(super.avatar.checkEvent("backlot_didWesternFilm"))
      {
         super.sceneContainer.flashingLight._visible = false;
      }
   }
   function followCursor()
   {
      var _loc5_ = Math.atan((this._player.clip._y - super.sceneContainer.pupil1._y) / (this._player.clip._x - super.sceneContainer.pupil1._x));
      var _loc3_ = 180 * _loc5_ / 3.141592653589793;
      if(this._player.clip._x - super.sceneContainer.pupil1._x >= 0)
      {
         _loc5_ += 3.141592653589793;
         _loc3_ += 180;
      }
      super.sceneContainer.pupil1._rotation = _loc3_;
      var _loc6_ = Math.atan((this._player.clip._y - super.sceneContainer.pupil2._y) / (this._player.clip._x - super.sceneContainer.pupil2._x));
      var _loc4_ = 180 * _loc6_ / 3.141592653589793;
      if(this._player.clip._x - super.sceneContainer.pupil2._x >= 0)
      {
         _loc4_ += 180;
      }
      super.sceneContainer.pupil2._rotation = _loc4_;
   }
   function cactusOnRelease()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.cactus._x + 30,super.sceneContainer.cactus._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.moveCactus));
   }
   function moveCactus()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(this._player.clip._xscale < 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      super.sceneContainer.cactus.gotoAndPlay(2);
      super.timer.setTimer(0.6,Delegate.create(this,this.sayOuch));
   }
   function sayOuch()
   {
      this._player.clip.avatar.gotoAndPlay("duck");
      _root.takeClick._visible = false;
   }
   function paperhitOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.paperhit._x,super.sceneContainer.paperhit._y));
      super.sceneContainer.paper1.gotoAndPlay(2);
   }
   function ketchuphitOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.ketchuphit._x,super.sceneContainer.ketchuphit._y));
      super.sceneContainer.ketchup.gotoAndPlay(2);
   }
   function mustardhitOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.mustardhit._x,super.sceneContainer.mustardhit._y));
      super.sceneContainer.mustard.gotoAndPlay(2);
   }
}
