class MallMiddle extends NightWatchScene
{
   var _cop1;
   var _cop2;
   var _manager;
   var _owner;
   var _player;
   var _roboteen1;
   var _roboteen2;
   var _robothief;
   var _thief;
   var _watchman;
   var badgeNum;
   var baseballCardAnimation;
   var card2;
   var card3;
   var coin;
   var coinInHand;
   var crashRemains;
   var crashRemains2;
   var holdingCoin;
   var i;
   var managerFollowClip;
   var medallionNum;
   var robotPieces;
   var securityCart;
   var sharedContent;
   var snakeLead;
   var snakePeek;
   var snakeSegway;
   var snakeToy;
   var streamUpdater;
   var toyBirdNum;
   var streamsArray = new Array();
   var doingTask1 = false;
   var doingTask2 = false;
   var gettingJob = false;
   var startingSnake = false;
   var catchingFinalThief = false;
   var keepRoboTeen = false;
   function MallMiddle(container, base)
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
      super.baseGround = 1724;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      _loc3_._visible = false;
      super.roomName = "Mall Middle";
      super.roomNo = 766;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit,false);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._manager = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(0,9531729,4536617,"open",19,1,"nw_manager","sears3","nw_manager","nw_manager",1,1,1,1),[0,0,0,0]);
      this._roboteen1 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_roboytn2",1,"nw_roboytn2","nw_roboytn2",1,1,1,1),[50,50,0,0]);
      this._roboteen2 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(0,16441545,4536617,"casual",6,1,"nw_rogirltn2",1,"nw_rogirltn2","nw_rogirltn2",1,1,1,1),[50,50,0,0]);
      this._robothief = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_rothief2",1,"nw_rothief2","nw_rothief2",1,"pursemetal",1,1),[0,0,0,0]);
      this._thief = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16441545,4536617,"casual","prisoner3","shadow2","nw_burg","swaziguy2","nw_burg","nw_burg",1,1,1,1),[0,0,0,0]);
      this._watchman = super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(1,16703704,10066329,"open",17,"wwrough","tyson","realityteen","securityguard1","securityguard1",1,1,"securityguard1","securityguard1"),[0,0,0,0]);
      this._owner = super.characterManager.addNpc(super.sceneContainer.char7,new entity.character.NpcLook(1,13277301,8150886,1,390,"nw_sportsowner",1,"nw_sportsowner","nw_sportsowner",2,1,1,"nw_sportsowner",1),[0,0,0,0]);
      this._cop1 = super.characterManager.addNpc(super.sceneContainer.char8,new entity.character.NpcLook(1,13806194,0,"casual",63,1,"policeman","wwpospector","policeman","policeman",1,1,1,"securityguard1"),[0,0,0,0]);
      this._cop2 = super.characterManager.addNpc(super.sceneContainer.char9,new entity.character.NpcLook(0,16441545,16106581,"casual",76,1,"policeman","swaziguy2","policeman","policeman",1,1,1,"securityguard1"),[0,0,0,0]);
      this._manager.clip._y += 20;
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._manager.clip._y -= 20;
      this._manager.clip.ground -= 20;
      this._manager.clip.isMasked = true;
      this._roboteen1.clip.isMasked = true;
      this._roboteen2.clip.isMasked = true;
      this._robothief.clip.isMasked = true;
      this._thief.clip.isMasked = true;
      this._watchman.clip.isMasked = true;
      this._owner.clip.isMasked = true;
      this._cop1.clip.isMasked = true;
      this._cop2.clip.isMasked = true;
      super.base.nextFrame();
   }
   function init()
   {
      this.coin = super.sceneContainer.coin;
      this.snakePeek = super.sceneContainer.snakePeek;
      this.snakePeek._visible = false;
      this.snakeLead = super.sceneContainer.snakeLead;
      this.snakeLead._visible = false;
      this.snakeToy = super.sceneContainer.snakeToy;
      this.snakeToy._visible = false;
      this.crashRemains = super.sceneContainer.crashRemains;
      this.crashRemains2 = super.sceneContainer.crashRemains2;
      utils.ImageUtils.convertToBitmap(this.crashRemains.vectorArt,false);
      this.crashRemains._visible = false;
      utils.ImageUtils.convertToBitmap(this.crashRemains2.vectorArt,false);
      this.crashRemains2._visible = false;
      super.sceneContainer.securityCartContainer._visible = false;
      this.snakeSegway = super.sceneContainer.snakeSegway;
      this.snakeSegway._visible = false;
      this.baseballCardAnimation = super.sceneContainer.baseballCardAnimation;
      this.baseballCardAnimation._visible = false;
      super.sceneContainer.ovenHeat._alpha = 0;
      super.sceneContainer.ovenLights._visible = false;
      this.card2 = super.sceneContainer.card2;
      this.card3 = super.sceneContainer.card3;
      this.card2._visible = false;
      this.card3._visible = false;
      this.setStreams();
      this.setCoin();
      this.setRides();
      this.setOven();
      if(super.avatar.checkEvent("nightwatch_startedBonusQuest"))
      {
         this._thief.destroy();
         this._watchman.destroy();
         this._owner.destroy();
         this._cop1.destroy();
         this._cop2.destroy();
      }
      else if(super.avatar.checkItem(this.medallionNum))
      {
         this.setBonusQuest();
         this.setRoboTeen();
         this._thief.destroy();
         this._cop1.destroy();
         this._cop2.destroy();
      }
      else if(super.avatar.checkEvent("nightwatch_fellThroughVent"))
      {
         this.setFinalThief();
         this.setRoboTeen();
      }
      else
      {
         this._thief.destroy();
         this._watchman.destroy();
         this._owner.destroy();
         this._cop1.destroy();
         this._cop2.destroy();
      }
      if(super.avatar.checkEvent("nightwatch_receivedPasswordList") && !super.avatar.checkEvent("nightwatch_alert7"))
      {
         this.setSecurityCart();
      }
      if(!super.avatar.checkEvent("nightwatch_fedSnake"))
      {
         if(super.avatar.checkEvent("nightwatch_snakeIsMissing"))
         {
            this.setSnake();
         }
      }
      if(super.avatar.checkEvent("nightwatch_gotJob"))
      {
         if(!this.keepRoboTeen)
         {
            this._roboteen1.destroy();
         }
         this._roboteen2.destroy();
         this._robothief.destroy();
         this._manager.destroy();
      }
      else if(super.avatar.checkEvent("nightwatch_completedTask2"))
      {
         this.setGetJob();
         this.removeCoin();
         this._roboteen1.destroy();
         this._roboteen2.destroy();
      }
      else if(super.avatar.checkEvent("nightwatch_completedTask1"))
      {
         this.setTask2();
         this.removeCoin();
         this._robothief.destroy();
         super.sceneContainer.rightExit._visible = false;
         super.sceneContainer.leftExit._visible = false;
      }
      else
      {
         this.setTask1();
         this.removeCoin();
         this._robothief.destroy();
         super.sceneContainer.rightExit._visible = false;
         super.sceneContainer.leftExit._visible = false;
      }
      super.sceneContainer.onBonusQuestLoaded = Delegate.create(this,this.bonusQuestLoaded);
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(!bonusInterface.hasCard(2))
      {
         this.card2._visible = true;
         this.card2.onRollOver = _root.useArrow;
         this.card2.onRelease = Delegate.create(this,this.getCard2);
      }
      if(!bonusInterface.hasCard(3))
      {
         this.card3._visible = true;
         this.card3.onRollOver = _root.useArrow;
         this.card3.onRelease = Delegate.create(this,this.clickCard3);
         this.card3.onEnterFrame = Delegate.create(this,this.checkCard3Hit);
      }
   }
   function init2()
   {
      if(this.catchingFinalThief)
      {
         this.startFinalThief();
      }
      else if(this.startingSnake)
      {
         this.startSnake();
      }
      else if(this.gettingJob)
      {
         this.startGetJob();
      }
      else if(this.doingTask1)
      {
         this.startTask1();
      }
      else if(this.doingTask2)
      {
         this.startTask2();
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
   function setTask1()
   {
      this.doingTask1 = true;
      _root.takeClick._visible = true;
      this._manager.clip._xscale = - this._manager.clip.charScale;
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "You’ll need to have\nsharp eyes for this job.";
      this._manager.clip.sayFunction = Delegate.create(this,this.loadPhotoCompare);
   }
   function loadPhotoCompare()
   {
      delete this._manager.clip.sayFunction;
      super.popup("NightWatch/photoCompare.swf",true,false,true);
      _root.useArrow();
      super.sceneContainer.completePhotoCompare = Delegate.create(this,this.completePhotoCompare);
   }
   function completePhotoCompare()
   {
      _root.closePopup();
      _root.manualSay(this._manager.clip,"Not bad. Now let’s see if you can\nhandle some real-life situations.");
      this._manager.clip.sayFunction = Delegate.create(this,this.continueToTask2);
      super.avatar.completeEvent("nightwatch_completedTask1");
   }
   function continueToTask2()
   {
      this._manager.clip.sayFunction = Delegate.create(this,this.explainRobots);
      this.setTask2();
      this._manager.clip.onPress();
   }
   function startTask1()
   {
      this._manager.clip.onPress();
   }
   function setTask2()
   {
      this.doingTask2 = true;
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "Use that scooter there to patrol the mall\nfor trouble. I’ll be right behind you to\nmake sure you don’t mess up too bad.";
      this.setManagerFollow();
      this._roboteen1.clip.interaction = "chat";
      this._roboteen1.clip.q3 = "No loitering!";
      if(super.avatar.gender == 0)
      {
         this._roboteen1.clip.a3 = "Yes, ma\'am.";
      }
      else
      {
         this._roboteen1.clip.a3 = "Yes, sir.";
      }
      this._roboteen2.clip.onPress = Delegate.create(this,this.targetRoboteen1);
      this._roboteen1.clip.chatFunction3 = Delegate.create(this,this.completeReprimand);
      this._roboteen1.clip.targetFunction = Delegate.create(this,this.showRightExit);
   }
   function targetRoboteen1()
   {
      this._roboteen1.clip.onPress();
   }
   function showRightExit()
   {
      super.sceneContainer.rightExit._visible = true;
   }
   function completeReprimand()
   {
      super.sceneContainer.rightExit._visible = true;
      this._manager.clip.talkyText = "Nice work. Now head down\nthe hall to the right.";
      _root.manualSay(this._manager.clip,this._manager.clip.talkyText);
      this._roboteen1.clip.avatar.head._rotation = -5;
      this._roboteen1.clip.avatar.neck._x = -15;
      this._roboteen1.clip.avatar.neck._y = -15;
      delete this._roboteen1.clip.onRollOver;
      delete this._roboteen1.clip.onPress;
      delete this._roboteen2.clip.onRollOver;
      delete this._roboteen2.clip.onPress;
      this._roboteen1.moveToPoint(new flash.geom.Point(-200,super.baseGround));
      this._roboteen2.moveToPoint(new flash.geom.Point(-200,super.baseGround));
   }
   function explainRobots()
   {
      _root.manualSay(this._manager.clip,"I\'ve set up some training\nrobots to practice with.");
      delete this._manager.clip.sayFunction;
      _root.takeClick._visible = false;
      super.sceneContainer.segway.clickEnterSegway();
   }
   function commentOnFall()
   {
      _root.manualSay(this._manager.clip,"You’ll have to learn to drive\nthat thing if you want the job!");
   }
   function startTask2()
   {
   }
   function setGetJob()
   {
      this.gettingJob = true;
      this.setManagerFollow();
      this._manager.clip._x = super.rightLimit + 100;
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "Catch that thief!";
      delete this._robothief.clip.onPress;
      delete this._robothief.clip.onRollOver;
   }
   function startGetJob()
   {
      if(!super.avatar.FunBrain_so.data.segwayEntered)
      {
         super.avatar.FunBrain_so.data.segwayEntered = true;
         super.sceneContainer.segway.init();
         super.sceneContainer.segway._visible = true;
      }
      this._robothief.clip.canRun = true;
      this._robothief.clip.maxSpeed = this._robothief.clip.runMaxSpeed = 20;
      this._robothief.moveToPoint(new flash.geom.Point(this.crashRemains._x,super.baseGround));
      _root.manualSay(this._player.clip,"Stop! Thief!");
      this._player.clip.sayFunction = Delegate.create(this,this.chaseRobotThief);
      _root.takeClick._visible = true;
   }
   function chaseRobotThief()
   {
      delete this._player.clip.sayFunction;
      this._player.moveToPoint(new flash.geom.Point(0,super.baseGround));
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.checkPositionForCrash);
   }
   function checkPositionForCrash()
   {
      var _loc4_;
      var _loc3_;
      if(this._player.clip._x < this._robothief.clip._x + 20)
      {
         delete super.sceneContainer.onEnterFrame;
         super.sceneContainer.segway.fallOffSegway();
         super.sceneContainer.fellOffSegway = Delegate.create(this,this.recoverFromFall);
         super.sceneContainer.useTargetControl = false;
         this._player.clip.targetX = this._player.clip._x;
         this._manager.clip.following = false;
         this._manager.clip.targetX = this.crashRemains._x - 150;
         this._robothief.clip.hitChar(0,-12,0,"pow");
         this.robotPieces = super.sceneContainer.bg.createEmptyMovieClip("robotPieces",1000);
         this.robotPieces.onEnterFrame = Delegate.create(this,this.updateRobotPieces);
         _loc4_ = 1;
         while(_loc4_ <= 20)
         {
            _loc3_ = this.robotPieces.attachMovie("RobotPiece","piece" + _loc4_,_loc4_);
            _loc3_._x = this._robothief.clip._x;
            _loc3_._y = this._robothief.clip._y - 50;
            _loc3_.vx = Math.random() * 20 - 5;
            _loc3_.vy = Math.random() * 10 - 25;
            _loc3_._rotation = Math.random() * 360;
            _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
            _loc3_.gotoAndStop(Math.round(Math.random() * _loc3_._totalframes));
            _loc4_ = _loc4_ + 1;
         }
      }
   }
   function updateRobotPieces()
   {
      var _loc3_;
      for(var _loc4_ in this.robotPieces)
      {
         _loc3_ = this.robotPieces[_loc4_];
         _loc3_.vy += super.gravity;
         _loc3_._x += _loc3_.vx;
         _loc3_._y += _loc3_.vy;
         if(_loc3_._y > super.baseGround + 5)
         {
            _loc3_.removeMovieClip();
         }
      }
   }
   function recoverFromFall()
   {
      this.crashRemains._visible = true;
      this._robothief.destroy();
      super.sceneContainer.segway._visible = false;
      super.timer.setTimer(1,Delegate.create(this,this.talkAfterFall));
   }
   function talkAfterFall()
   {
      this._manager.clip.onPress();
      this._manager.clip.talkyText = "Well, you\'ve made quite a mess, but\nI guess you\'ve got the job. Good luck\nand stay off the energy drinks.";
      this._manager.clip.sayFunction = Delegate.create(this,this.getBadge);
   }
   function getBadge()
   {
      _root.pickedItem = this.badgeNum;
      super.popup("getcard.swf");
      super.avatar.getItem(this.badgeNum);
      super.sceneContainer.getFunction = Delegate.create(this,this.completeGetJob);
   }
   function completeGetJob()
   {
      delete super.sceneContainer.getFunction;
      _root.manualSay(this._manager.clip,"I\'ll clean up this mess before I leave.\nHead back to the security office\nto start your shift.");
      super.avatar.completeEvent("nightwatch_gotJob");
      this._manager.clip.sayFunction = Delegate.create(this,this.exitToSecurityOffice);
      super.avatar.FunBrain_so.data.segwayScene = "ManagersOffice";
      super.avatar.FunBrain_so.data.segwayX = 450;
      super.avatar.FunBrain_so.data.segwayY = 546;
   }
   function exitToSecurityOffice()
   {
      super.sceneContainer.securityExit.onRelease();
   }
   function setStreams()
   {
      this.i = 1;
      var _loc3_;
      while(this.i <= 10)
      {
         _loc3_ = super.sceneContainer["stream" + this.i];
         utils.ImageUtils.convertToBitmap(_loc3_.vectorArt,true);
         _loc3_.t = this.i * 2;
         this.streamsArray.push(_loc3_);
         this.i++;
      }
      this.streamUpdater = super.sceneContainer.createEmptyMovieClip("streamUpdater",super.sceneContainer.getNextHighestDepth());
      this.streamUpdater.onEnterFrame = Delegate.create(this,this.updateStreams);
   }
   function updateStreams()
   {
      this.i = 0;
      while(this.i < this.streamsArray.length)
      {
         if(this.i >= 7)
         {
            this.streamsArray[this.i].t += 0.05;
            this.streamsArray[this.i]._xscale = 4 * Math.sin(this.streamsArray[this.i].t * 6) + 100;
            this.streamsArray[this.i]._yscale = 20 * Math.sin(this.streamsArray[this.i].t) + 100;
         }
         else
         {
            this.streamsArray[this.i].t += 0.1;
            this.streamsArray[this.i]._xscale = 10 * Math.sin(this.streamsArray[this.i].t) + 90;
         }
         this.i++;
      }
   }
   function setCoin()
   {
      this.coinInHand = this._player.clip.avatar.hand1.createEmptyMovieClip("coinInHand",1);
      this.holdingCoin = false;
      this.coin.startX = this.coin._x;
      this.coin.startY = this.coin._y;
      this.coin.offsetAmount = 100;
      this.dropCoin();
   }
   function dropCoin()
   {
      this.coin.direction = 2 * Math.round(Math.random()) - 1;
      this.coin._x = this.coin.startX + this.coin.direction * this.coin.offsetAmount;
      this.coin._y = this.coin.startY;
      this.coin.vx = 8 * this.coin.direction;
      this.coin.vy = -6;
      this.coin.t = 0;
      this.coin.hasBounced = false;
      this.coin._visible = true;
      this.coin.onEnterFrame = Delegate.create(this,this.moveCoin);
   }
   function moveCoin()
   {
      this.coin.t += 0.2;
      this.coin._xscale = 100 * Math.sin(this.coin.t);
      this.coin._rotation += this.coin.direction * 2;
      if(this.coin.vy < 20)
      {
         this.coin.vy += super.gravity;
      }
      this.coin.vx *= 0.96;
      this.coin._x += this.coin.vx;
      this.coin._y += this.coin.vy;
      if(this.coin._y > 1615)
      {
         this.hideCoin();
      }
      else if(!this.coin.hasBounced && this.coin._y >= 1172)
      {
         this.coin.hasBounced = true;
         this.coin.vy *= -0.5;
         this.coin._y = 1172;
      }
      if(this.coin.hitTest(this._player.clip.avatar.hit))
      {
         this.hideCoin();
         this.collectCoin();
      }
   }
   function hideCoin()
   {
      this.coin._visible = false;
      this.coin.onEnterFrame = Delegate.create(this,this.waitForCoinDrop);
   }
   function waitForCoinDrop()
   {
      if(!this.holdingCoin && Math.random() * 31 * 6 < 1)
      {
         this.dropCoin();
      }
   }
   function collectCoin()
   {
      this.holdingCoin = true;
      if(!this.coinInHand.loaded)
      {
         this.coinInHand.loadMovie("scenes/islandNightWatch/assets/handHeldCoin.swf");
      }
      else
      {
         this.coinInHand._visible = true;
      }
   }
   function removeCoin()
   {
      delete this.coin.onEnterFrame;
      this.coin._visible = false;
   }
   function setRides()
   {
      this.i = 1;
      var _loc3_;
      var _loc4_;
      while(this.i <= 3)
      {
         _loc3_ = super.sceneContainer["ride" + this.i];
         utils.ImageUtils.convertToBitmap(_loc3_.vectorArt,true);
         _loc3_.bx = _loc3_._x;
         _loc3_.by = _loc3_._y;
         _loc3_.platform = super.sceneContainer["ridePlatform" + this.i];
         _loc4_ = super.sceneContainer["rideClick" + this.i];
         _loc3_.click = _loc4_;
         _loc4_.ride = _loc3_;
         _loc4_.onRelease = Delegate.create(this,this._player.clip.clickClipTarget,_loc4_);
         _loc4_.targetFunction = Delegate.create(this,this.reachRide,_loc4_);
         this.i++;
      }
   }
   function startRide(clip)
   {
      clip.t = 0;
      clip.mag = 0;
      clip.onEnterFrame = Delegate.create(this,this.moveRide,clip);
      clip.click._visible = false;
   }
   function moveRide(clip)
   {
      clip.t += 0.2;
      clip._rotation = clip.mag * Math.sin(clip.t);
      clip._y = clip.by + clip.mag * Math.sin(clip.t + 1.5);
      clip.platform._rotation = clip._rotation;
      clip.platform._y = clip._y;
      if(clip.t > 60)
      {
         clip.mag -= 0.1;
         if(clip.mag <= 0)
         {
            delete clip.onEnterFrame;
            clip.click._visible = true;
            if(this._player.clip.currentHit == clip.platform)
            {
               _root.manualSay(this._player.clip,"Well, that was disappointing.");
            }
         }
      }
      else if(clip.mag < 10)
      {
         clip.mag += 0.1;
      }
   }
   function reachRide(clip)
   {
      if(this.holdingCoin)
      {
         this.holdingCoin = false;
         this.coinInHand._visible = false;
         this.startRide(clip.ride);
      }
      else
      {
         _root.manualSay(this._player.clip,"It won\'t work\nwithout a coin.");
      }
   }
   function setOven()
   {
      super.sceneContainer.ovenClick.onRollOver = _root.useArrow;
      super.sceneContainer.ovenClick.onRelease = Delegate.create(this,this.clickOven);
   }
   function clickOven()
   {
      if(super.sceneContainer.ovenLights._visible)
      {
         super.sceneContainer.ovenLights._visible = false;
         super.sceneContainer.ovenHeat.onEnterFrame = Delegate.create(this,this.fadeOvenHeatOut);
         super.sceneContainer.ovenHeat.id = null;
      }
      else
      {
         super.sceneContainer.ovenLights._visible = true;
         super.sceneContainer.ovenHeat.onEnterFrame = Delegate.create(this,this.fadeOvenHeatIn);
         super.sceneContainer.ovenHeat.id = "hit";
         super.sceneContainer.ovenHeat.funcName = "enemyHit";
         super.sceneContainer.ovenHeat.hitSpin = -6;
         super.sceneContainer.ovenHeat.hitSpeed = 10;
         super.sceneContainer.ovenHeat.hitVSpeed = -10;
         super.sceneContainer.ovenHeat.comicSound = "ouch";
      }
   }
   function fadeOvenHeatOut()
   {
      if(super.sceneContainer.ovenHeat._alpha > 0)
      {
         super.sceneContainer.ovenHeat._alpha -= 1;
      }
   }
   function fadeOvenHeatIn()
   {
      if(super.sceneContainer.ovenHeat._alpha < 100)
      {
         super.sceneContainer.ovenHeat._alpha += 1;
      }
   }
   function setSnake()
   {
      if(super.avatar.checkEvent("nightwatch_sawSnakeInTanning"))
      {
         this.snakePeek._visible = true;
         this.snakePeek.onEnterFrame = Delegate.create(this,this.waitForSnakePeek);
         this.snakePeek.onRollOver = _root.useArrow;
         this.snakePeek.onRelease = Delegate.create(this,this.clickSnakePeek);
      }
      else
      {
         this.startingSnake = true;
      }
   }
   function clickSnakePeek()
   {
      _root.manualSay(this._player.clip,"He\'s too quick!\nMaybe the pet store owner\nhas some advice.");
   }
   function waitForSnakePeek()
   {
      if(Math.abs(this._player.clip._x - this.snakePeek._x) < 250)
      {
         if(this.snakePeek.canPeek)
         {
            this.snakePeek.canPeek = false;
            this.snakePeek.play();
         }
      }
      else
      {
         this.snakePeek.canPeek = true;
      }
   }
   function startSnake()
   {
      this.snakeLead._visible = true;
      this.snakeLead.vx = 4;
      this.snakeLead._x = this._player.clip._x + 500;
      this.snakeLead._y = this._player.clip._y;
      this.snakeLead._xscale *= -1;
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
      this.snakeLead._x += this.snakeLead.vx;
   }
   function startSnakeToy()
   {
      delete super.sceneContainer.placeFunction;
      delete this.snakePeek.onEnterFrame;
      this.snakePeek._visible = false;
      this.snakeToy._visible = true;
      this.snakeToy.vx = 4;
      this.snakeToy.play();
      this.snakeToy.startMoving = Delegate.create(this,this.startMovingSnakeToy);
   }
   function startMovingSnakeToy()
   {
      this.snakeToy.onEnterFrame = Delegate.create(this,this.moveSnakeToy);
      this._player.clip._xscale = this._player.clip.charScale;
      super.timer.setTimer(3,Delegate.create(this,this.completedSnakeToy));
   }
   function moveSnakeToy()
   {
      if(this.snakeToy.vx < 6)
      {
         this.snakeToy.vx += 0.5;
      }
      else
      {
         this.snakeToy.vx += 0.1;
      }
      this.snakeToy._x += - this.snakeToy.vx;
   }
   function useToyBird()
   {
      if(this.snakePeek._visible && Math.abs(this.snakePeek._x - this._player.clip._x) < 300 && this._player.clip._y > 1400)
      {
         _root.takeClick._visible = true;
         this._player.moveToPoint(new flash.geom.Point(3100,1724));
         super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.placeToyBird));
      }
      else if(_root.avatar.checkEvent("nightwatch_snakeIsMissing") && !_root.avatar.checkEvent("nightwatch_fedSnake"))
      {
         _root.manualSay(_root.camera.scene.char,"I\'ll have to catch up\nto the snake before I\ncan feed him the bird.");
      }
      else
      {
         _root.manualSay(this._player.clip,"There\'s no reason to use\nthe toy bird right here.");
      }
   }
   function placeToyBird()
   {
      this._player.clip._xscale = - this._player.clip.charScale;
      this._player.clip.action("place");
      super.sceneContainer.placeFunction = Delegate.create(this,this.startSnakeToy);
   }
   function completedSnakeToy()
   {
      _root.takeClick._visible = false;
      super.avatar.completeEvent("nightwatch_fedSnake");
      super.avatar.deleteItem(this.toyBirdNum);
      this.sharedContent.incomingCallEvent("petShopOwner","fedSnake");
   }
   function setSecurityCart()
   {
      if(this._player.clip._y > 1300)
      {
         this.sharedContent.loadSecurityCart();
         this.crashRemains2.wait = 120;
         this.crashRemains2.onEnterFrame = Delegate.create(this,this.checkForCartCatch);
      }
   }
   function checkForCartCatch()
   {
      if(super.avatar.FunBrain_so.data.segwayEntered && this._player.clip.avatar.hit.hitTest(super.sceneContainer.securityCartContainer.securityCart))
      {
         if(this._player.clip._x < 1400 && this._player.clip._y > 1600)
         {
            delete this.crashRemains2.onEnterFrame;
            _root.takeClick._visible = true;
            super.sceneContainer.securityCartContainer.pt20.targetFunction = Delegate.create(this,this.crashCart);
            this._player.moveToPoint(new flash.geom.Point(1550,1724));
         }
         else if(this.crashRemains2.wait > 120)
         {
            this.crashRemains2.wait = 0;
            _root.manualSay(this._player.clip,"I might be able to catch him if I\nsneak up from the back when he\ncomes down the escalator.");
         }
      }
      this.crashRemains2.wait++;
   }
   function crashCart()
   {
      this.securityCart = super.sceneContainer.securityCartContainer.securityCart;
      this.securityCart.onEnterFrame = Delegate.create(this,this.flipCart);
      _root.showSound("crunch",this.securityCart._x + 75,this.securityCart._y,3);
      this.securityCart.cart.charClip.action("falling");
      super.timer.setTimer(1,Delegate.create(this,this.finishCrash));
   }
   function flipCart()
   {
      this.securityCart._rotation += (35 - this.securityCart._rotation) / 2;
      this.securityCart._x += (1605 - this.securityCart._x) / 2;
      this.securityCart._y += (1665 - this.securityCart._y) / 2;
      this.securityCart.cart.charClip._x += -10;
      this.securityCart.cart.charClip._y += -20;
   }
   function finishCrash()
   {
      this.crashRemains2._visible = true;
      this.securityCart.cart.charClip._visible = false;
      delete this.securityCart.onEnterFrame;
      this._player.moveToPoint(new flash.geom.Point(this.snakeSegway._x,this.snakeSegway._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.exitSegwayToRobot1));
   }
   function exitSegwayToRobot1()
   {
      super.timer.setTimer(0.5,Delegate.create(this,this.exitSegwayToRobot2));
   }
   function exitSegwayToRobot2()
   {
      super.sceneContainer.segway.clickExitSegway();
      super.sceneContainer.segway.segwayBody._rotation = 0;
      this._player.clip.clickClipTarget(this.crashRemains2);
      this.crashRemains2.targetFunction = Delegate.create(this,this.discoverRobot);
   }
   function discoverRobot()
   {
      this._player.clip._visible = true;
      this._player.clip.speedFactor = 1;
      super.eventManager.removeAll(this._player,"player");
      _root.manualSay(this._player.clip,"The training robot!?\nI\'ve been fooled!");
      this._player.clip.sayFunction = Delegate.create(this,this.showSnakeSegway);
   }
   function showSnakeSegway()
   {
      delete this._player.clip.sayFunction;
      this.snakeSegway._visible = true;
      this.snakeSegway.play();
      super.sceneContainer.panChar = this.snakeSegway;
      this.snakeSegway.vx = 0;
      this.snakeSegway.startMoving = Delegate.create(this,this.startMovingSnakeSegway);
      super.sceneContainer.segway._visible = false;
   }
   function startMovingSnakeSegway()
   {
      this.snakeSegway.onEnterFrame = Delegate.create(this,this.moveSnakeSegway);
   }
   function moveSnakeSegway()
   {
      if(this.snakeSegway.vx < 20)
      {
         this.snakeSegway.vx += 2;
      }
      this.snakeSegway._x += this.snakeSegway.vx;
      if(this.snakeSegway._x > super.rightLimit + 100)
      {
         delete this.snakeSegway.onEnterFrame;
         this.snakeSegway._visible = false;
         super.sceneContainer.panChar = this._player.clip;
         _root.takeClick._visible = false;
         this.sharedContent.incomingCallEvent("securityGuard","fooled");
         super.avatar.completeEvent("nightwatch_fooledByThief");
      }
   }
   function setFinalThief()
   {
      _root.takeClick._visible = true;
      this.catchingFinalThief = true;
      this._thief.clip.startGround = this._thief.clip.ground;
      this._watchman.clip._xscale *= -1;
      this._watchman.clip.interaction = "phrase";
      this._watchman.clip.talkyText = "I called the real cops!\nThey\'ll take it from here!";
      this._owner.clip.interaction = "phrase";
      this._owner.clip.talkyText = "His plan was to replace my most valuable\ncard with a copy and hope I never noticed!\nBut you caught him just in time!";
      this._owner.clip._xscale *= -1;
      this._cop1.clip._xscale *= -1;
      this._cop2.clip._xscale *= -1;
   }
   function startFinalThief()
   {
      var _loc4_ = new flash.geom.Point(1590,550);
      this._player.clip._x = _loc4_.x;
      this._player.clip._y = _loc4_.y;
      this._player.clip._xscale = this._player.clip.charScale;
      this._thief.clip._x = _loc4_.x;
      this._thief.clip._y = _loc4_.y;
      this._thief.clip._xscale = - this._thief.clip.charScale;
      _root.camera._x = - this._player.clip._x + 320;
      _root.camera._y = 0;
      this._player.clip.maxSpeed = 100;
      this._thief.clip.maxSpeed = 100;
      this._player.clip.hitChar(-6,0,12);
      this._thief.clip.hitChar(8,0,9);
      this._thief.clip.ground = this._thief.clip.startGround;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.waitForLanding);
      this.baseballCardAnimation._visible = true;
      this.baseballCardAnimation.play();
   }
   function waitForLanding()
   {
      if(!this._player.clip.jumping && this._player.clip.charState == "stand")
      {
         delete super.sceneContainer.onEnterFrame;
         this._player.clip.action("dizzy");
         super.timer.setTimer(1,Delegate.create(this,this.finale1));
      }
   }
   function finale1()
   {
      _root.manualSay(this._thief.clip,"I\'m going to sell\nthis for millions!");
      this._thief.clip.action("place");
      this._thief.clip.sayFunction = Delegate.create(this,this.finale2);
   }
   function finale2()
   {
      delete this._thief.clip.sayFunction;
      this._thief.clip.action("laugh");
      super.timer.setTimer(0.5,Delegate.create(this,this.finale3));
   }
   function finale3()
   {
      this.snakeSegway._visible = true;
      this.snakeSegway.gotoAndStop("riding");
      this.snakeSegway._xscale *= -1;
      this.snakeSegway._x = 2560;
      this.snakeSegway._y = 1176;
      this.snakeSegway.vx = -15;
      this.snakeSegway.vy = 0;
      this.snakeSegway.gx = this._thief.clip._x;
      this.snakeSegway.onEnterFrame = Delegate.create(this,this.moveSnakeFinale);
   }
   function moveSnakeFinale()
   {
      this.snakeSegway._x += this.snakeSegway.vx;
      this.snakeSegway._y += this.snakeSegway.vy;
      if(this.snakeSegway._x <= this.snakeSegway.gx)
      {
         if(this.snakeSegway.vy == 0)
         {
            this._thief.clip.hitChar(-8,-12,-20,"whack");
            this._player.clip.charState = null;
         }
         this.snakeSegway.vy += 0.5;
         if(this.snakeSegway._y > super.baseGround)
         {
            delete this.snakeSegway.onEnterFrame;
            this.snakeSegway._visible = false;
            this.finale4();
         }
      }
   }
   function finale4()
   {
      this._thief.clip.avatar._rotation = 0;
      this._thief.clip.speed = 0;
      this._thief.clip.vSpeed = 0;
      this._thief.clip._x = 1142;
      this._thief.clip._y = super.baseGround;
      this._thief.clip.targetX = this._thief.clip._x;
      this._thief.clip.targetY = this._thief.clip._y;
      this._thief.clip.avatar.gotoAndPlay("dizzy");
      this._thief.clip._xscale = -100;
      _root.panMax = 20;
      super.sceneContainer.panChar = this._thief.clip;
      super.sceneContainer.bounce1.id = null;
      super.sceneContainer.bounce2.id = null;
      this._watchman.clip.onPress();
      this._watchman.clip.sayFunction = Delegate.create(this,this.finale5);
   }
   function finale5()
   {
      delete this._watchman.clip.sayFunction;
      this._watchman.clip._xscale *= -1;
      this._cop1.clip.action("pointitem");
      super.timer.setTimer(0.3,Delegate.create(this,this.finale6));
   }
   function finale6()
   {
      this._thief.clip.avatar.facialFrame = 1;
      this._thief.clip.avatar.loadPart("facial",1);
      super.timer.setTimer(2.5,Delegate.create(this,this.finale7));
      _root.manualSay(this._player.clip,"The print shop owner!");
   }
   function finale7()
   {
      _root.manualSay(this._thief.clip,"I would have gotten away\nwith it if not for this\nmeddling security guard!");
      this._thief.clip.sayFunction = Delegate.create(this,this.finale8);
   }
   function finale8()
   {
      _root.manualSay(this._cop1.clip,"You\'ll have plenty of\ntime to think about your crime\nin the slammer.");
      this._cop1.clip.sayFunction = Delegate.create(this,this.finale9);
   }
   function finale9()
   {
      this._cop2.moveToPoint(new flash.geom.Point(-500,super.baseGround));
      this._thief.clip.followPlayer(this._cop2.clip);
      this._cop1.clip.followPlayer(this._thief.clip);
      super.timer.setTimer(3,Delegate.create(this,this.finale10));
   }
   function finale10()
   {
      super.sceneContainer.panChar = this._player.clip;
      this._owner.clip.onPress();
      this._owner.clip.sayFunction = Delegate.create(this,this.finale11);
   }
   function finale11()
   {
      _root.manualSay(this._owner.clip,"I can\'t give you my card, but\nhere\'s a token of my appreciation!");
      this._owner.clip.sayFunction = Delegate.create(this,this.finale12);
   }
   function finale12()
   {
      delete this._owner.clip.sayFunction;
      _root.pickedItem = this.medallionNum;
      super.avatar.getItem(this.medallionNum);
      super.popup("congratsBonus.swf",true);
      _root.panMax = 70;
      super.sceneContainer.bounce1.id = "hit";
      super.sceneContainer.bounce2.id = "hit";
      this._owner.moveToPoint(new flash.geom.Point(this._owner.clip._x + 600,super.baseGround));
      super.eventManager.add(this._owner,"npc","ReachedPoint",Delegate.create(this,this.finale13));
      this._thief.destroy();
      this._cop1.destroy();
      this._cop2.destroy();
   }
   function finale13()
   {
      super.eventManager.remove(this._owner,"npc","ReachedPoint");
      this.setBonusQuest();
      this._watchman.clip.onPress();
   }
   function setBonusQuest()
   {
      this._watchman.clip.interaction = "phrase";
      this._watchman.clip.talkyText = "Nice work, but don\'t put\nyour guard down yet. You never\nknow what might go wrong.";
      this._watchman.clip.sayFunction = Delegate.create(this,this.showBonusQuest);
      this._watchman.clip.targetFunction = Delegate.create(this,this.timeOutBonusQuest);
      this._owner.clip._x = super.rightLimit + 300;
      this._owner.clip.targetX = this._owner.clip._x;
   }
   function timeOutBonusQuest()
   {
      _root.takeClick._visible = true;
   }
   function setRoboTeen()
   {
      this.keepRoboTeen = true;
      this._roboteen1.clip._x = super.rightLimit + 100;
      this._roboteen1.clip.targetX = this._roboteen1.clip._x;
      this._roboteen1.clip.Static = true;
   }
   function showBonusQuest()
   {
      _root.takeClick._visible = false;
      super.popup("NightWatch/bonusQuest.swf",true);
      super.sceneContainer.continueBonusQuest = Delegate.create(this,this.startBonusQuest);
   }
   function startBonusQuest()
   {
      _root.takeClick._visible = true;
      super.sceneContainer.panChar = this._owner.clip;
      this._roboteen1.clip.canRun = true;
      this._roboteen1.clip.maxSpeed = 20;
      this._roboteen1.moveToPoint(new flash.geom.Point(super.leftLimit - 200,super.baseGround));
      this._owner.clip.canRun = true;
      this._owner.clip.maxSpeed = 20;
      this._owner.moveToPoint(new flash.geom.Point(this._player.clip._x + 250,super.baseGround));
      super.eventManager.add(this._owner,"npc","ReachedPoint",Delegate.create(this,this.bonus1));
   }
   function bonus1()
   {
      this._owner.clip._xscale = 100;
      this._watchman.clip._xscale = -100;
      _root.manualSay(this._owner.clip,"There’s been a robbery!");
      this._owner.clip.sayFunction = Delegate.create(this,this.bonus2);
   }
   function bonus2()
   {
      _root.manualSay(this._watchman.clip,"We know. We took care of it.\nThe burglar is in handcuffs.");
      this._watchman.clip.sayFunction = Delegate.create(this,this.bonus3);
   }
   function bonus3()
   {
      _root.manualSay(this._owner.clip,"Not that. That robot went haywire\nand stole my collectible trading\ncards featuring the greatest\nCanadian athletes of the 1960s!");
      this._owner.clip.sayFunction = Delegate.create(this,this.bonus4);
   }
   function bonus4()
   {
      _root.manualSay(this._watchman.clip,"The Loitering Teen bot is mischievous, but\nhe’s not destructive. My guess is that all\nthose cards are scattered around the mall.");
      this._watchman.clip.sayFunction = Delegate.create(this,this.bonus5);
   }
   function bonus5()
   {
      _root.manualSay(this._owner.clip,"Someone’s got to find them.\nIt’s the complete set!");
      this._owner.clip.sayFunction = Delegate.create(this,this.bonus6);
   }
   function bonus6()
   {
      this._watchman.clip._xscale = 100;
      super.sceneContainer.panChar = this._player.clip;
      this._watchman.clip.talkyText = "Your shift doesn’t end for another\ntwo hours! Find those cards and\nbring them back to Slugger’s!";
      this._watchman.clip.onPress();
      this._watchman.clip.sayFunction = Delegate.create(this,this.bonus7);
   }
   function bonus7()
   {
      delete this._watchman.clip.targetFunction;
      delete this._watchman.clip.sayFunction;
      delete this._owner.clip.sayFunction;
      this._owner.clip.canRun = false;
      this._owner.clip.maxSpeed = 6;
      this._owner.moveToPoint(new flash.geom.Point(super.rightLimit + 100,super.baseGround));
      super.eventManager.remove(this._owner,"npc","ReachedPoint");
      delete this._owner.clip.onRollOver;
      delete this._owner.clip.onPress;
      super.avatar.completeEvent("nightwatch_startedBonusQuest");
      _root.takeClick._visible = false;
   }
   function getCard2()
   {
      this.sharedContent.getBonusInterface().collectCard(2,this.card2);
   }
   function clickCard3()
   {
      this._player.clip.clickClipTarget(this.card3);
   }
   function checkCard3Hit()
   {
      if(this._player.clip.avatar.hit.hitTest(this.card3))
      {
         delete this.card3.onEnterFrame;
         this.sharedContent.getBonusInterface().collectCard(3,this.card3);
      }
   }
}
