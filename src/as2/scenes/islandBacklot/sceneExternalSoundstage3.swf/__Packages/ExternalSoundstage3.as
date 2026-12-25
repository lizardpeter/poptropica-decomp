class ExternalSoundstage3 extends BacklotScene
{
   function ExternalSoundstage3(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(1137);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("External Soundstage 3");
      super.__set__roomNo(793);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._player.__get__clip().avatar.FunBrain_so.data.backlot_prevScene = _root.desc;
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.followCursor);
      super.__get__sceneContainer().cactus.onRollOver = _root.useArrow;
      super.__get__sceneContainer().cactus.onRelease = Delegate.create(this, this.cactusOnRelease);
      super.__get__sceneContainer().paperhit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().paperhit.onRelease = Delegate.create(this, this.paperhitOnRelease);
      super.__get__sceneContainer().ketchuphit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().ketchuphit.onRelease = Delegate.create(this, this.ketchuphitOnRelease);
      super.__get__sceneContainer().mustardhit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().mustardhit.onRelease = Delegate.create(this, this.mustardhitOnRelease);
      if(super.__get__avatar().checkEvent("backlot_didWesternFilm"))
      {
         super.__get__sceneContainer().flashingLight._visible = false;
      }
   }
   function followCursor()
   {
      var _loc5_ = Math.atan((this._player.__get__clip()._y - super.__get__sceneContainer().pupil1._y) / (this._player.__get__clip()._x - super.__get__sceneContainer().pupil1._x));
      var _loc3_ = 180 * _loc5_ / 3.141592653589793;
      if(this._player.__get__clip()._x - super.__get__sceneContainer().pupil1._x >= 0)
      {
         _loc5_ += 3.141592653589793;
         _loc3_ += 180;
      }
      super.__get__sceneContainer().pupil1._rotation = _loc3_;
      var _loc6_ = Math.atan((this._player.__get__clip()._y - super.__get__sceneContainer().pupil2._y) / (this._player.__get__clip()._x - super.__get__sceneContainer().pupil2._x));
      var _loc4_ = 180 * _loc6_ / 3.141592653589793;
      if(this._player.__get__clip()._x - super.__get__sceneContainer().pupil2._x >= 0)
      {
         _loc4_ += 180;
      }
      super.__get__sceneContainer().pupil2._rotation = _loc4_;
   }
   function cactusOnRelease()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().cactus._x + 30, super.__get__sceneContainer().cactus._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.moveCactus));
   }
   function moveCactus()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      if(this._player.__get__clip()._xscale < 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      super.__get__sceneContainer().cactus.gotoAndPlay(2);
      super.__get__timer().setTimer(0.6, Delegate.create(this, this.sayOuch));
   }
   function sayOuch()
   {
      this._player.__get__clip().avatar.gotoAndPlay("duck");
      _root.takeClick._visible = false;
   }
   function paperhitOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().paperhit._x, super.__get__sceneContainer().paperhit._y));
      super.__get__sceneContainer().paper1.gotoAndPlay(2);
   }
   function ketchuphitOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().ketchuphit._x, super.__get__sceneContainer().ketchuphit._y));
      super.__get__sceneContainer().ketchup.gotoAndPlay(2);
   }
   function mustardhitOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().mustardhit._x, super.__get__sceneContainer().mustardhit._y));
      super.__get__sceneContainer().mustard.gotoAndPlay(2);
   }
}
