class PrintShop extends NightWatchScene
{
   var sd = 1;
   function PrintShop(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(542);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Print Shop");
      super.__set__roomNo(770);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
      super.__get__sceneContainer().getCard = Delegate.create(this, this.getCard);
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      super.__get__sceneContainer().glowing_mc._visible = false;
      if(super.__get__sceneContainer().sharedContent.alertStage == 7 && !super.__get__avatar().checkItem(this.photocopyNum))
      {
         super.__get__sceneContainer().copier_btn.onRollOver = _root.useArrow;
         super.__get__sceneContainer().copier_btn.onRelease = Delegate.create(this, this.copierOnRelease);
         super.__get__sceneContainer().glowing_mc._visible = true;
      }
      this.setupBell();
      this.setupPeanuts();
      this.setupPapers();
   }
   function update()
   {
      this.curTime = new Date();
      this.curMinutes = this.curTime.getMinutes();
      this.curHours = this.curTime.getHours();
      super.__get__sceneContainer().clock_mc.minute._rotation = this.curMinutes * 6;
      super.__get__sceneContainer().clock_mc.hour._rotation = this.curHours * 30;
   }
   function getCard()
   {
      super.__get__avatar().getItem(this.photocopyNum);
      super.__get__sceneContainer().glowing_mc._visible = false;
      super.__get__sceneContainer().copier_btn._visible = false;
      super.__get__avatar().completeEvent("nightwatch_alert7_sp");
      super.__get__sceneContainer().sharedContent.incomingCallEvent("securityGuard", "photoCopy");
   }
   function copierOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().copier_btn._x, super.__get__sceneContainer().copier_btn._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.openPop));
   }
   function openPop()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      super.popup("NightWatch/printer_popup.swf", true, true);
   }
   function setupBell()
   {
      super.__get__sceneContainer().bell.onRollOver = _root.useArrow;
      super.__get__sceneContainer().bell.onRelease = Delegate.create(this, this.bellOnRelease);
   }
   function bellOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().bell._x, super.__get__sceneContainer().bell._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.bellRing));
   }
   function bellRing()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      _root.showSound("ring", super.__get__sceneContainer().bell._x, super.__get__sceneContainer().bell._y - 100);
   }
   function setupPeanuts()
   {
      super.__get__sceneContainer().peanuts_btn.onRollOver = _root.useArrow;
      super.__get__sceneContainer().peanuts_btn.onRelease = Delegate.create(this, this.peanutsOnRelease);
   }
   function peanutsOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().peanuts_btn._x + 100, super.__get__sceneContainer().peanuts_btn._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.peanutsFly));
   }
   function peanutsFly()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this.emitSpit();
   }
   function setupPapers()
   {
      for(var _loc4_ = 0; _loc4_ <= 1; _loc4_++)
      {
         super.__get__sceneContainer()["paperhit" + _loc4_].onRollOver = _root.useArrow;
         _loc5_ = super.__get__sceneContainer()["paperhit" + _loc4_].onRelease = Delegate.create(this, this.paperhitOnRelease);
         _loc5_.id = _loc4_;
      }
   }
   function paperhitOnRelease()
   {
      var _loc4_ = arguments.caller.id;
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer()["paperhit" + _loc4_]._x, super.__get__sceneContainer()["paperhit" + _loc4_]._y));
      super.__get__sceneContainer()["paper" + _loc4_].gotoAndPlay(2);
   }
   function emitSpit()
   {
      for(var _loc5_ = 0; _loc5_ < this.getRandom(20, 40); _loc5_++)
      {
         _loc3_ = super.__get__sceneContainer().peanuts.attachMovie("packing_peanut", "packing_peanut" + this.sd, this.sd++);
         _loc3_._x = this.getRandom(-30, 30);
         _loc3_._rotation = this.getRandom(0, 180);
         _loc4_ = 30;
         _loc3_.vector = [Math.cos(_loc4_) * this.getRandom(-60, 60), Math.sin(_loc4_) * this.getRandom(10, 30)];
         _loc3_.onEnterFrame = function()
         {
            this._x += this.vector[0];
            this._y += this.vector[1] += 3;
            this._rotation++;
            if(this._y > 615)
            {
               delete this.onEnterFrame;
            }
         };
      }
   }
   function getRandom(min, max)
   {
      var _loc1_ = Math.ceil(Math.random() * (max - min)) + min;
      return _loc1_;
   }
}
