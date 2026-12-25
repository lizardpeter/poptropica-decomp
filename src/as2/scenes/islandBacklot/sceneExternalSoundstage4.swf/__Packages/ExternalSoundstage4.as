class ExternalSoundstage4 extends BacklotScene
{
   function ExternalSoundstage4(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(1132);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("External Soundstage 4");
      super.__set__roomNo(794);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().bus_mc, true);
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
      super.__get__sceneContainer().jack_mc.onRollOver = _root.useArrow;
      super.__get__sceneContainer().jack_mc.onRelease = Delegate.create(this, this.jackOnRelease);
      super.__get__sceneContainer().handlehit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().handlehit.onRelease = Delegate.create(this, this.handleOnRelease);
      if(super.__get__avatar().checkEvent("backlot_completeSoundstage4"))
      {
         super.__get__sceneContainer().flashingLight._visible = false;
      }
   }
   function handleOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().handlehit._x, super.__get__sceneContainer().handlehit._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.handleMove));
   }
   function handleMove()
   {
      super.__get__sceneContainer().lift_mc.play();
   }
   function jackOnRelease()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().jack_mc._x + 30, super.__get__sceneContainer().jack_mc._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.jackMove));
   }
   function jackMove()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      if(this._player.__get__clip()._xscale < 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      super.__get__sceneContainer().jack_mc.gotoAndPlay(2);
      super.__get__timer().setTimer(0.3, Delegate.create(this, this.busMove));
   }
   function busMove()
   {
      super.__get__sceneContainer().bus_mc.by = super.__get__sceneContainer().bus_mc._y;
      super.__get__sceneContainer().bus_mc.t = random(3);
      super.__get__sceneContainer().bus_mc.maxMag = super.__get__sceneContainer().bus_mc.mag = 6;
      super.__get__sceneContainer().bus_mc.onEnterFrame = function()
      {
         this.t += 0.7853981633974483;
         this._y = this.by - Math.abs(this.mag * Math.sin(this.t));
         this.mag -= 0.4;
         if(this.mag <= 0)
         {
            this.mag = 3;
         }
         if(this.t > 25.132741228718345)
         {
            this.t = 0;
            this.mag = this.maxMag;
            delete this.onEnterFrame;
            this._parent.jack_mc.gotoAndPlay("end");
            _root.takeClick._visible = false;
         }
      };
   }
}
