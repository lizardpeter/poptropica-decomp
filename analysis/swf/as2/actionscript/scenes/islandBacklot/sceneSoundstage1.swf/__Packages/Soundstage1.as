class Soundstage1 extends BacklotScene
{
   var _carson;
   var _cat;
   var _conrad;
   var _erin;
   var _kirk;
   var _kirk2;
   var _lauren;
   var _player;
   var _x;
   var _xscale;
   var _y;
   var clapboard;
   var curChar;
   var express;
   var kirkScale;
   var removeMovieClip;
   var s;
   var vx;
   var xspeed;
   var yspeed;
   var onPlatform = 0;
   var cnt = 0;
   var outTime = 0;
   var startedMove = false;
   var windXSpeed = -15;
   var windYSpeed = 6;
   var depth = 1;
   function Soundstage1(container, base)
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
      super.baseGround = 1235;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Soundstage 1";
      super.roomNo = 790;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToBitmap(super.sceneContainer.top_mc,false);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._carson = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16441545,6710886,"squint",69,"bl_carson",1,"bl_carson","bl_carson","bl_carson",1,1,1,1),[0,0,0,0]);
      this._conrad = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,13806194,4536617,"casual",66,"goat6",1,"bartenderpub","wlgoon","huntergiveup",1,1,1,1),[0,0,0,0]);
      this._kirk = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,16441545,0,"casual",131,"sideburns2",1,"wwpospector","nim2","nim2",1,1,1,1),[0,0,0,0]);
      this._kirk2 = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16441545,0,"casual",131,"sideburns2",1,"wwpospector","nim2","nim2",1,1,1,1),[0,0,0,0]);
      this._cat = super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(1,16750899,16750899,"squint","cat",1,"cat","cat","bare","bare","cat",1),[0,0,0,0]);
      this._lauren = super.characterManager.addNpc(super.sceneContainer.char7,new entity.character.NpcLook(1,16376778,10066329,"1",353,"bl_lauren","bl_lauren","bl_lauren","bl_lauren","bl_lauren",1,1,"bl_lauren",1),[0,0,0,0]);
      this._erin = super.characterManager.addNpc(super.sceneContainer.char8,new entity.character.NpcLook(1,16376778,10066329,1,353,"bl_erin","grandma","bl_erin","bl_erin","girlskirt3",1,1,"bl_erin",1),[0,0,0,0]);
      this._cat.clip.isCreature = true;
      this._cat.clip.isMasked = true;
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._cat.clip.setMask(super.sceneContainer.catmask);
      super.sceneContainer.snow_mc.setMask(super.sceneContainer.snowmask);
      this._cat.clip._xscale = this._cat.clip._yscale = this._cat.clip.charScale = 70;
      delete this._cat.clip.onRollOver;
      delete this._cat.clip.onPress;
      this._kirk2.clip._visible = false;
      this.kirkScale = this._kirk2.clip.avatar._xscale;
      super.sceneContainer.speech_mc._xscale = super.sceneContainer.speech_mc._yscale = 0;
      this._erin.clip._visible = false;
      this._lauren.clip._visible = false;
      if(super.avatar.checkEvent("backlot_gaveKirkCoffee"))
      {
         if(!super.avatar.checkEvent("backlot_completeSoundstage1"))
         {
            if(super.avatar.checkEvent("backlot_cameraChat"))
            {
               this._conrad.clip._visible = false;
               this.playerToCamera();
            }
            else if(super.avatar.checkEvent("backlot_conradLeft"))
            {
               this._conrad.clip._visible = false;
               _root.takeClick._visible = true;
               super.timer.setTimer(0.5,Delegate.create(this,this.carsonSay2));
            }
            else
            {
               _root.takeClick._visible = true;
               super.timer.setTimer(0.5,Delegate.create(this,this.carsonSay));
            }
            this._carson.clip._xscale = -100;
            this._kirk.clip._visible = false;
            this._kirk2.clip._visible = true;
            this._kirk.clip.avatar.itemFrame = "flashlight";
            this._kirk.clip.avatar.loadPart("item",this._kirk.clip.avatar.itemFrame);
            this._kirk2.clip.avatar.itemFrame = "flashlight";
            this._kirk2.clip.avatar.loadPart("item",this._kirk2.clip.avatar.itemFrame);
            this._kirk2.clip.avatar.gotoAndPlay("impatient");
            super.sceneContainer.onEnterFrame = Delegate.create(this,this.shootUpdate);
         }
         else
         {
            this._conrad.clip._visible = false;
            this._carson.clip._visible = false;
            this._kirk.clip._visible = false;
         }
      }
      else if(!super.avatar.checkEvent("backlot_disruptedKirk"))
      {
         super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
         this._conrad.clip.checkHits = true;
         this._conrad.clip.targetY = this._conrad.clip._y = 1019;
         this._conrad.clip.interaction = "phrase";
         this._conrad.clip.talkyText = "Shhh!";
         this._carson.clip.interaction = "phrase";
         this._carson.clip.talkyText = "We are filming!";
      }
      else
      {
         this._carson.clip._visible = false;
         this._kirk.clip._visible = false;
         this._conrad.clip.checkHits = true;
         this._conrad.clip.targetY = this._conrad.clip._y = 1019;
         this._conrad.clip.interaction = "phrase";
         this._conrad.clip.talkyText = "Kirk Strayer is a jerk, all\nright, but the camera loves him!";
      }
      if(super.avatar.checkEvent("backlot_day2Started"))
      {
         if(!super.avatar.checkEvent("backlot_sawSisters"))
         {
            super.sceneContainer.camera.getItemFunction = Delegate.create(this,this.tookCamera);
            super.sceneContainer.camera.id = "hit";
            super.sceneContainer.camera.item = this.movieCameraNum;
            super.sceneContainer.camera.funcName = "itemHit";
            super.sceneContainer.camera.onRollOver = _root.useArrow;
            super.sceneContainer.camera.onRelease = Delegate.create(this,this.getCameraOnRelease);
         }
         else
         {
            super.sceneContainer.camera._visible = false;
         }
      }
   }
   function getCameraOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.sceneContainer.camera._x,super.sceneContainer.camera._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.cameraPosition));
   }
   function cameraPosition()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
   }
   function tookCamera()
   {
      _root.takeClick._visible = true;
      super.sceneContainer.speech_mc._x = this._player.clip._x - 323;
      caurina.transitions.Tweener.addTween(super.sceneContainer.speech_mc,{time:1,_xscale:100,_yscale:100,delay:0});
      super.timer.setTimer(6,Delegate.create(this,this.enterSisters));
   }
   function enterSisters()
   {
      if(this._player.clip._xscale < 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      caurina.transitions.Tweener.addTween(super.sceneContainer.speech_mc,{time:0.5,_xscale:0,_yscale:0,delay:0});
      this._erin.clip._visible = true;
      this._lauren.clip._visible = true;
      super.cameraTarget = this._erin;
      this._erin.moveToPoint(new flash.geom.Point(1835,1235));
      this._lauren.moveToPoint(new flash.geom.Point(1735,1235));
      super.eventManager.add(this._lauren,"npc","ReachedPoint",Delegate.create(this,this.startSisterChat));
   }
   function startSisterChat()
   {
      super.eventManager.remove(this._lauren,"npc","ReachedPoint");
      super.cameraTarget = this._player;
      _root.manualSay(this._player.clip,"Who are you?");
      this._player.clip.sayFunction = Delegate.create(this,this.sisterChat1);
   }
   function sisterChat1()
   {
      delete this._player.clip.sayFunction;
      super.cameraTarget = this._lauren;
      _root.manualSay(this._lauren.clip,"We\'re the Warren Sisters,\nthe owners of Grand Majestic\nStudios! And you\'re\ntrespassing on our property.");
      this._lauren.clip.sayFunction = Delegate.create(this,this.sisterChat2);
   }
   function sisterChat2()
   {
      delete this._lauren.clip.sayFunction;
      super.cameraTarget = this._erin;
      _root.manualSay(this._erin.clip,"Stealing from us!");
      this._erin.clip.sayFunction = Delegate.create(this,this.sisterChat3);
   }
   function sisterChat3()
   {
      delete this._erin.clip.sayFunction;
      super.cameraTarget = this._player;
      _root.manualSay(this._player.clip,"I wasn\'t --");
      this._player.clip.sayFunction = Delegate.create(this,this.sisterChat4);
   }
   function sisterChat4()
   {
      delete this._player.clip.sayFunction;
      super.cameraTarget = this._lauren;
      _root.manualSay(this._lauren.clip,"We\'ve caught you red-handed.");
      this._lauren.clip.sayFunction = Delegate.create(this,this.sisterChat5);
   }
   function sisterChat5()
   {
      delete this._lauren.clip.sayFunction;
      super.cameraTarget = this._erin;
      _root.manualSay(this._erin.clip,"You just stay right where you\nare. Security will be here\nin a moment to arrest you.");
      this._erin.clip.sayFunction = Delegate.create(this,this.sisterChat6);
   }
   function sisterChat6()
   {
      delete this._erin.clip.sayFunction;
      super.cameraTarget = this._player;
      _root.manualSay(this._player.clip,"You have to catch me first!");
      this._player.clip.sayFunction = Delegate.create(this,this.sisterChat7);
   }
   function sisterChat7()
   {
      delete this._player.clip.sayFunction;
      super.avatar.completeEvent("backlot_sawSisters");
      this._player.moveToPoint(new flash.geom.Point(2453,1235));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.sisterChat8));
   }
   function sisterChat8()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      super.char.loadScene("BacklotTopdown",185,200);
   }
   function removeSnow()
   {
      super.sceneContainer.snow_mc.snow.removeMovieClip();
   }
   function spawnSnow()
   {
      var _loc3_ = 0;
      while(_loc3_ <= 3)
      {
         this.s = super.sceneContainer.snow_mc.attachMovie("Snow","s" + this.depth,this.depth++);
         this.s._x = Math.floor(Math.random() * 166) + 640;
         this.s._y = Math.floor(Math.random() * 339) + 116;
         this.s._xscale = this.s._yscale = 16 + 30 * Math.random();
         this.s.vx = -2 + 4 * Math.random();
         this.s.vy = -1 + 2 * Math.random();
         this.s.xspeed = this.windXSpeed;
         this.s.yspeed = this.windYSpeed;
         this.s.onEnterFrame = function()
         {
            this._x += this._xscale * (this.xspeed + this.vx) / 50;
            this._y += this._xscale * this.yspeed / 100;
            if(this._x < 0 || this._y > 943)
            {
               this.removeMovieClip();
            }
         };
         _loc3_ = _loc3_ + 1;
      }
   }
   function carsonSay()
   {
      super.cameraTarget = this._carson;
      _root.manualSay(this._carson.clip,"Unbelievable! We have\nto get this shot!");
      this._carson.clip.sayFunction = Delegate.create(this,this.carsonSay1);
   }
   function carsonSay1()
   {
      delete this._carson.clip.sayFunction;
      super.cameraTarget = this._conrad;
      _root.manualSay(this._conrad.clip,"Sorry, union rules. I can\'t\nwork another minute today.");
      this._conrad.clip.sayFunction = Delegate.create(this,this.conradLeave);
   }
   function conradLeave()
   {
      delete this._conrad.clip.sayFunction;
      this._conrad.clip.canRun = false;
      this._conrad.clip.checkHits = true;
      this._conrad.moveToPoint(new flash.geom.Point(2453,1235));
      super.eventManager.add(this._conrad,"npc","ReachedPoint",Delegate.create(this,this.conradLeft));
   }
   function conradLeft()
   {
      super.eventManager.remove(this._conrad,"npc","ReachedPoint");
      super.avatar.completeEvent("backlot_conradLeft");
      this.carsonSay2();
   }
   function carsonSay2()
   {
      super.cameraTarget = this._carson;
      this._conrad.clip._visible = false;
      _root.manualSay(this._carson.clip,"You there! Think you\ncan handle a camera?");
      this._carson.clip.sayFunction = Delegate.create(this,this.carsonSay3);
   }
   function carsonSay3()
   {
      delete this._carson.clip.sayFunction;
      super.cameraTarget = this._player;
      _root.manualSay(this._player.clip,"I can try...");
      this._player.clip.sayFunction = Delegate.create(this,this.carsonSay6);
   }
   function carsonSay6()
   {
      delete this._player.clip.sayFunction;
      super.cameraTarget = this._carson;
      _root.manualSay(this._carson.clip,"Keep Kirk in the center of the\nscreen. That\'s all you need to do.");
      super.avatar.completeEvent("backlot_cameraChat");
      this._carson.clip.sayFunction = Delegate.create(this,this.playerToCamera);
   }
   function playerToCamera()
   {
      delete this._carson.clip.sayFunction;
      super.cameraTarget = this._player;
      _root.takeClick._visible = false;
      this._carson.clip.interaction = "phrase";
      this._carson.clip.talkyText = "Go on then, get filming.";
      this._kirk2.clip.interaction = "phrase";
      this._kirk2.clip.talkyText = "I am waiting on you!";
      super.sceneContainer.camera.onRollOver = _root.useArrow;
      super.sceneContainer.camera.onRelease = Delegate.create(this,this.cameraOnRelease);
      this.curChar = this._kirk2;
   }
   function cameraOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(1985,1019));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.startShootScene));
   }
   function startShootScene()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(this._player.clip._xscale < 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      _root.takeClick._visible = true;
      this._player.clip.avatar.gotoAndPlay("salute");
      super.sceneContainer.camera.gotoAndPlay(2);
      super.timer.setTimer(0.5,Delegate.create(this,this.shootTheScene));
      this.onPlatform = 1;
   }
   function shootTheScene()
   {
      this.clapboard = super.sceneContainer.attachMovie("Clapboard","clapboard",super.sceneContainer.getNextHighestDepth());
      this.clapboard._x = this._player.clip._x;
      this.clapboard._y = this._player.clip._y - 100;
      this.clapboard.init(1,Delegate.create(this,this.showTheCamera));
      this.clapboard.animateIn();
   }
   function showTheCamera()
   {
      this._carson.clip._xscale = 100;
      super.sceneContainer.showCameraOverlay();
      super.timer.setTimer(3,Delegate.create(this,this.carsonSayAct));
      super.sceneContainer.clapboard.removeMovieClip();
   }
   function carsonSayAct()
   {
      _root.manualSay(this._carson.clip,"Action!");
      this._carson.clip.sayFunction = Delegate.create(this,this.startKirkMove);
   }
   function startKirkMove()
   {
      delete this._carson.clip.sayFunction;
      this.startedMove = true;
      this._kirk2.clip.canRun = false;
      this._kirk2.clip.maxSpeed = this._kirk2.clip.walkMaxSpeed = 3;
      this._kirk2.clip.animationFrameSuffix = "Ninja";
      this._kirk2.moveToPoint(new flash.geom.Point(1450,1180));
      super.timer.setTimer(0.25,Delegate.create(this,this.doEyes));
   }
   function doEyes()
   {
      this._kirk2.clip.avatar.head.eyes.gotoAndStop("open");
      this._kirk2.clip.avatar.head.eyes.pupils.gotoAndStop("roll");
   }
   function shootUpdate()
   {
      if(this.startedMove == true)
      {
         if(!this.curChar.clip.hit.hitTest(_root.cameraOverlayMC.hit))
         {
            this.outTime++;
            if(this.outTime > 30)
            {
               super.timer.setTimer(0.1,Delegate.create(this,this.resetTheTimer));
               this.loseScene();
            }
         }
         else
         {
            this.outTime = 0;
         }
         if(this._kirk2.clip.vSpeed != 0 || this._kirk2.clip.avatar.head.mouth._currentframe >= 20 && this._kirk2.clip.avatar.head.mouth._currentframe <= 26)
         {
            this._kirk2.clip.avatar.head.mouth.gotoAndStop("angry");
         }
         if(this.onPlatform == 1)
         {
            if(this._kirk2.clip._x < 1460)
            {
               this.onPlatform = 2;
               this.lightOnSled();
            }
         }
         else if(this.onPlatform == 2)
         {
            if(this._kirk2.clip._x < 1225)
            {
               this.onPlatform = 3;
               this.lightOnBear();
            }
         }
         else if(this.onPlatform == 3)
         {
            if(this._kirk2.clip._x < 785)
            {
               this.onPlatform = 4;
               this.pointAtDoor();
            }
         }
         else if(this.onPlatform == 4)
         {
            if(this._kirk2.clip._x < 780 && this._kirk2.clip._y < 1453)
            {
               this.onPlatform = 5;
               super.timer.setTimer(1,Delegate.create(this,this.moveStairsTop));
            }
         }
         else if(this.onPlatform == 5)
         {
            if(this._kirk2.clip._x < 655 && this._kirk2.clip._y < 920)
            {
               this.onPlatform = 6;
               super.timer.setTimer(0.2,Delegate.create(this,this.jumpToLedge));
            }
         }
         else if(this.onPlatform == 6)
         {
            if(this._kirk2.clip._x > 780)
            {
               this._kirk2.moveToPoint(new flash.geom.Point(930,777));
            }
            if(this._kirk2.clip._x > 910)
            {
               this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 3;
               this.onPlatform = 7;
               this.startledByWindow();
            }
         }
         else if(this.onPlatform == 7)
         {
            if(this._kirk2.clip._x > 1480)
            {
               this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 3;
               this.onPlatform = 8;
               this.startledByFire();
            }
         }
         else if(this.onPlatform == 8)
         {
            if(this._kirk2.clip._x < 850)
            {
               this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 3;
               this.onPlatform = 9;
               this.startledByPlates();
            }
         }
         else if(this.onPlatform == 9)
         {
            if(this._kirk2.clip._x < 755 && this._kirk2.clip._y > 1015)
            {
               this.onPlatform = 10;
               this._kirk2.clip._visible = false;
               this._kirk.clip._xscale = -100;
               this._kirk.clip._visible = true;
               this.curChar = this._kirk;
               this.contiueDownStairs();
            }
         }
         else if(this.onPlatform == 10)
         {
            if(this._kirk.clip._x > 1000)
            {
               this.onPlatform = 11;
               this.startledByBear();
            }
         }
         else if(this.onPlatform == 11)
         {
            if(this._kirk.clip._x < 710)
            {
               this.onPlatform = 12;
               this.startledByChest();
            }
         }
         else if(this.onPlatform == 12)
         {
            if(this._kirk.clip._x > 790)
            {
               this.onPlatform = 13;
               this.noticeGhost();
            }
         }
         else if(this.onPlatform == 13)
         {
            if(this._kirk.clip._x > 1740)
            {
               this.onPlatform = 14;
               this.finishScene();
            }
         }
      }
   }
   function resetTheTimer()
   {
   }
   function lightOnSled()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.gotoAndPlay("pointLight");
         this.express = "ooh";
         super.timer.setTimer(0.5,Delegate.create(this,this.doExpression));
      }
   }
   function doExpression()
   {
      if(this.startedMove == true)
      {
         if(this.express == "ooh")
         {
            super.timer.setTimer(2,Delegate.create(this,this.walkToBear));
            this._kirk2.clip.avatar.head.mouth.gotoAndPlay(this.express);
         }
         else if(this.express == "distressedMom")
         {
            super.timer.setTimer(2,Delegate.create(this,this.walkToCloset));
            this._kirk2.clip.avatar.head.mouth.gotoAndStop(this.express);
         }
      }
   }
   function walkToBear()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.item.active_obj.gotoAndStop(1);
         this._kirk2.moveToPoint(new flash.geom.Point(1215,1180));
         super.timer.setTimer(0.25,Delegate.create(this,this.doEyes));
      }
   }
   function lightOnBear()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.gotoAndPlay("pointLight");
         this.express = "distressedMom";
         super.timer.setTimer(0.5,Delegate.create(this,this.doExpression));
      }
   }
   function walkToCloset()
   {
      if(this.startedMove == true)
      {
         super.sceneContainer.door_mc.gotoAndPlay(2);
         this._kirk2.clip.avatar.item.active_obj.gotoAndStop(1);
         this._kirk2.moveToPoint(new flash.geom.Point(775,1180));
         super.timer.setTimer(0.25,Delegate.create(this,this.doEyes));
      }
   }
   function checkHit()
   {
      if(this.startedMove == true)
      {
         if(this._cat.clip._x >= this._kirk2.clip._x)
         {
            delete super.sceneContainer.door_mc.onEnterFrame;
            this._kirk2.clip.avatar.gotoAndPlay("hurt");
            super.timer.setTimer(0.4,Delegate.create(this,this.runUpStairs));
         }
      }
   }
   function pointAtDoor()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.gotoAndPlay("pointLight");
         super.timer.setTimer(1.5,Delegate.create(this,this.catRunsOut));
      }
   }
   function catRunsOut()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.gotoAndPlay("tremble");
         this._kirk2.clip.avatar.item.active_obj.gotoAndStop(1);
         delete super.sceneContainer.door_mc.gotoAndPlay("dooropening");
         _root.showSound("thump",565,1065);
         super.timer.setTimer(1,Delegate.create(this,this.startledByCat));
      }
   }
   function startledByCat()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.highAccel = 1;
         this._kirk2.clip.maxVSpeed = 50;
         this._kirk2.clip.lowAccel = 0.5;
         this._kirk2.clip.lowJump = -22;
         this._kirk2.clip.highJump = -26;
         this._kirk2.clip.minJump = -12;
         this._cat.clip.canRun = true;
         this._cat.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 10;
         this._cat.clip.checkHits = true;
         this._cat.moveToPoint(new flash.geom.Point(1600,1180));
         this._kirk2.clip.avatar.head.eyes.pupils.gotoAndStop(1);
         super.sceneContainer.door_mc.onEnterFrame = Delegate.create(this,this.checkHit);
      }
   }
   function runUpStairs()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.animationFrameSuffix = "";
         this._kirk2.clip.canRun = true;
         this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 10;
         this._kirk2.clip.checkHits = true;
         this._kirk2.moveToPoint(new flash.geom.Point(750,1018));
      }
   }
   function moveStairsTop()
   {
      if(this.startedMove == true)
      {
         this._cat.clip._visible = false;
         super.eventManager.remove(this._kirk2,"npc","ReachedPoint");
         this._kirk2.moveToPoint(new flash.geom.Point(635,897));
         super.sceneContainer.window_mc.gotoAndPlay(2);
      }
   }
   function jumpToLedge()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.highAccel = 2.5;
         this._kirk2.clip.maxVSpeed = 50;
         this._kirk2.clip.lowAccel = 1.5;
         this._kirk2.clip.lowJump = -30;
         this._kirk2.clip.highJump = -35;
         this._kirk2.clip.minJump = -25;
         this._kirk2.moveToPoint(new flash.geom.Point(790,777));
         super.sceneContainer.snowholder._visible = false;
         super.sceneContainer.snowholder.attachMovie("snow_mc","snow_mc",1);
      }
   }
   function startledByWindow()
   {
      if(this.startedMove == true)
      {
         super.sceneContainer.snow_mc.createEmptyMovieClip("snow",1);
         super.sceneContainer.snow_mc.onEnterFrame = Delegate.create(this,this.spawnSnow);
         super.sceneContainer.window_mc.gotoAndPlay("opening");
         super.timer.setTimer(0.3,Delegate.create(this,this.snowBlowsIn));
      }
   }
   function snowBlowsIn()
   {
      if(this.startedMove == true)
      {
         super.sceneContainer.snowholder._visible = true;
         this._kirk2.clip.avatar.gotoAndPlay("tremble");
         super.timer.setTimer(2,Delegate.create(this,this.runToFireplace));
      }
   }
   function runToFireplace()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 10;
         this._kirk2.moveToPoint(new flash.geom.Point(1490,777));
      }
   }
   function startledByFire()
   {
      if(this.startedMove == true)
      {
         super.sceneContainer.sparks_mc.gotoAndStop(2);
         caurina.transitions.Tweener.addTween(super.sceneContainer.f0,{time:0.5,_xscale:30,_yscale:30,delay:0,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.f1,{time:0.5,_xscale:30,_yscale:30,delay:0,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.f2,{time:0.5,_xscale:30,_yscale:30,delay:0,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.f3,{time:0.5,_xscale:30,_yscale:30,delay:0,transition:"easeOutQuad"});
         this._kirk2.clip.avatar.gotoAndPlay("grief");
         super.timer.setTimer(1.4,Delegate.create(this,this.runFromFire));
      }
   }
   function runFromFire()
   {
      if(this.startedMove == true)
      {
         caurina.transitions.Tweener.addTween(super.sceneContainer.f0,{time:0.5,_xscale:14,_yscale:14,delay:1,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.f1,{time:0.5,_xscale:14,_yscale:14,delay:1,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.f2,{time:0.5,_xscale:14,_yscale:14,delay:1,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.f3,{time:0.5,_xscale:14,_yscale:14,delay:1,transition:"easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.sceneContainer.sparks_mc,{time:0.5,_alpha:0,delay:1,transition:"easeOutQuad"});
         super.timer.setTimer(0.2,Delegate.create(this,this.backToWindow));
      }
   }
   function backToWindow()
   {
      if(this.startedMove == true)
      {
         super.sceneContainer.sparks_mc.gotoAndStop(1);
         this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 10;
         super.sceneContainer.table_mc.gotoAndStop(2);
         this._kirk2.moveToPoint(new flash.geom.Point(840,777));
      }
   }
   function startledByPlates()
   {
      if(this.startedMove == true)
      {
         super.sceneContainer.plates_mc.gotoAndPlay(2);
         this._kirk2.clip.avatar.gotoAndPlay("relieved");
         super.timer.setTimer(2,Delegate.create(this,this.duckPlates));
      }
   }
   function duckPlates()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.gotoAndPlay("duck");
         super.timer.setTimer(2,Delegate.create(this,this.runDownstairs));
      }
   }
   function runDownstairs()
   {
      if(this.startedMove == true)
      {
         this._kirk2.clip.avatar.gotoAndPlay("stand");
         this._kirk2.clip.maxSpeed = this._kirk2.clip.runMaxSpeed = 10;
         this._kirk2.moveToPoint(new flash.geom.Point(740,1000));
      }
   }
   function contiueDownStairs()
   {
      if(this.startedMove == true)
      {
         this._kirk.clip.canRun = false;
         this._kirk.clip.maxSpeed = this._kirk.clip.walkMaxSpeed = 6;
         this._kirk.clip.checkHits = true;
         this._kirk.clip.animationFrameSuffix = "Ninja";
         this._kirk.moveToPoint(new flash.geom.Point(1010,1180));
      }
   }
   function startledByBear()
   {
      if(this.startedMove == true)
      {
         this._kirk.clip.animationFrameSuffix = "";
         super.sceneContainer.bear_mc.gotoAndPlay(2);
         super.timer.setTimer(0.1,Delegate.create(this,this.backUpBear));
         super.sceneContainer.chest_mc.gotoAndPlay(2);
         this._kirk.clip._xscale = 100;
         this._kirk.clip.avatar._xscale = - this.kirkScale;
      }
   }
   function backUpBear()
   {
      if(this.startedMove == true)
      {
         this._kirk.clip.animationFrameSuffix = "BackwardsCry";
         this._kirk.clip.maxSpeed = this._kirk.clip.walkMaxSpeed = 6;
         this._kirk.moveToPoint(new flash.geom.Point(700,1180));
      }
   }
   function startledByChest()
   {
      if(this.startedMove == true)
      {
         this._kirk.clip.maxSpeed = this._kirk.clip.walkMaxSpeed = 6;
         this._kirk.moveToPoint(new flash.geom.Point(800,1180));
      }
   }
   function noticeGhost()
   {
      if(this.startedMove == true)
      {
         this._kirk.clip.animationFrameSuffix = "Ninja";
         this._kirk.clip.avatar.gotoAndPlay("stand");
         super.sceneContainer.chest_mc.gotoAndPlay("popOut");
         this._kirk.clip.avatar._xscale = this.kirkScale;
         this._kirk.clip._xscale = 100;
         super.timer.setTimer(0.5,Delegate.create(this,this.jumpAtGhost));
      }
   }
   function jumpAtGhost()
   {
      if(this.startedMove == true)
      {
         this._kirk.clip.avatar.gotoAndPlay("hitReact2");
         super.timer.setTimer(0.3,Delegate.create(this,this.screamAtGhost));
      }
   }
   function screamAtGhost()
   {
      if(this.startedMove == true)
      {
         _root.manualSay(this._kirk.clip,"AAAAHH!!");
         this._kirk.clip.sayFunction = Delegate.create(this,this.runOutDoor);
         this._kirk.clip.avatar.head.mouth.gotoAndPlay("cry");
         this._kirk.clip.avatar.gotoAndPlay("trembleLoop");
      }
   }
   function runOutDoor()
   {
      if(this.startedMove == true)
      {
         delete this._kirk.clip.sayFunction;
         this._kirk.clip.animationFrameSuffix = "";
         this._kirk.clip.canRun = true;
         this._kirk.clip.maxSpeed = this._kirk.clip.runMaxSpeed = 20;
         this._kirk.moveToPoint(new flash.geom.Point(2453,1235));
      }
   }
   function finishScene()
   {
      super.avatar.completeEvent("backlot_completeSoundstage1");
      delete super.sceneContainer.camera.onRollOver;
      delete super.sceneContainer.camera.onRelease;
      delete this._kirk.clip.sayFunction;
      this.startedMove = false;
      super.timer.clearTimer();
      super.sceneContainer.hideCameraOverlay();
      super.cameraTarget = this._carson;
      this._carson.clip._xscale = -100;
      _root.manualSay(this._carson.clip,"Print it! Excellent.");
      this._carson.clip.sayFunction = Delegate.create(this,this.carsonSay4);
   }
   function loseScene()
   {
      this.startedMove = false;
      super.timer.clearTimer();
      super.sceneContainer.hideCameraOverlay();
      super.cameraTarget = this._carson;
      this._carson.clip._xscale = -100;
      _root.manualSay(this._carson.clip,"CUT!");
      this._carson.clip.sayFunction = Delegate.create(this,this.finishCutScene);
      this.onPlatform = 1;
      this._cat.cancelPath();
      this._kirk.cancelPath();
      this._kirk2.cancelPath();
      this._kirk.clip._alpha = 0;
      this._kirk2.clip._alpha = 0;
      this._cat.clip._alpha = 0;
      this._cat.clip._visible = true;
      this._kirk.clip.checkHits = true;
      this._kirk2.clip.checkHits = true;
      this._cat.clip.checkHits = true;
      this._kirk2.clip._visible = true;
      this._kirk.clip._visible = false;
      this._kirk.clip.avatar.gotoAndPlay("standStartNinja");
      this._kirk.clip.animationFrameSuffix = "Ninja";
      this._cat.moveToPoint(new flash.geom.Point(514,1180));
      this._kirk.moveToPoint(new flash.geom.Point(750,1020));
      this._kirk2.moveToPoint(new flash.geom.Point(1700,1180));
      this._cat.clip.targetX = this._cat.clip._x = 514;
      this._cat.clip.targetY = this._cat.clip._y = 1180;
      this._kirk.clip.targetX = this._kirk.clip._x = 750;
      this._kirk.clip.targetY = this._kirk.clip._y = 1020;
      this._kirk2.clip.targetX = this._kirk2.clip._x = 1700;
      this._kirk2.clip.targetY = this._kirk2.clip._y = 1180;
   }
   function finishCutScene()
   {
      delete this._carson.clip.sayFunction;
      _root.manualSay(this._carson.clip,"You need to keep Kirk in\nthe center of the frame!");
      this._carson.clip.sayFunction = Delegate.create(this,this.resetScene);
   }
   function resetScene()
   {
      delete super.sceneContainer.snow_mc.onEnterFrame;
      this.removeSnow();
      delete this._carson.clip.sayFunction;
      this._kirk2.clip.avatar.item.active_obj.gotoAndStop(1);
      this._kirk.clip.avatar.item.active_obj.gotoAndStop(1);
      super.sceneContainer.camera.gotoAndStop(1);
      caurina.transitions.Tweener.addTween(super.sceneContainer.f0,{time:0,_xscale:14,_yscale:14,delay:0});
      caurina.transitions.Tweener.addTween(super.sceneContainer.f1,{time:0,_xscale:14,_yscale:14,delay:0});
      caurina.transitions.Tweener.addTween(super.sceneContainer.f2,{time:0,_xscale:14,_yscale:14,delay:0});
      caurina.transitions.Tweener.addTween(super.sceneContainer.f3,{time:0,_xscale:14,_yscale:14,delay:0});
      caurina.transitions.Tweener.addTween(super.sceneContainer.sparks_mc,{time:0,_alpha:100,delay:1});
      super.sceneContainer.sparks_mc.gotoAndStop(1);
      super.sceneContainer.table_mc.gotoAndStop(1);
      super.sceneContainer.plates_mc.gotoAndStop(1);
      super.sceneContainer.door_mc.gotoAndStop(1);
      super.sceneContainer.chest_mc.gotoAndStop(1);
      super.sceneContainer.bear_mc.gotoAndStop(1);
      super.sceneContainer.window_mc.gotoAndStop(1);
      this._kirk2.clip.avatar.head.mouth.gotoAndStop(131);
      this._kirk.clip.animationFrameSuffix = "";
      this._kirk.clip.avatar._xscale = this.kirkScale;
      this._kirk.clip._xscale = 100;
      this.outTime = 0;
      super.cameraTarget = this._player;
      this.finishResetScene();
   }
   function finishResetScene()
   {
      delete this._player.clip.sayFunction;
      _root.takeClick._visible = false;
      this._kirk2.clip._visible = true;
      this._cat.clip.targetX = this._kirk.clip._x = 514;
      this._cat.clip.targetY = this._kirk.clip._y = 1180;
      this._kirk.clip.targetX = this._kirk.clip._x = 750;
      this._kirk.clip.targetY = this._kirk.clip._y = 1020;
      this._kirk2.clip.targetX = this._kirk2.clip._x = 1700;
      this._kirk2.clip.targetY = this._kirk2.clip._y = 1180;
      this._kirk2.clip._xscale = 100;
      this._kirk2.clip.avatar.gotoAndPlay("impatient");
      this._kirk.clip._alpha = 100;
      this._kirk2.clip._alpha = 100;
      this._cat.clip._alpha = 100;
      this.curChar = this._kirk2;
   }
   function carsonSay4()
   {
      delete this._carson.clip.sayFunction;
      _root.manualSay(this._carson.clip,"Listen, we\'re on a tight schedule\nhere and there\'s still a lot\nto get done. Could you take a\nspin around the lot and see\nwhat else you can help with?");
      this._carson.clip.sayFunction = Delegate.create(this,this.carsonSay5);
   }
   function carsonSay5()
   {
      delete this._carson.clip.sayFunction;
      _root.takeClick._visible = false;
      super.cameraTarget = this._player;
      this._carson.clip.interaction = "phrase";
      this._carson.clip.talkyText = "Take a spin around the lot and\nsee what else you can help with.";
      this._kirk2.clip._visible = false;
      this._kirk.clip._visible = false;
   }
   function update()
   {
      if(this._player.clip._x < 1430)
      {
         delete super.sceneContainer.onEnterFrame;
         this._player.clip.mouseFollow = false;
         this._player.clip.airControl = false;
         _root.takeClick._visible = true;
         super.cameraTarget = this._kirk;
         this._kirk.clip.canRun = false;
         this._kirk.clip.maxSpeed = this._kirk.clip.walkMaxSpeed = 3;
         this._kirk.clip.checkHits = true;
         this._kirk.clip.animationFrameSuffix = "Ninja";
         this._kirk.moveToPoint(new flash.geom.Point(1225,1180));
         _root.takeClick._visible = true;
         if(this._player.clip._xscale < 0)
         {
            this._player.clip._xscale = - this._player.clip._xscale;
         }
         super.timer.setTimer(4,Delegate.create(this,this.startSay));
      }
   }
   function startSay()
   {
      this._kirk.clip.avatar.gotoAndStop("stand");
      this._kirk.clip.animationFrameSuffix = "";
      _root.manualSay(this._kirk.clip,"Hey! Watch the light! Why\nare you trashing my scene?");
      this._kirk.clip.sayFunction = Delegate.create(this,this.kirkSay2);
      this._kirk.moveToPoint(new flash.geom.Point(this._kirk.clip._x + 20,this._kirk.clip._y));
   }
   function kirkSay2()
   {
      delete this._kirk.clip.sayFunction;
      _root.manualSay(this._player.clip,"Say what?");
      this._player.clip.sayFunction = Delegate.create(this,this.kirkSay5);
      super.cameraTarget = this._player;
   }
   function kirkSay5()
   {
      delete this._player.clip.sayFunction;
      _root.manualSay(this._kirk.clip,"I can\'t work like this! ");
      this._kirk.clip.sayFunction = Delegate.create(this,this.kirkStomp);
      super.cameraTarget = this._kirk;
   }
   function kirkStomp()
   {
      delete this._kirk.clip.sayFunction;
      this._kirk.clip.avatar.head.eyes.gotoAndStop("angry");
      this._kirk.clip.avatar.head.mouth.gotoAndStop("angry");
      this._kirk.clip.avatar.gotoAndPlay("stomp");
      super.timer.setTimer(1.1,Delegate.create(this,this.kirkStormOff));
   }
   function kirkStormOff()
   {
      super.sceneContainer.fg.swapDepths(100);
      this._carson.clip.swapDepths(99);
      this._player.clip.swapDepths(98);
      this._kirk.clip.maxSpeed = this._kirk.clip.walkMaxSpeed = 6;
      this._kirk.moveToPoint(new flash.geom.Point(2450,1235));
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.checkKirkStorm);
   }
   function checkKirkStorm()
   {
      if(this._kirk.clip._x > 1400)
      {
         delete super.sceneContainer.onEnterFrame;
         super.cameraTarget = this._carson;
         _root.manualSay(this._carson.clip,"Kirk, please! We need you!");
         this._carson.clip.sayFunction = Delegate.create(this,this.followKirk);
      }
   }
   function followKirk()
   {
      this._carson.moveToPoint(new flash.geom.Point(2450,1235));
      super.cameraTarget = this._carson;
      super.timer.setTimer(1,Delegate.create(this,this.kirkLeft));
   }
   function kirkLeft()
   {
      super.cameraTarget = this._player;
      _root.takeClick._visible = false;
      this._carson.clip._visible = false;
      this._kirk.clip._visible = false;
      this._conrad.clip.interaction = "phrase";
      this._conrad.clip.talkyText = "Kirk Strayer is a jerk, all\nright, but the camera loves him!";
      super.avatar.completeEvent("backlot_disruptedKirk");
   }
}
