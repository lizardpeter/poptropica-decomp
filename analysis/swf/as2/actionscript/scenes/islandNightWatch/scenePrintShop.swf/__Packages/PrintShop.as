class PrintShop extends NightWatchScene
{
   var _player;
   var _rotation;
   var _x;
   var _y;
   var curHours;
   var curMinutes;
   var curTime;
   var onEnterFrame;
   var vector;
   var sd = 1;
   function PrintShop(container, base)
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
      super.baseGround = 542;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Print Shop";
      super.roomNo = 770;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
      super.sceneContainer.getCard = Delegate.create(this,this.getCard);
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      super.sceneContainer.glowing_mc._visible = false;
      if(super.sceneContainer.sharedContent.alertStage == 7 && !super.avatar.checkItem(this.photocopyNum))
      {
         super.sceneContainer.copier_btn.onRollOver = _root.useArrow;
         super.sceneContainer.copier_btn.onRelease = Delegate.create(this,this.copierOnRelease);
         super.sceneContainer.glowing_mc._visible = true;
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
      super.sceneContainer.clock_mc.minute._rotation = this.curMinutes * 6;
      super.sceneContainer.clock_mc.hour._rotation = this.curHours * 30;
   }
   function getCard()
   {
      super.avatar.getItem(this.photocopyNum);
      super.sceneContainer.glowing_mc._visible = false;
      super.sceneContainer.copier_btn._visible = false;
      super.avatar.completeEvent("nightwatch_alert7_sp");
      super.sceneContainer.sharedContent.incomingCallEvent("securityGuard","photoCopy");
   }
   function copierOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.copier_btn._x,super.sceneContainer.copier_btn._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.openPop));
   }
   function openPop()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      super.popup("NightWatch/printer_popup.swf",true,true);
   }
   function setupBell()
   {
      super.sceneContainer.bell.onRollOver = _root.useArrow;
      super.sceneContainer.bell.onRelease = Delegate.create(this,this.bellOnRelease);
   }
   function bellOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.bell._x,super.sceneContainer.bell._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.bellRing));
   }
   function bellRing()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      _root.showSound("ring",super.sceneContainer.bell._x,super.sceneContainer.bell._y - 100);
   }
   function setupPeanuts()
   {
      super.sceneContainer.peanuts_btn.onRollOver = _root.useArrow;
      super.sceneContainer.peanuts_btn.onRelease = Delegate.create(this,this.peanutsOnRelease);
   }
   function peanutsOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.peanuts_btn._x + 100,super.sceneContainer.peanuts_btn._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.peanutsFly));
   }
   function peanutsFly()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this.emitSpit();
   }
   function setupPapers()
   {
      var _loc4_ = 0;
      var _loc0_;
      var _loc5_;
      while(_loc4_ <= 1)
      {
         super.sceneContainer["paperhit" + _loc4_].onRollOver = _root.useArrow;
         _loc5_ = super.sceneContainer["paperhit" + _loc4_].onRelease = Delegate.create(this,this.paperhitOnRelease);
         _loc5_.id = _loc4_;
         _loc4_ = _loc4_ + 1;
      }
   }
   function paperhitOnRelease()
   {
      var _loc4_ = arguments.caller.id;
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer["paperhit" + _loc4_]._x,super.sceneContainer["paperhit" + _loc4_]._y));
      super.sceneContainer["paper" + _loc4_].gotoAndPlay(2);
   }
   function emitSpit()
   {
      var _loc5_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc5_ < this.getRandom(20,40))
      {
         _loc3_ = super.sceneContainer.peanuts.attachMovie("packing_peanut","packing_peanut" + this.sd,this.sd++);
         _loc3_._x = this.getRandom(-30,30);
         _loc3_._rotation = this.getRandom(0,180);
         _loc4_ = 30;
         _loc3_.vector = [Math.cos(_loc4_) * this.getRandom(-60,60),Math.sin(_loc4_) * this.getRandom(10,30)];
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
         _loc5_ = _loc5_ + 1;
      }
   }
   function getRandom(min, max)
   {
      var _loc1_ = Math.ceil(Math.random() * (max - min)) + min;
      return _loc1_;
   }
}
