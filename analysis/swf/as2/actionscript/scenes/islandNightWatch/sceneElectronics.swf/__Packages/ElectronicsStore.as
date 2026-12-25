class ElectronicsStore extends NightWatchScene
{
   var _parent;
   var backExit;
   var baseGround;
   var char;
   var characterManager;
   var divider;
   var rightLimit;
   var robot;
   var scene;
   var sceneContainer;
   var sharedContent;
   var thief;
   var toyRobotNum;
   var tv1;
   var tv2;
   var tvChar;
   var tvGlow1;
   var tvGlow2;
   var tvRect;
   var tvStand;
   function ElectronicsStore(cam, base)
   {
      super(cam,base);
      this.scene = cam.scene;
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.sizeGuide;
      this.sceneContainer.sizeGuide._visible = false;
      super.baseGround = 542;
      super.gravity = 1.5;
      super.leftLimit = 0;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = 0;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Electronics";
      super.roomNo = 777;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      super.characterManager.addPlayer(super.sceneContainer.char);
      this.characterManager.addNpc(this.sceneContainer.char1,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_burg",1,"nw_burg","nw_burg",1,"nw_moneysack",1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function init()
   {
      var _loc2_ = this.scene.mallExit;
      _loc2_.desc = ["MallRight",2387,771];
      _loc2_.labelText = "EXIT";
      _loc2_.angle = 360;
      this.backExit = this.scene.backExit;
      this.backExit.desc = ["Backroom",184,514];
      this.backExit.labelText = "ENTER";
      this.backExit.angle = 360;
      this.robot = this.scene.robot;
      var _loc3_ = this.char.avatar;
      if(_loc3_.checkEvent("nightwatch_usedKey") != true)
      {
         this.scene.useNightWatchKey = mx.utils.Delegate.create(this,this.useKey);
         this.backExit.targetFunction = mx.utils.Delegate.create(this,this.doorLocked);
      }
      if(_loc3_.checkEvent("nightwatch_usedRobot") == true)
      {
         this.robot.init();
      }
      else
      {
         this.robot._visible = false;
         this.scene.useNightWatchRobot = mx.utils.Delegate.create(this,this.useRobot);
      }
      this.divider = this.scene.divider;
      this.initTV();
      this.initLights();
   }
   function initLights()
   {
      var _loc2_ = this.sharedContent.overlayLightsMC;
      this.tvGlow1 = _loc2_.attachMovie("TVGlow","tvglow1",_loc2_.getNextHighestDepth());
      this.tvGlow1._x = this.tv1._x;
      this.tvGlow1._y = this.tv1._y;
      this.tvGlow2 = _loc2_.attachMovie("TVGlow","tvglow2",_loc2_.getNextHighestDepth());
      this.tvGlow2._x = this.tv2._x;
      this.tvGlow2._y = this.tv2._y;
      this.tvGlow1._visible = this.tvGlow2._visible = false;
      this.sharedContent.controlLights();
   }
   function init2()
   {
      this.scene.nw_getLightState = mx.utils.Delegate.create(this,this.getLightState);
      var _loc3_ = this.scene.ipadClick;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = this.makeClick();
      _loc3_.targetFunction = mx.utils.Delegate.create(this,this.doIpad);
      _loc3_ = this.scene.laptopClick;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = this.makeClick();
      _loc3_.targetFunction = mx.utils.Delegate.create(this,this.doLaptop);
      if(this.char.avatar.checkEvent("nightwatch_alert4"))
      {
         if(!this.char.avatar.checkEvent("nightwatch_sawThiefInCamera"))
         {
            this.tvStand = this.scene.tvStand;
            this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.waitShowThief);
         }
         else
         {
            this.followPlayer();
         }
      }
   }
   function useKey()
   {
      _root.takeClick._visible = true;
      this.scene.doorClick.targetFunction = mx.utils.Delegate.create(this,this.tryUnlock);
      this.char.clickClipTarget(this.scene.doorClick);
   }
   function useRobot()
   {
      if(this.robot._visible != false)
      {
         _root.manualSay(this.char,"It\'s already on\nthe floor.");
         return undefined;
      }
      _root.takeClick._visible = true;
      this.robot._x = 0.75 * this.rightLimit;
      this.robot._y = this.baseGround;
      this.robot.targetFunction = mx.utils.Delegate.create(this,this.arriveRobot);
      this.char.airControl = this.char.mouseFollow = false;
      this.char.clickClipTarget(this.robot);
   }
   function arriveRobot()
   {
      delete this.robot.targetFunction;
      this.scene.placeFunction = mx.utils.Delegate.create(this,this.makeRobot);
      this.char.action("place");
   }
   function makeRobot()
   {
      this.robot._x = this.char._x;
      this.robot._y = this.char._y;
      this.robot._xscale = this.char._xscale;
      this.robot.init();
      this.char.avatar.completeEvent("nightwatch_usedRobot");
      this.char.avatar.deleteItem(this.toyRobotNum);
      delete this.scene.placeFunction;
      _root.takeClick._visible = false;
      _root.manualSay(this.char,"That should keep the\nlights on.");
   }
   function getLightState()
   {
      if(this.sharedContent.darkOverlayMC._alpha >= 20)
      {
         this.tvGlow1._visible = this.tvGlow2._visible = true;
      }
      else if(this.sharedContent.darkOverlayMC._alpha <= 20)
      {
         this.tvGlow1._visible = this.tvGlow2._visible = false;
      }
      if(this.tvChar == this.thief || this.robot._visible == true)
      {
         return 1;
      }
      if(this.char._x < this.divider._x)
      {
         return 0;
      }
      return null;
   }
   function tryUnlock()
   {
      _root.takeClick._visible = false;
      if(this.getLightState() == 0)
      {
         _root.manualSay(this.char,"I can\'t see the lock with\nthe lights off. I need to\nfind a way to keep them on.");
      }
      else
      {
         this.char.avatar.completeEvent("nightwatch_usedKey");
         _root.manualSay(this.char,"The key worked. The door\nis unlocked now.");
         this.backExit.targetFunction = mx.utils.Delegate.create(this,this.leaveRoom);
      }
   }
   function leaveRoom()
   {
      this.char.exitRoom(this.backExit);
   }
   function doorLocked()
   {
      _root.manualSay(this.char,"It\'s locked.");
   }
   function waitShowThief()
   {
      var _loc3_ = this.char._x - this.tvStand._x;
      if(Math.abs(_loc3_) < 320)
      {
         _root.takeClick._visible = true;
         this.char.mouseFollow = this.char.airControl = false;
         delete this.scene.onEnterFrame;
         this.tvStand.targetFunction = mx.utils.Delegate.create(this,this.doThiefWalk);
         this.char.clickClipTarget(this.tvStand);
      }
   }
   function doThiefWalk()
   {
      var _loc2_ = this.scene.thiefDest;
      _loc2_._y = this.thief._y;
      this.thief._visible = true;
      this.thief.reachedTargetFunction = mx.utils.Delegate.create(this,this.thiefWalkDone);
      this.thief.clickClipTarget(_loc2_);
      delete this.tvStand.targetFunction;
      this.tv1.sourceMode();
      this.tv2.sourceMode();
      this.tvRect = new flash.geom.Rectangle(this.thief._x - 160,this.thief._y - 140,320,320 / this.tv1.getAspectRatio());
      this.tvChar = this.thief;
      this.tv1.getScreen().doStart(this.scene,this.tvRect,false);
      this.tv2.getScreen().doStart(this.scene,this.tvRect,false);
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.updateTV);
   }
   function updateTV()
   {
      this.tvRect.x += (this.tvChar._x - 160 - this.tvRect.x) / 8;
      this.tvRect.y += (this.tvChar._y - 140 - this.tvRect.y) / 8;
      if(this.tvRect.x < 0)
      {
         this.tvRect.x = 0;
      }
      else if(this.tvRect.x + this.tvRect.width > this.scene.rightLimit)
      {
         this.tvRect.x = this.scene.rightLimit - this.tvRect.width;
      }
      if(this.tvRect.y < 0)
      {
         this.tvRect.y = 0;
      }
      else if(this.tvRect.y + this.tvRect.height > this.scene.downLimit)
      {
         this.tvRect.y = this.scene.downLimit - this.tvRect.height;
      }
      this.tv1.getScreen().doUpdate();
      this.tv2.getScreen().doUpdate();
   }
   function thiefWalkDone()
   {
      _root.takeClick._visible = false;
      this.char.avatar.completeEvent("nightwatch_sawThiefInCamera");
      this.char.avatar.completeEvent("nightwatch_alert4_sp");
      this.sharedContent.incomingCallEvent("securityGuard","sawSomeone");
      this.tvChar = this.char;
   }
   function makeClick()
   {
      var _loc2_ = function()
      {
         this._parent.char.clickClipTarget(this);
      };
      return _loc2_;
   }
   function followPlayer()
   {
      this.tv1.sourceMode();
      this.tv2.sourceMode();
      this.tvRect = new flash.geom.Rectangle(this.char._x - 160,this.char._y - 140,320,320 / this.tv1.getAspectRatio());
      this.tvChar = this.char;
      this.tv1.getScreen().doStart(this.scene,this.tvRect,false);
      this.tv2.getScreen().doStart(this.scene,this.tvRect,false);
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.updateTV);
   }
   function doIpad()
   {
      _root.manualSay(this.char,"What good is a tablet\nif it can\'t run Flash?");
   }
   function doLaptop()
   {
      _root.manualSay(this.char,"These will be obsolete\nbefore I even get home!");
   }
   function clickFunc()
   {
      var _loc2_ = function()
      {
         this._parent.char.clickClipTarget(this);
      };
      return _loc2_;
   }
   function initTV()
   {
      this.tv1 = this.scene.tv1;
      this.tv2 = this.scene.tv2;
      this.tv1.init();
      this.tv2.init();
   }
   function initChars()
   {
      this.char = this.scene.char;
      this.thief = this.scene.char1;
      this.thief._visible = false;
      this.thief._alpha = 80;
      this.thief.isMasked = true;
      this.thief.interaction = "none";
      _root.nextFrame();
   }
}
