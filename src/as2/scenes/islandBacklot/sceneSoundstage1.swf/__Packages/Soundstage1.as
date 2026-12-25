class Soundstage1 extends BacklotScene
{
   var onPlatform = 0;
   var cnt = 0;
   var outTime = 0;
   var startedMove = false;
   var windXSpeed = -15;
   var windYSpeed = 6;
   var depth = 1;
   function Soundstage1(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(1235);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Soundstage 1");
      super.__set__roomNo(790);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToBitmap(super.__get__sceneContainer().top_mc, false);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._carson = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16441545, 6710886, "squint", 69, "bl_carson", 1, "bl_carson", "bl_carson", "bl_carson", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._conrad = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 13806194, 4536617, "casual", 66, "goat6", 1, "bartenderpub", "wlgoon", "huntergiveup", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._kirk = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(1, 16441545, 0, "casual", 131, "sideburns2", 1, "wwpospector", "nim2", "nim2", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._kirk2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(1, 16441545, 0, "casual", 131, "sideburns2", 1, "wwpospector", "nim2", "nim2", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._cat = super.__get__characterManager().addNpc(super.__get__sceneContainer().char6, new entity.character.NpcLook(1, 16750899, 16750899, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1), [0, 0, 0, 0]);
      this._lauren = super.__get__characterManager().addNpc(super.__get__sceneContainer().char7, new entity.character.NpcLook(1, 16376778, 10066329, "1", 353, "bl_lauren", "bl_lauren", "bl_lauren", "bl_lauren", "bl_lauren", 1, 1, "bl_lauren", 1), [0, 0, 0, 0]);
      this._erin = super.__get__characterManager().addNpc(super.__get__sceneContainer().char8, new entity.character.NpcLook(1, 16376778, 10066329, 1, 353, "bl_erin", "grandma", "bl_erin", "bl_erin", "girlskirt3", 1, 1, "bl_erin", 1), [0, 0, 0, 0]);
      this._cat.__get__clip().isCreature = true;
      this._cat.__get__clip().isMasked = true;
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._cat.__get__clip().setMask(super.__get__sceneContainer().catmask);
      super.__get__sceneContainer().snow_mc.setMask(super.__get__sceneContainer().snowmask);
      this._cat.__get__clip()._xscale = this._cat.__get__clip()._yscale = this._cat.__get__clip().charScale = 70;
      delete this._cat.__get__clip().onRollOver;
      delete this._cat.__get__clip().onPress;
      this._kirk2.__get__clip()._visible = false;
      this.kirkScale = this._kirk2.__get__clip().avatar._xscale;
      super.__get__sceneContainer().speech_mc._xscale = super.__get__sceneContainer().speech_mc._yscale = 0;
      this._erin.__get__clip()._visible = false;
      this._lauren.__get__clip()._visible = false;
      if(super.__get__avatar().checkEvent("backlot_gaveKirkCoffee"))
      {
         if(!super.__get__avatar().checkEvent("backlot_completeSoundstage1"))
         {
            if(super.__get__avatar().checkEvent("backlot_cameraChat"))
            {
               this._conrad.__get__clip()._visible = false;
               this.playerToCamera();
            }
            else if(super.__get__avatar().checkEvent("backlot_conradLeft"))
            {
               this._conrad.__get__clip()._visible = false;
               _root.takeClick._visible = true;
               super.__get__timer().setTimer(0.5, Delegate.create(this, this.carsonSay2));
            }
            else
            {
               _root.takeClick._visible = true;
               super.__get__timer().setTimer(0.5, Delegate.create(this, this.carsonSay));
            }
            this._carson.__get__clip()._xscale = -100;
            this._kirk.__get__clip()._visible = false;
            this._kirk2.__get__clip()._visible = true;
            this._kirk.__get__clip().avatar.itemFrame = "flashlight";
            this._kirk.__get__clip().avatar.loadPart("item", this._kirk.__get__clip().avatar.itemFrame);
            this._kirk2.__get__clip().avatar.itemFrame = "flashlight";
            this._kirk2.__get__clip().avatar.loadPart("item", this._kirk2.__get__clip().avatar.itemFrame);
            this._kirk2.__get__clip().avatar.gotoAndPlay("impatient");
            super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.shootUpdate);
         }
         else
         {
            this._conrad.__get__clip()._visible = false;
            this._carson.__get__clip()._visible = false;
            this._kirk.__get__clip()._visible = false;
         }
      }
      else if(!super.__get__avatar().checkEvent("backlot_disruptedKirk"))
      {
         super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
         this._conrad.__get__clip().checkHits = true;
         this._conrad.__get__clip().targetY = this._conrad.__get__clip()._y = 1019;
         this._conrad.__get__clip().interaction = "phrase";
         this._conrad.__get__clip().talkyText = "Shhh!";
         this._carson.__get__clip().interaction = "phrase";
         this._carson.__get__clip().talkyText = "We are filming!";
      }
      else
      {
         this._carson.__get__clip()._visible = false;
         this._kirk.__get__clip()._visible = false;
         this._conrad.__get__clip().checkHits = true;
         this._conrad.__get__clip().targetY = this._conrad.__get__clip()._y = 1019;
         this._conrad.__get__clip().interaction = "phrase";
         this._conrad.__get__clip().talkyText = "Kirk Strayer is a jerk, all\nright, but the camera loves him!";
      }
      if(super.__get__avatar().checkEvent("backlot_day2Started"))
      {
         if(!super.__get__avatar().checkEvent("backlot_sawSisters"))
         {
            super.__get__sceneContainer().camera.getItemFunction = Delegate.create(this, this.tookCamera);
            super.__get__sceneContainer().camera.id = "hit";
            super.__get__sceneContainer().camera.item = this.movieCameraNum;
            super.__get__sceneContainer().camera.funcName = "itemHit";
            super.__get__sceneContainer().camera.onRollOver = _root.useArrow;
            super.__get__sceneContainer().camera.onRelease = Delegate.create(this, this.getCameraOnRelease);
         }
         else
         {
            super.__get__sceneContainer().camera._visible = false;
         }
      }
   }
   function getCameraOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().camera._x, super.__get__sceneContainer().camera._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.cameraPosition));
   }
   function cameraPosition()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
   }
   function tookCamera() /*: 8 */
   {
      _root.takeClick._visible = true;
      super.__get__sceneContainer().speech_mc._x = this._player.__get__clip()._x - 323;
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().speech_mc, {time: 1, _xscale: 100, _yscale: 100, delay: 0});
      super.__get__timer().setTimer(6, Delegate.create(this, this.enterSisters));
   }
   function enterSisters() /*: 7 */
   {
      if(this._player.__get__clip()._xscale < 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().speech_mc, {time: 0.5, _xscale: 0, _yscale: 0, delay: 0});
      this._erin.__get__clip()._visible = true;
      this._lauren.__get__clip()._visible = true;
      super.__set__cameraTarget(this._erin);
      this._erin.moveToPoint(new flash.geom.Point(1835, 1235));
      this._lauren.moveToPoint(new flash.geom.Point(1735, 1235));
      super.__get__eventManager().add(this._lauren, "npc", "ReachedPoint", Delegate.create(this, this.startSisterChat));
   }
   function startSisterChat()
   {
      super.__get__eventManager().remove(this._lauren, "npc", "ReachedPoint");
      super.__set__cameraTarget(this._player);
      _root.manualSay(this._player.__get__clip(), "Who are you?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.sisterChat1);
   }
   function sisterChat1()
   {
      delete this._player.__get__clip().sayFunction;
      super.__set__cameraTarget(this._lauren);
      _root.manualSay(this._lauren.__get__clip(), "We're the Warren Sisters,\nthe owners of Grand Majestic\nStudios! And you're\ntrespassing on our property.");
      this._lauren.__get__clip().sayFunction = Delegate.create(this, this.sisterChat2);
   }
   function sisterChat2()
   {
      delete this._lauren.__get__clip().sayFunction;
      super.__set__cameraTarget(this._erin);
      _root.manualSay(this._erin.__get__clip(), "Stealing from us!");
      this._erin.__get__clip().sayFunction = Delegate.create(this, this.sisterChat3);
   }
   function sisterChat3()
   {
      delete this._erin.__get__clip().sayFunction;
      super.__set__cameraTarget(this._player);
      _root.manualSay(this._player.__get__clip(), "I wasn't --");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.sisterChat4);
   }
   function sisterChat4()
   {
      delete this._player.__get__clip().sayFunction;
      super.__set__cameraTarget(this._lauren);
      _root.manualSay(this._lauren.__get__clip(), "We've caught you red-handed.");
      this._lauren.__get__clip().sayFunction = Delegate.create(this, this.sisterChat5);
   }
   function sisterChat5()
   {
      delete this._lauren.__get__clip().sayFunction;
      super.__set__cameraTarget(this._erin);
      _root.manualSay(this._erin.__get__clip(), "You just stay right where you\nare. Security will be here\nin a moment to arrest you.");
      this._erin.__get__clip().sayFunction = Delegate.create(this, this.sisterChat6);
   }
   function sisterChat6()
   {
      delete this._erin.__get__clip().sayFunction;
      super.__set__cameraTarget(this._player);
      _root.manualSay(this._player.__get__clip(), "You have to catch me first!");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.sisterChat7);
   }
   function sisterChat7()
   {
      delete this._player.__get__clip().sayFunction;
      super.__get__avatar().completeEvent("backlot_sawSisters");
      this._player.moveToPoint(new flash.geom.Point(2453, 1235));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.sisterChat8));
   }
   function sisterChat8()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      super.__get__char().loadScene("BacklotTopdown", 185, 200);
   }
   function removeSnow()
   {
      super.__get__sceneContainer().snow_mc.snow.removeMovieClip();
   }
   function spawnSnow()
   {
      for(var _loc3_ = 0; _loc3_ <= 3; _loc3_++)
      {
         this.s = super.__get__sceneContainer().snow_mc.attachMovie("Snow", "s" + this.depth, this.depth++);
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
      }
   }
   function carsonSay()
   {
      super.__set__cameraTarget(this._carson);
      _root.manualSay(this._carson.__get__clip(), "Unbelievable! We have\nto get this shot!");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.carsonSay1);
   }
   function carsonSay1()
   {
      delete this._carson.__get__clip().sayFunction;
      super.__set__cameraTarget(this._conrad);
      _root.manualSay(this._conrad.__get__clip(), "Sorry, union rules. I can't\nwork another minute today.");
      this._conrad.__get__clip().sayFunction = Delegate.create(this, this.conradLeave);
   }
   function conradLeave()
   {
      delete this._conrad.__get__clip().sayFunction;
      this._conrad.__get__clip().canRun = false;
      this._conrad.__get__clip().checkHits = true;
      this._conrad.moveToPoint(new flash.geom.Point(2453, 1235));
      super.__get__eventManager().add(this._conrad, "npc", "ReachedPoint", Delegate.create(this, this.conradLeft));
   }
   function conradLeft()
   {
      super.__get__eventManager().remove(this._conrad, "npc", "ReachedPoint");
      super.__get__avatar().completeEvent("backlot_conradLeft");
      this.carsonSay2();
   }
   function carsonSay2()
   {
      super.__set__cameraTarget(this._carson);
      this._conrad.__get__clip()._visible = false;
      _root.manualSay(this._carson.__get__clip(), "You there! Think you\ncan handle a camera?");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.carsonSay3);
   }
   function carsonSay3()
   {
      delete this._carson.__get__clip().sayFunction;
      super.__set__cameraTarget(this._player);
      _root.manualSay(this._player.__get__clip(), "I can try...");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.carsonSay6);
   }
   function carsonSay6()
   {
      delete this._player.__get__clip().sayFunction;
      super.__set__cameraTarget(this._carson);
      _root.manualSay(this._carson.__get__clip(), "Keep Kirk in the center of the\nscreen. That's all you need to do.");
      super.__get__avatar().completeEvent("backlot_cameraChat");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.playerToCamera);
   }
   function playerToCamera()
   {
      delete this._carson.__get__clip().sayFunction;
      super.__set__cameraTarget(this._player);
      _root.takeClick._visible = false;
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = "Go on then, get filming.";
      this._kirk2.__get__clip().interaction = "phrase";
      this._kirk2.__get__clip().talkyText = "I am waiting on you!";
      super.__get__sceneContainer().camera.onRollOver = _root.useArrow;
      super.__get__sceneContainer().camera.onRelease = Delegate.create(this, this.cameraOnRelease);
      this.curChar = this._kirk2;
   }
   function cameraOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(1985, 1019));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.startShootScene));
   }
   function startShootScene()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      if(this._player.__get__clip()._xscale < 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      _root.takeClick._visible = true;
      this._player.__get__clip().avatar.gotoAndPlay("salute");
      super.__get__sceneContainer().camera.gotoAndPlay(2);
      super.__get__timer().setTimer(0.5, Delegate.create(this, this.shootTheScene));
      this.onPlatform = 1;
   }
   function shootTheScene()
   {
      this.clapboard = super.__get__sceneContainer().attachMovie("Clapboard", "clapboard", super.__get__sceneContainer().getNextHighestDepth());
      this.clapboard._x = this._player.__get__clip()._x;
      this.clapboard._y = this._player.__get__clip()._y - 100;
      this.clapboard.init(1, Delegate.create(this, this.showTheCamera));
      this.clapboard.animateIn();
   }
   function showTheCamera()
   {
      this._carson.__get__clip()._xscale = 100;
      super.__get__sceneContainer().showCameraOverlay();
      super.__get__timer().setTimer(3, Delegate.create(this, this.carsonSayAct));
      super.__get__sceneContainer().clapboard.removeMovieClip();
   }
   function carsonSayAct()
   {
      _root.manualSay(this._carson.__get__clip(), "Action!");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.startKirkMove);
   }
   function startKirkMove()
   {
      delete this._carson.__get__clip().sayFunction;
      this.startedMove = true;
      this._kirk2.__get__clip().canRun = false;
      this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().walkMaxSpeed = 3;
      this._kirk2.__get__clip().animationFrameSuffix = "Ninja";
      this._kirk2.moveToPoint(new flash.geom.Point(1450, 1180));
      super.__get__timer().setTimer(0.25, Delegate.create(this, this.doEyes));
   }
   function doEyes()
   {
      this._kirk2.__get__clip().avatar.head.eyes.gotoAndStop("open");
      this._kirk2.__get__clip().avatar.head.eyes.pupils.gotoAndStop("roll");
   }
   function shootUpdate()
   {
      if(this.startedMove == true)
      {
         if(!this.curChar.__get__clip().hit.hitTest(_root.cameraOverlayMC.hit))
         {
            this.outTime++;
            if(this.outTime > 30)
            {
               super.__get__timer().setTimer(0.1, Delegate.create(this, this.resetTheTimer));
               this.loseScene();
            }
         }
         else
         {
            this.outTime = 0;
         }
         if(this._kirk2.__get__clip().vSpeed != 0 || this._kirk2.__get__clip().avatar.head.mouth._currentframe >= 20 && this._kirk2.__get__clip().avatar.head.mouth._currentframe <= 26)
         {
            this._kirk2.__get__clip().avatar.head.mouth.gotoAndStop("angry");
         }
         if(this.onPlatform == 1)
         {
            if(this._kirk2.__get__clip()._x < 1460)
            {
               this.onPlatform = 2;
               this.lightOnSled();
            }
         }
         else if(this.onPlatform == 2)
         {
            if(this._kirk2.__get__clip()._x < 1225)
            {
               this.onPlatform = 3;
               this.lightOnBear();
            }
         }
         else if(this.onPlatform == 3)
         {
            if(this._kirk2.__get__clip()._x < 785)
            {
               this.onPlatform = 4;
               this.pointAtDoor();
            }
         }
         else if(this.onPlatform == 4)
         {
            if(this._kirk2.__get__clip()._x < 780 && this._kirk2.__get__clip()._y < 1453)
            {
               this.onPlatform = 5;
               super.__get__timer().setTimer(1, Delegate.create(this, this.moveStairsTop));
            }
         }
         else if(this.onPlatform == 5)
         {
            if(this._kirk2.__get__clip()._x < 655 && this._kirk2.__get__clip()._y < 920)
            {
               this.onPlatform = 6;
               super.__get__timer().setTimer(0.2, Delegate.create(this, this.jumpToLedge));
            }
         }
         else if(this.onPlatform == 6)
         {
            if(this._kirk2.__get__clip()._x > 780)
            {
               this._kirk2.moveToPoint(new flash.geom.Point(930, 777));
            }
            if(this._kirk2.__get__clip()._x > 910)
            {
               this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 3;
               this.onPlatform = 7;
               this.startledByWindow();
            }
         }
         else if(this.onPlatform == 7)
         {
            if(this._kirk2.__get__clip()._x > 1480)
            {
               this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 3;
               this.onPlatform = 8;
               this.startledByFire();
            }
         }
         else if(this.onPlatform == 8)
         {
            if(this._kirk2.__get__clip()._x < 850)
            {
               this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 3;
               this.onPlatform = 9;
               this.startledByPlates();
            }
         }
         else if(this.onPlatform == 9)
         {
            if(this._kirk2.__get__clip()._x < 755 && this._kirk2.__get__clip()._y > 1015)
            {
               this.onPlatform = 10;
               this._kirk2.__get__clip()._visible = false;
               this._kirk.__get__clip()._xscale = -100;
               this._kirk.__get__clip()._visible = true;
               this.curChar = this._kirk;
               this.contiueDownStairs();
            }
         }
         else if(this.onPlatform == 10)
         {
            if(this._kirk.__get__clip()._x > 1000)
            {
               this.onPlatform = 11;
               this.startledByBear();
            }
         }
         else if(this.onPlatform == 11)
         {
            if(this._kirk.__get__clip()._x < 710)
            {
               this.onPlatform = 12;
               this.startledByChest();
            }
         }
         else if(this.onPlatform == 12)
         {
            if(this._kirk.__get__clip()._x > 790)
            {
               this.onPlatform = 13;
               this.noticeGhost();
            }
         }
         else if(this.onPlatform == 13)
         {
            if(this._kirk.__get__clip()._x > 1740)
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
         this._kirk2.__get__clip().avatar.gotoAndPlay("pointLight");
         this.express = "ooh";
         super.__get__timer().setTimer(0.5, Delegate.create(this, this.doExpression));
      }
   }
   function doExpression()
   {
      if(this.startedMove == true)
      {
         if(this.express == "ooh")
         {
            super.__get__timer().setTimer(2, Delegate.create(this, this.walkToBear));
            this._kirk2.__get__clip().avatar.head.mouth.gotoAndPlay(this.express);
         }
         else if(this.express == "distressedMom")
         {
            super.__get__timer().setTimer(2, Delegate.create(this, this.walkToCloset));
            this._kirk2.__get__clip().avatar.head.mouth.gotoAndStop(this.express);
         }
      }
   }
   function walkToBear()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().avatar.item.active_obj.gotoAndStop(1);
         this._kirk2.moveToPoint(new flash.geom.Point(1215, 1180));
         super.__get__timer().setTimer(0.25, Delegate.create(this, this.doEyes));
      }
   }
   function lightOnBear()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().avatar.gotoAndPlay("pointLight");
         this.express = "distressedMom";
         super.__get__timer().setTimer(0.5, Delegate.create(this, this.doExpression));
      }
   }
   function walkToCloset()
   {
      if(this.startedMove == true)
      {
         super.__get__sceneContainer().door_mc.gotoAndPlay(2);
         this._kirk2.__get__clip().avatar.item.active_obj.gotoAndStop(1);
         this._kirk2.moveToPoint(new flash.geom.Point(775, 1180));
         super.__get__timer().setTimer(0.25, Delegate.create(this, this.doEyes));
      }
   }
   function checkHit()
   {
      if(this.startedMove == true)
      {
         if(this._cat.__get__clip()._x >= this._kirk2.__get__clip()._x)
         {
            delete super.__get__sceneContainer().door_mc.onEnterFrame;
            this._kirk2.__get__clip().avatar.gotoAndPlay("hurt");
            super.__get__timer().setTimer(0.4, Delegate.create(this, this.runUpStairs));
         }
      }
   }
   function pointAtDoor()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().avatar.gotoAndPlay("pointLight");
         super.__get__timer().setTimer(1.5, Delegate.create(this, this.catRunsOut));
      }
   }
   function catRunsOut()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().avatar.gotoAndPlay("tremble");
         this._kirk2.__get__clip().avatar.item.active_obj.gotoAndStop(1);
         delete super.__get__sceneContainer().door_mc.gotoAndPlay("dooropening");
         _root.showSound("thump", 565, 1065);
         super.__get__timer().setTimer(1, Delegate.create(this, this.startledByCat));
      }
   }
   function startledByCat()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().highAccel = 1;
         this._kirk2.__get__clip().maxVSpeed = 50;
         this._kirk2.__get__clip().lowAccel = 0.5;
         this._kirk2.__get__clip().lowJump = -22;
         this._kirk2.__get__clip().highJump = -26;
         this._kirk2.__get__clip().minJump = -12;
         this._cat.__get__clip().canRun = true;
         this._cat.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 10;
         this._cat.__get__clip().checkHits = true;
         this._cat.moveToPoint(new flash.geom.Point(1600, 1180));
         this._kirk2.__get__clip().avatar.head.eyes.pupils.gotoAndStop(1);
         super.__get__sceneContainer().door_mc.onEnterFrame = Delegate.create(this, this.checkHit);
      }
   }
   function runUpStairs()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().animationFrameSuffix = "";
         this._kirk2.__get__clip().canRun = true;
         this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 10;
         this._kirk2.__get__clip().checkHits = true;
         this._kirk2.moveToPoint(new flash.geom.Point(750, 1018));
      }
   }
   function moveStairsTop()
   {
      if(this.startedMove == true)
      {
         this._cat.__get__clip()._visible = false;
         super.__get__eventManager().remove(this._kirk2, "npc", "ReachedPoint");
         this._kirk2.moveToPoint(new flash.geom.Point(635, 897));
         super.__get__sceneContainer().window_mc.gotoAndPlay(2);
      }
   }
   function jumpToLedge()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().highAccel = 2.5;
         this._kirk2.__get__clip().maxVSpeed = 50;
         this._kirk2.__get__clip().lowAccel = 1.5;
         this._kirk2.__get__clip().lowJump = -30;
         this._kirk2.__get__clip().highJump = -35;
         this._kirk2.__get__clip().minJump = -25;
         this._kirk2.moveToPoint(new flash.geom.Point(790, 777));
         super.__get__sceneContainer().snowholder._visible = false;
         super.__get__sceneContainer().snowholder.attachMovie("snow_mc", "snow_mc", 1);
      }
   }
   function startledByWindow()
   {
      if(this.startedMove == true)
      {
         super.__get__sceneContainer().snow_mc.createEmptyMovieClip("snow", 1);
         super.__get__sceneContainer().snow_mc.onEnterFrame = Delegate.create(this, this.spawnSnow);
         super.__get__sceneContainer().window_mc.gotoAndPlay("opening");
         super.__get__timer().setTimer(0.3, Delegate.create(this, this.snowBlowsIn));
      }
   }
   function snowBlowsIn()
   {
      if(this.startedMove == true)
      {
         super.__get__sceneContainer().snowholder._visible = true;
         this._kirk2.__get__clip().avatar.gotoAndPlay("tremble");
         super.__get__timer().setTimer(2, Delegate.create(this, this.runToFireplace));
      }
   }
   function runToFireplace()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 10;
         this._kirk2.moveToPoint(new flash.geom.Point(1490, 777));
      }
   }
   function startledByFire() /*: 8 */
   {
      if(this.startedMove == true)
      {
         super.__get__sceneContainer().sparks_mc.gotoAndStop(2);
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f0, {time: 0.5, _xscale: 30, _yscale: 30, delay: 0, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f1, {time: 0.5, _xscale: 30, _yscale: 30, delay: 0, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f2, {time: 0.5, _xscale: 30, _yscale: 30, delay: 0, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f3, {time: 0.5, _xscale: 30, _yscale: 30, delay: 0, transition: "easeOutQuad"});
         this._kirk2.__get__clip().avatar.gotoAndPlay("grief");
         super.__get__timer().setTimer(1.4, Delegate.create(this, this.runFromFire));
      }
   }
   function runFromFire() /*: 9 */
   {
      if(this.startedMove == true)
      {
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f0, {time: 0.5, _xscale: 14, _yscale: 14, delay: 1, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f1, {time: 0.5, _xscale: 14, _yscale: 14, delay: 1, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f2, {time: 0.5, _xscale: 14, _yscale: 14, delay: 1, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f3, {time: 0.5, _xscale: 14, _yscale: 14, delay: 1, transition: "easeOutQuad"});
         caurina.transitions.Tweener.addTween(super.__get__sceneContainer().sparks_mc, {time: 0.5, _alpha: 0, delay: 1, transition: "easeOutQuad"});
         super.__get__timer().setTimer(0.2, Delegate.create(this, this.backToWindow));
      }
   }
   function backToWindow()
   {
      if(this.startedMove == true)
      {
         super.__get__sceneContainer().sparks_mc.gotoAndStop(1);
         this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 10;
         super.__get__sceneContainer().table_mc.gotoAndStop(2);
         this._kirk2.moveToPoint(new flash.geom.Point(840, 777));
      }
   }
   function startledByPlates()
   {
      if(this.startedMove == true)
      {
         super.__get__sceneContainer().plates_mc.gotoAndPlay(2);
         this._kirk2.__get__clip().avatar.gotoAndPlay("relieved");
         super.__get__timer().setTimer(2, Delegate.create(this, this.duckPlates));
      }
   }
   function duckPlates()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().avatar.gotoAndPlay("duck");
         super.__get__timer().setTimer(2, Delegate.create(this, this.runDownstairs));
      }
   }
   function runDownstairs()
   {
      if(this.startedMove == true)
      {
         this._kirk2.__get__clip().avatar.gotoAndPlay("stand");
         this._kirk2.__get__clip().maxSpeed = this._kirk2.__get__clip().runMaxSpeed = 10;
         this._kirk2.moveToPoint(new flash.geom.Point(740, 1000));
      }
   }
   function contiueDownStairs()
   {
      if(this.startedMove == true)
      {
         this._kirk.__get__clip().canRun = false;
         this._kirk.__get__clip().maxSpeed = this._kirk.__get__clip().walkMaxSpeed = 6;
         this._kirk.__get__clip().checkHits = true;
         this._kirk.__get__clip().animationFrameSuffix = "Ninja";
         this._kirk.moveToPoint(new flash.geom.Point(1010, 1180));
      }
   }
   function startledByBear()
   {
      if(this.startedMove == true)
      {
         this._kirk.__get__clip().animationFrameSuffix = "";
         super.__get__sceneContainer().bear_mc.gotoAndPlay(2);
         super.__get__timer().setTimer(0.1, Delegate.create(this, this.backUpBear));
         super.__get__sceneContainer().chest_mc.gotoAndPlay(2);
         this._kirk.__get__clip()._xscale = 100;
         this._kirk.__get__clip().avatar._xscale = -this.kirkScale;
      }
   }
   function backUpBear()
   {
      if(this.startedMove == true)
      {
         this._kirk.__get__clip().animationFrameSuffix = "BackwardsCry";
         this._kirk.__get__clip().maxSpeed = this._kirk.__get__clip().walkMaxSpeed = 6;
         this._kirk.moveToPoint(new flash.geom.Point(700, 1180));
      }
   }
   function startledByChest()
   {
      if(this.startedMove == true)
      {
         this._kirk.__get__clip().maxSpeed = this._kirk.__get__clip().walkMaxSpeed = 6;
         this._kirk.moveToPoint(new flash.geom.Point(800, 1180));
      }
   }
   function noticeGhost()
   {
      if(this.startedMove == true)
      {
         this._kirk.__get__clip().animationFrameSuffix = "Ninja";
         this._kirk.__get__clip().avatar.gotoAndPlay("stand");
         super.__get__sceneContainer().chest_mc.gotoAndPlay("popOut");
         this._kirk.__get__clip().avatar._xscale = this.kirkScale;
         this._kirk.__get__clip()._xscale = 100;
         super.__get__timer().setTimer(0.5, Delegate.create(this, this.jumpAtGhost));
      }
   }
   function jumpAtGhost()
   {
      if(this.startedMove == true)
      {
         this._kirk.__get__clip().avatar.gotoAndPlay("hitReact2");
         super.__get__timer().setTimer(0.3, Delegate.create(this, this.screamAtGhost));
      }
   }
   function screamAtGhost()
   {
      if(this.startedMove == true)
      {
         _root.manualSay(this._kirk.__get__clip(), "AAAAHH!!");
         this._kirk.__get__clip().sayFunction = Delegate.create(this, this.runOutDoor);
         this._kirk.__get__clip().avatar.head.mouth.gotoAndPlay("cry");
         this._kirk.__get__clip().avatar.gotoAndPlay("trembleLoop");
      }
   }
   function runOutDoor()
   {
      if(this.startedMove == true)
      {
         delete this._kirk.__get__clip().sayFunction;
         this._kirk.__get__clip().animationFrameSuffix = "";
         this._kirk.__get__clip().canRun = true;
         this._kirk.__get__clip().maxSpeed = this._kirk.__get__clip().runMaxSpeed = 20;
         this._kirk.moveToPoint(new flash.geom.Point(2453, 1235));
      }
   }
   function finishScene()
   {
      super.__get__avatar().completeEvent("backlot_completeSoundstage1");
      delete super.__get__sceneContainer().camera.onRollOver;
      delete super.__get__sceneContainer().camera.onRelease;
      delete this._kirk.__get__clip().sayFunction;
      this.startedMove = false;
      super.__get__timer().clearTimer();
      super.__get__sceneContainer().hideCameraOverlay();
      super.__set__cameraTarget(this._carson);
      this._carson.__get__clip()._xscale = -100;
      _root.manualSay(this._carson.__get__clip(), "Print it! Excellent.");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.carsonSay4);
   }
   function loseScene()
   {
      this.startedMove = false;
      super.__get__timer().clearTimer();
      super.__get__sceneContainer().hideCameraOverlay();
      super.__set__cameraTarget(this._carson);
      this._carson.__get__clip()._xscale = -100;
      _root.manualSay(this._carson.__get__clip(), "CUT!");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.finishCutScene);
      this.onPlatform = 1;
      this._cat.cancelPath();
      this._kirk.cancelPath();
      this._kirk2.cancelPath();
      this._kirk.__get__clip()._alpha = 0;
      this._kirk2.__get__clip()._alpha = 0;
      this._cat.__get__clip()._alpha = 0;
      this._cat.__get__clip()._visible = true;
      this._kirk.__get__clip().checkHits = true;
      this._kirk2.__get__clip().checkHits = true;
      this._cat.__get__clip().checkHits = true;
      this._kirk2.__get__clip()._visible = true;
      this._kirk.__get__clip()._visible = false;
      this._kirk.__get__clip().avatar.gotoAndPlay("standStartNinja");
      this._kirk.__get__clip().animationFrameSuffix = "Ninja";
      this._cat.moveToPoint(new flash.geom.Point(514, 1180));
      this._kirk.moveToPoint(new flash.geom.Point(750, 1020));
      this._kirk2.moveToPoint(new flash.geom.Point(1700, 1180));
      this._cat.__get__clip().targetX = this._cat.__get__clip()._x = 514;
      this._cat.__get__clip().targetY = this._cat.__get__clip()._y = 1180;
      this._kirk.__get__clip().targetX = this._kirk.__get__clip()._x = 750;
      this._kirk.__get__clip().targetY = this._kirk.__get__clip()._y = 1020;
      this._kirk2.__get__clip().targetX = this._kirk2.__get__clip()._x = 1700;
      this._kirk2.__get__clip().targetY = this._kirk2.__get__clip()._y = 1180;
   }
   function finishCutScene()
   {
      delete this._carson.__get__clip().sayFunction;
      _root.manualSay(this._carson.__get__clip(), "You need to keep Kirk in\nthe center of the frame!");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.resetScene);
   }
   function resetScene() /*: 8 */
   {
      delete super.__get__sceneContainer().snow_mc.onEnterFrame;
      this.removeSnow();
      delete this._carson.__get__clip().sayFunction;
      this._kirk2.__get__clip().avatar.item.active_obj.gotoAndStop(1);
      this._kirk.__get__clip().avatar.item.active_obj.gotoAndStop(1);
      super.__get__sceneContainer().camera.gotoAndStop(1);
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f0, {time: 0, _xscale: 14, _yscale: 14, delay: 0});
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f1, {time: 0, _xscale: 14, _yscale: 14, delay: 0});
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f2, {time: 0, _xscale: 14, _yscale: 14, delay: 0});
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().f3, {time: 0, _xscale: 14, _yscale: 14, delay: 0});
      caurina.transitions.Tweener.addTween(super.__get__sceneContainer().sparks_mc, {time: 0, _alpha: 100, delay: 1});
      super.__get__sceneContainer().sparks_mc.gotoAndStop(1);
      super.__get__sceneContainer().table_mc.gotoAndStop(1);
      super.__get__sceneContainer().plates_mc.gotoAndStop(1);
      super.__get__sceneContainer().door_mc.gotoAndStop(1);
      super.__get__sceneContainer().chest_mc.gotoAndStop(1);
      super.__get__sceneContainer().bear_mc.gotoAndStop(1);
      super.__get__sceneContainer().window_mc.gotoAndStop(1);
      this._kirk2.__get__clip().avatar.head.mouth.gotoAndStop(131);
      this._kirk.__get__clip().animationFrameSuffix = "";
      this._kirk.__get__clip().avatar._xscale = this.kirkScale;
      this._kirk.__get__clip()._xscale = 100;
      this.outTime = 0;
      super.__set__cameraTarget(this._player);
      this.finishResetScene();
   }
   function finishResetScene()
   {
      delete this._player.__get__clip().sayFunction;
      _root.takeClick._visible = false;
      this._kirk2.__get__clip()._visible = true;
      this._cat.__get__clip().targetX = this._kirk.__get__clip()._x = 514;
      this._cat.__get__clip().targetY = this._kirk.__get__clip()._y = 1180;
      this._kirk.__get__clip().targetX = this._kirk.__get__clip()._x = 750;
      this._kirk.__get__clip().targetY = this._kirk.__get__clip()._y = 1020;
      this._kirk2.__get__clip().targetX = this._kirk2.__get__clip()._x = 1700;
      this._kirk2.__get__clip().targetY = this._kirk2.__get__clip()._y = 1180;
      this._kirk2.__get__clip()._xscale = 100;
      this._kirk2.__get__clip().avatar.gotoAndPlay("impatient");
      this._kirk.__get__clip()._alpha = 100;
      this._kirk2.__get__clip()._alpha = 100;
      this._cat.__get__clip()._alpha = 100;
      this.curChar = this._kirk2;
   }
   function carsonSay4()
   {
      delete this._carson.__get__clip().sayFunction;
      _root.manualSay(this._carson.__get__clip(), "Listen, we're on a tight schedule\nhere and there's still a lot\nto get done. Could you take a\nspin around the lot and see\nwhat else you can help with?");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.carsonSay5);
   }
   function carsonSay5()
   {
      delete this._carson.__get__clip().sayFunction;
      _root.takeClick._visible = false;
      super.__set__cameraTarget(this._player);
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = "Take a spin around the lot and\nsee what else you can help with.";
      this._kirk2.__get__clip()._visible = false;
      this._kirk.__get__clip()._visible = false;
   }
   function update()
   {
      if(this._player.__get__clip()._x < 1430)
      {
         delete super.__get__sceneContainer().onEnterFrame;
         this._player.__get__clip().mouseFollow = false;
         this._player.__get__clip().airControl = false;
         _root.takeClick._visible = true;
         super.__set__cameraTarget(this._kirk);
         this._kirk.__get__clip().canRun = false;
         this._kirk.__get__clip().maxSpeed = this._kirk.__get__clip().walkMaxSpeed = 3;
         this._kirk.__get__clip().checkHits = true;
         this._kirk.__get__clip().animationFrameSuffix = "Ninja";
         this._kirk.moveToPoint(new flash.geom.Point(1225, 1180));
         _root.takeClick._visible = true;
         if(this._player.__get__clip()._xscale < 0)
         {
            this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
         }
         super.__get__timer().setTimer(4, Delegate.create(this, this.startSay));
      }
   }
   function startSay()
   {
      this._kirk.__get__clip().avatar.gotoAndStop("stand");
      this._kirk.__get__clip().animationFrameSuffix = "";
      _root.manualSay(this._kirk.__get__clip(), "Hey! Watch the light! Why\nare you trashing my scene?");
      this._kirk.__get__clip().sayFunction = Delegate.create(this, this.kirkSay2);
      this._kirk.moveToPoint(new flash.geom.Point(this._kirk.__get__clip()._x + 20, this._kirk.__get__clip()._y));
   }
   function kirkSay2()
   {
      delete this._kirk.__get__clip().sayFunction;
      _root.manualSay(this._player.__get__clip(), "Say what?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.kirkSay5);
      super.__set__cameraTarget(this._player);
   }
   function kirkSay5()
   {
      delete this._player.__get__clip().sayFunction;
      _root.manualSay(this._kirk.__get__clip(), "I can't work like this! ");
      this._kirk.__get__clip().sayFunction = Delegate.create(this, this.kirkStomp);
      super.__set__cameraTarget(this._kirk);
   }
   function kirkStomp()
   {
      delete this._kirk.__get__clip().sayFunction;
      this._kirk.__get__clip().avatar.head.eyes.gotoAndStop("angry");
      this._kirk.__get__clip().avatar.head.mouth.gotoAndStop("angry");
      this._kirk.__get__clip().avatar.gotoAndPlay("stomp");
      super.__get__timer().setTimer(1.1, Delegate.create(this, this.kirkStormOff));
   }
   function kirkStormOff()
   {
      super.__get__sceneContainer().fg.swapDepths(100);
      this._carson.__get__clip().swapDepths(99);
      this._player.__get__clip().swapDepths(98);
      this._kirk.__get__clip().maxSpeed = this._kirk.__get__clip().walkMaxSpeed = 6;
      this._kirk.moveToPoint(new flash.geom.Point(2450, 1235));
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.checkKirkStorm);
   }
   function checkKirkStorm()
   {
      if(this._kirk.__get__clip()._x > 1400)
      {
         delete super.__get__sceneContainer().onEnterFrame;
         super.__set__cameraTarget(this._carson);
         _root.manualSay(this._carson.__get__clip(), "Kirk, please! We need you!");
         this._carson.__get__clip().sayFunction = Delegate.create(this, this.followKirk);
      }
   }
   function followKirk()
   {
      this._carson.moveToPoint(new flash.geom.Point(2450, 1235));
      super.__set__cameraTarget(this._carson);
      super.__get__timer().setTimer(1, Delegate.create(this, this.kirkLeft));
   }
   function kirkLeft()
   {
      super.__set__cameraTarget(this._player);
      _root.takeClick._visible = false;
      this._carson.__get__clip()._visible = false;
      this._kirk.__get__clip()._visible = false;
      this._conrad.__get__clip().interaction = "phrase";
      this._conrad.__get__clip().talkyText = "Kirk Strayer is a jerk, all\nright, but the camera loves him!";
      super.__get__avatar().completeEvent("backlot_disruptedKirk");
   }
}
