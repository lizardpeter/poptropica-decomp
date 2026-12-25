class MallRight extends NightWatchScene
{
   var _manager;
   var _player;
   var _robochild;
   var _robolady;
   var _robothief;
   var blowtorchNum;
   var char;
   var comingSoonExit;
   var hatArm;
   var hatBooth;
   var managerFollowClip;
   var padlock;
   var phoneNum;
   var photoBooth;
   var previousItemFrame;
   var robotHead;
   var robotPieces;
   var sceneContainer;
   var sharedContent;
   var snakeLead;
   var snakePeek;
   var stupidTV;
   var tvRect;
   var startingSnake = false;
   var searchingForSnake = false;
   function MallRight(container, base)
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
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = 1940;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      _loc3_._visible = false;
      super.roomName = "Mall Right";
      super.roomNo = 767;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.midVector,super.sceneContainer.mid,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit,false);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._manager = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(0,9531729,4536617,"open",19,1,"nw_manager","sears3","nw_manager","nw_manager",1,1,1,1),[0,0,0,0]);
      this._robochild = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_rochild2",1,"nw_rochild2","nw_rochild2",1,1,1,1),[0,0,0,0]);
      this._robothief = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_rothief2",1,"nw_rothief2","nw_rothief2",1,1,1,1),[0,0,0,0]);
      this._robolady = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(0,16441545,4536617,"casual",6,1,"nw_rolady",1,"nw_rolady","nw_rolady",1,"pursemetal",1,1),[0,0,0,0]);
      this._manager.clip._y += 20;
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._manager.clip._y -= 20;
      this._manager.clip.ground -= 20;
      this._manager.clip.isMasked = true;
      this._robochild.clip.isMasked = true;
      this._robothief.clip.isMasked = true;
      this._robolady.clip.isMasked = true;
      super.base.nextFrame();
   }
   function init()
   {
      this.hatBooth = super.sceneContainer.hatBooth;
      this.photoBooth = super.sceneContainer.photoBooth;
      this.snakePeek = super.sceneContainer.snakePeek;
      this.snakePeek._visible = false;
      this.snakeLead = super.sceneContainer.snakeLead;
      this.snakeLead._visible = false;
      this.robotHead = super.sceneContainer.robotHead;
      this.robotHead._visible = false;
      this.hatArm = super.sceneContainer.hatArm;
      utils.ImageUtils.convertToBitmap(this.hatArm.vectorArt,true);
      this.comingSoonExit = super.sceneContainer.comingSoonExit;
      this.padlock = super.sceneContainer.padlock;
      this.stupidTVInit();
      this.setHatBooth();
      this.setPhotoBooth();
      if(super.avatar.checkEvent("nightwatch_usedBlowtorch"))
      {
         this.padlock.gotoAndStop(this.padlock._totalframes);
      }
      else
      {
         this.setComingSoon();
      }
      if(!super.avatar.checkEvent("nightwatch_fedSnake"))
      {
         if(super.avatar.checkEvent("nightwatch_snakeIsMissing"))
         {
            this.setSnake();
         }
      }
      if(super.avatar.checkEvent("nightwatch_completedTask2"))
      {
         this.setCompletedTask2();
      }
      else
      {
         this.setTask2();
         super.sceneContainer.leftExit._visible = false;
      }
   }
   function init2()
   {
      if(this.startingSnake)
      {
         this.startSnake();
      }
      else if(this.searchingForSnake)
      {
         _root.manualSay(this._player.clip,"Now where did he go?");
      }
   }
   function setManagerFollow()
   {
      this.managerFollowClip = super.sceneContainer.createEmptyMovieClip("managerFollowClip",super.sceneContainer.getNextHighestDepth());
      this.managerFollowClip.onEnterFrame = Delegate.create(this,this.updateManagerFollowClip);
      this.managerFollowClip._x = this._player.clip._x;
      this.managerFollowClip._y = this._manager.clip._y;
      this._manager.clip.followPlayer(this.managerFollowClip);
   }
   function updateManagerFollowClip()
   {
      this.managerFollowClip._x = this._player.clip._x;
      this.managerFollowClip._xscale = this._player.clip._xscale;
      this.managerFollowClip.maxSpeed = this._player.clip.maxSpeed;
   }
   function setTask2()
   {
      this.setManagerFollow();
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "Patrol the mall for trouble.";
      this._robolady.clip.interaction = "statement";
      this._player.clip.talkyText = "Good evening, ma\'am.";
      this._robothief.clip._visible = false;
      delete this._robochild.clip.onEnterFrame;
      this._robochild.clip._y = 1795;
      this._robochild.clip._xscale = -100;
      this._robochild.clip.avatar.gotoAndPlay("run");
      this._robochild.clip.setMask(super.sceneContainer.robochildMask);
      this._robochild.clip.onPress = Delegate.create(this,this.reprimandRobochild);
      utils.ImageUtils.convertToBitmap(this.robotHead.vectorArt,true);
   }
   function reprimandRobochild()
   {
      _root.takeClick._visible = true;
      _root.manualSay(this._player.clip,"No running up the escalator!");
      this._player.clip.sayFunction = Delegate.create(this,this.stopRobochild);
   }
   function stopRobochild()
   {
      this._robochild.clip.action("cry");
      this._robochild.clip.onEnterFrame = Delegate.create(this,this.moveRobochild);
   }
   function moveRobochild()
   {
      this._robochild.clip._y += 2;
      if(this._robochild.clip._y > 2020)
      {
         this.robotPieces.ended = true;
         delete this._robochild.clip.onEnterFrame;
         this._robochild.destroy();
         _root.takeClick._visible = false;
         this.setRobbery();
         _root.manualSay(this._manager.clip,"Hmm, guess we’ll have\nto replace that one.");
         this.robotHead._visible = true;
         this.robotHead.vx = -5;
         this.robotHead.vy = -25;
         this.robotHead.onEnterFrame = Delegate.create(this,this.moveRobotHead);
      }
      else if(this._robochild.clip._y > 1920)
      {
         if(!this._robochild.clip.grinding)
         {
            this._robochild.clip.grinding = true;
            this._robochild.clip.action("grief");
            this.robotPieces = super.sceneContainer.bg.createEmptyMovieClip("robotPieces",1000);
            this.robotPieces.onEnterFrame = Delegate.create(this,this.updateRobotPieces);
         }
      }
      else if(!this._robochild.clip.madeCry)
      {
         this._robochild.clip.madeCry = true;
         this._robochild.clip.action("cry");
      }
      else
      {
         this._robochild.clip._x += -2;
      }
   }
   function moveRobotHead()
   {
      this.robotHead.vy += super.gravity;
      this.robotHead._x += this.robotHead.vx;
      this.robotHead._y += this.robotHead.vy;
      this.robotHead._rotation += this.robotHead.vx * 1.45;
      if(this.robotHead._y >= super.baseGround - 30)
      {
         this.robotHead._y = super.baseGround - 30;
         this.robotHead.vx *= 0.95;
      }
      if(Math.abs(this.robotHead.vx) < 0.1)
      {
         delete this.robotHead.onEnterFrame;
      }
   }
   function updateRobotPieces()
   {
      var _loc3_;
      if(!this.robotPieces.ended)
      {
         _loc3_ = this.robotPieces.attachMovie("RobotPiece","piece" + this.robotPieces.getNextHighestDepth(),this.robotPieces.getNextHighestDepth());
         _loc3_._x = this._robochild.clip._x;
         _loc3_._y = 1915;
         _loc3_.vx = Math.random() * 20 - 10;
         _loc3_.vy = Math.random() * 10 - 25;
         _loc3_._rotation = Math.random() * 360;
         _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
         _loc3_.gotoAndStop(Math.round(Math.random() * _loc3_._totalframes));
      }
      for(var _loc4_ in this.robotPieces)
      {
         _loc3_ = this.robotPieces[_loc4_];
         _loc3_.vy += super.gravity;
         _loc3_._x += _loc3_.vx;
         _loc3_._y += _loc3_.vy;
         if(_loc3_._y > 1920)
         {
            _loc3_.removeMovieClip();
         }
      }
   }
   function setRobbery()
   {
      this._robolady.clip._xscale = -100;
      this._robothief.clip._visible = true;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.checkPositionForRobbery);
   }
   function checkPositionForRobbery()
   {
      if(this._player.clip._x < this._robothief.clip._x + 350)
      {
         delete super.sceneContainer.onEnterFrame;
         _root.takeClick._visible = true;
         this._player.clip.mouseFollow = false;
         super.sceneContainer.panChar = this._robolady.clip;
         _root.manualSay(this._robolady.clip,"Help! Thief!");
         this._robolady.clip.sayFunction = Delegate.create(this,this.panToThief);
         this._robothief.clip.avatar.itemFrame = this._robolady.clip.avatar.itemFrame;
         this._robolady.clip.avatar.itemFrame = 1;
         this._robolady.clip.avatar.loadPart("item",1);
         this._robothief.clip.avatar.loadPart("item",this._robothief.clip.avatar.itemFrame);
         this._robothief.clip.canRun = true;
         this._robothief.clip.maxSpeed = this._robothief.clip.runMaxSpeed = 12;
         this._robothief.moveToPoint(new flash.geom.Point(-200,super.baseGround));
         super.eventManager.add(this._robothief,"npc","ReachedPoint",Delegate.create(this,this.thiefEscaped));
      }
   }
   function panToThief()
   {
      delete this._robolady.clip.sayFunction;
      super.sceneContainer.panChar = this._robothief.clip;
   }
   function thiefEscaped()
   {
      super.avatar.completeEvent("nightwatch_completedTask2");
      this._robothief.destroy();
      _root.takeClick._visible = false;
      super.sceneContainer.panChar = this._player.clip;
      _root.manualSay(this._manager.clip,"Don\'t just stand\nthere. Go after him!");
      this._robolady.clip.interaction = "phrase";
      this._robolady.clip.talkyText = "Help! Thief!";
      super.sceneContainer.leftExit._visible = true;
   }
   function setCompletedTask2()
   {
      this._manager.destroy();
      this._robochild.destroy();
      this._robothief.destroy();
      this._robolady.destroy();
   }
   function setSnake()
   {
      if(super.avatar.checkEvent("nightwatch_sawSnakeInTanning"))
      {
         this.startingSnake = true;
      }
      else if(super.avatar.checkEvent("nightwatch_sawSnakeInGadget"))
      {
         this.snakePeek._visible = true;
         this.snakePeek._x = 1695;
         this.snakePeek._y = 1897;
         this.searchingForSnake = true;
      }
      else
      {
         this.snakePeek._visible = true;
         this.searchingForSnake = true;
      }
   }
   function startSnake()
   {
      this.snakeLead._visible = true;
      this.snakeLead.vx = 4;
      this.snakeLead._x = this._player.clip._x - 150;
      this.snakeLead._y = this._player.clip._y;
      this.snakeLead.play();
      this.snakeLead.startMoving = Delegate.create(this,this.startMovingSnake);
   }
   function startMovingSnake()
   {
      this.snakeLead.onEnterFrame = Delegate.create(this,this.moveSnake);
   }
   function moveSnake()
   {
      if(this.snakeLead.vx < 15)
      {
         this.snakeLead.vx += 0.5;
      }
      else
      {
         this.snakeLead.vx += 0.1;
      }
      this.snakeLead._x += - this.snakeLead.vx;
   }
   function setComingSoon()
   {
      this.comingSoonExit.targetFunction = Delegate.create(this,this.blockComingSoon);
      super.sceneContainer.useBlowtorch = Delegate.create(this,this.useBlowtorch);
   }
   function blockComingSoon()
   {
      if(super.avatar.itemFrame == "nw_blowtorch")
      {
         this.useBlowtorch();
      }
      else if(super.avatar.checkItem(this.blowtorchNum))
      {
         _root.manualSay(this._player.clip,"I\'ll need to use the blowtorch.");
      }
      else if(super.avatar.checkEvent("nightwatch_canGetBlowtorch"))
      {
         _root.manualSay(this._player.clip,"He said to get the\nblowtorch behind a photo\nin the manager\'s office.");
      }
      else if(super.avatar.checkItem(this.phoneNum))
      {
         this.sharedContent.incomingCallEvent("securityGuard","construction");
      }
      else
      {
         _root.manualSay(this._player.clip,"It\'s locked.");
      }
   }
   function useBlowtorch()
   {
      if(!super.avatar.checkEvent("nightwatch_usedBlowtorch") && Math.abs(this._player.clip._x - this.comingSoonExit._x) < 400 && this._player.clip._y > 1500)
      {
         _root.takeClick._visible = true;
         this.previousItemFrame = super.avatar.itemFrame;
         super.avatar.itemFrame = "nw_blowtorch";
         super.avatar.loadPart("item","nw_blowtorch");
         this.comingSoonExit.targetFunction = Delegate.create(this,this.openComingSoon1);
         this.comingSoonExit.onRelease();
      }
      else
      {
         _root.manualSay(this._player.clip,"No reason to use\nthis right here.");
      }
   }
   function openComingSoon1()
   {
      this._player.clip._xscale = this._player.clip.charScale;
      this._player.clip.action("salute");
      this.padlock.play();
      super.timer.setTimer(1,Delegate.create(this,this.openComingSoon2));
   }
   function openComingSoon2()
   {
      this.padlock.play();
      this.comingSoonExit.targetFunction = Delegate.create(this,this.enterComingSoon);
      super.avatar.itemFrame = this.previousItemFrame;
      super.avatar.loadPart("item",this.previousItemFrame);
      super.avatar.completeEvent("nightwatch_usedBlowtorch");
      _root.takeClick._visible = false;
   }
   function enterComingSoon()
   {
      this._player.clip.exitRoom(this.comingSoonExit);
   }
   function setHatBooth()
   {
      this.hatBooth.onRollOver = _root.useArrow;
      this.hatBooth.onRelease = Delegate.create(this,this.clickHatBooth);
      this.hatBooth.targetFunction = Delegate.create(this,this.reachHatBooth);
   }
   function placeHat(avatarPart, hatString)
   {
      if(avatarPart == "hair")
      {
         super.avatar.hairFrame = "nw_" + hatString;
         if(super.avatar.facialFrame.substr(0,11) == "nw_baseball" || super.avatar.facialFrame.substr(0,9) == "nw_fedora")
         {
            super.avatar.facialFrame = 1;
         }
         super.avatar.setParts();
      }
      else
      {
         super.avatar.facialFrame = "nw_" + hatString;
         if(super.avatar.hairFrame.substr(0,9) == "nw_tophat")
         {
            if(super.avatar.gender == 0)
            {
               super.avatar.hairFrame = 16;
            }
            else
            {
               super.avatar.hairFrame = "frenchman";
            }
         }
         super.avatar.setParts();
      }
      super.avatar.savePartsToSO();
      this._player.clip.action("pop");
      this.hatArm._rotation = 30;
      this.hatArm.onEnterFrame = Delegate.create(this,this.moveHatArm);
      _root.closePopup();
   }
   function moveHatArm()
   {
      this.hatArm._rotation += -1;
      if(this.hatArm._rotation <= 0)
      {
         delete this.hatArm.onEnterFrame;
      }
   }
   function clickHatBooth()
   {
      this._player.clip.clickClipTarget(this.hatBooth);
   }
   function reachHatBooth()
   {
      this._player.clip._xscale = this._player.clip.charScale;
      super.popup("NightWatch/HatMaker.swf",true,true);
   }
   function setPhotoBooth()
   {
      this.photoBooth.targetFunction = Delegate.create(this,this.reachPhotoBooth);
   }
   function reachPhotoBooth()
   {
      super.popup("NightWatch/photoBooth.swf",true,true);
   }
   function stupidTVInit()
   {
      this.char = this.sceneContainer.char;
      this.stupidTV = this.sceneContainer.television;
      this.stupidTV.init();
      this.stupidTV.sourceMode();
      this.tvRect = new flash.geom.Rectangle(this.char._x - 160,this.char._y - 140,320,320 / this.stupidTV.getAspectRatio());
      this.stupidTV.getScreen().doStart(this.sceneContainer,this.tvRect,false);
      this.stupidTV.onEnterFrame = Delegate.create(this,this.stupidTVUpdate);
   }
   function stupidTVUpdate()
   {
      if(Math.abs(this.char._x - this.stupidTV._x) > 700 || Math.abs(this.char._y - this.stupidTV._y) > 560)
      {
         return undefined;
      }
      this.tvRect.x += (this.char._x - 160 - this.tvRect.x) / 4;
      this.tvRect.y += (this.char._y - 140 - this.tvRect.y) / 4;
      if(this.tvRect.x < 0)
      {
         this.tvRect.x = 0;
      }
      else if(this.tvRect.x + this.tvRect.width > this.sceneContainer.rightLimit)
      {
         this.tvRect.x = this.sceneContainer.rightLimit - this.tvRect.width;
      }
      if(this.tvRect.y < 0)
      {
         this.tvRect.y = 0;
      }
      else if(this.tvRect.y + this.tvRect.height > this.sceneContainer.downLimit)
      {
         this.tvRect.y = this.sceneContainer.downLimit - this.tvRect.height;
      }
      this.stupidTV.getScreen().doUpdate();
   }
}
