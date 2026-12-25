class ExternalSoundstage4 extends BacklotScene
{
   var _parent;
   var _player;
   var _y;
   var by;
   var mag;
   var maxMag;
   var onEnterFrame;
   var t;
   function ExternalSoundstage4(container, base)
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
      super.baseGround = 1132;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "External Soundstage 4";
      super.roomNo = 794;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToBitmap(super.sceneContainer.bus_mc,true);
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
      super.sceneContainer.jack_mc.onRollOver = _root.useArrow;
      super.sceneContainer.jack_mc.onRelease = Delegate.create(this,this.jackOnRelease);
      super.sceneContainer.handlehit.onRollOver = _root.useArrow;
      super.sceneContainer.handlehit.onRelease = Delegate.create(this,this.handleOnRelease);
      if(super.avatar.checkEvent("backlot_completeSoundstage4"))
      {
         super.sceneContainer.flashingLight._visible = false;
      }
   }
   function handleOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.handlehit._x,super.sceneContainer.handlehit._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.handleMove));
   }
   function handleMove()
   {
      super.sceneContainer.lift_mc.play();
   }
   function jackOnRelease()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.jack_mc._x + 30,super.sceneContainer.jack_mc._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.jackMove));
   }
   function jackMove()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(this._player.clip._xscale < 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      super.sceneContainer.jack_mc.gotoAndPlay(2);
      super.timer.setTimer(0.3,Delegate.create(this,this.busMove));
   }
   function busMove()
   {
      super.sceneContainer.bus_mc.by = super.sceneContainer.bus_mc._y;
      super.sceneContainer.bus_mc.t = random(3);
      super.sceneContainer.bus_mc.maxMag = super.sceneContainer.bus_mc.mag = 6;
      super.sceneContainer.bus_mc.onEnterFrame = function()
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
