class SunriseStreet extends BacklotScene
{
   var _carson;
   var _cashier;
   var _critic1;
   var _critic2;
   var _critic3;
   var _harvey;
   var _player;
   var _sofia;
   var _tourist1;
   var _tourist2;
   var cameraControl;
   var cameraOverlay;
   var cameraRightEdge;
   var char;
   var darkFade;
   var i;
   var ledge;
   var ledgePlatform;
   var savedPanMax;
   var scene;
   var rightEdge = 4476;
   var cameraLeftEdge = 4700;
   var startingSawMovie = false;
   var commentedOnSidewalk = false;
   function SunriseStreet(container, base)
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
      _loc3_._visible = false;
      super.baseGround = 1112;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Sunrise Street";
      super.roomNo = 788;
      this.cameraRightEdge = super.rightLimit;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit,false,16777215,0.87);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._tourist1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,14658386,5987163,1,421,"bl_tourist02","bl_tourist02",0,1,"mttwain",1,0,"bl_tourist01","bl_tourist01"),[50,50,0,0]);
      this._tourist2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(0,14658386,5987163,1,18,"bl_tourist01","bl_tourist01","bl_tourist01","bl_tourist01","girlskirt3",1,"bl_tourist01",1,1),[50,50,0,0]);
      this._cashier = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(0,16703704,15764268,"squint",69,"freckles",1,"bl_cashier","bl_cashier","bl_cashier",1,1,1,1),[0,0,0,0]);
      this._harvey = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,16639926,16362008,"open",95,"hercules","psingerguy3","steamzach2","tt_boy","patron1",1,1,1,1),[0,0,0,0]);
      this._carson = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16441545,6710886,"squint",69,"bl_carson",1,"bl_carson","bl_carson","bl_carson",1,1,1,1),[0,0,0,0]);
      this._sofia = super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(0,13806194,4536617,1,272,"astroprincess","bl_sofia","sears1","bl_sofia","bl_sofia",1,1,1,1),[0,0,0,0]);
      this._critic1 = super.characterManager.addNpc(super.sceneContainer.char7,new entity.character.NpcLook(1,16631717,4273188,1,356,1,1,"bl_critic01","bl_critic01","farmerboy",1,1,1,1),[0,0,0,0]);
      this._critic2 = super.characterManager.addNpc(super.sceneContainer.char8,new entity.character.NpcLook(1,16700837,657930,1,337,"bl_critic02","bl_critic02","bl_critic02","bl_critic02","sponsorcwmb1",1,1,1,1),[0,0,0,0]);
      this._critic3 = super.characterManager.addNpc(super.sceneContainer.char9,new entity.character.NpcLook(1,16693157,15327966,1,78,"freckles","lawyer","bl_critic03","bl_critic03","sponsorfizzy",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._cashier.clip.isMasked = true;
      this._sofia.clip._xscale = -100;
      this._critic1.clip._xscale = -100;
      super.base.nextFrame();
   }
   function init()
   {
      this.scene = super.sceneContainer;
      this.ledge = super.sceneContainer.ledge;
      this.ledgePlatform = super.sceneContainer.ledgePlatform;
      super.rightLimit = this.rightEdge;
      if(_root.camera._x < - (super.rightLimit - 640))
      {
         _root.camera._x = - (super.rightLimit - 640);
      }
      this.setCashier();
      this.setSpringPlatform(this.scene.springPlatform1);
      this.setSpringPlatform(this.scene.springPlatform2);
      if(super.avatar.checkEvent("backlot_talkToHarvey"))
      {
         this.setHarvey();
      }
      else
      {
         this._harvey.destroy();
      }
      if(super.avatar.checkEvent("backlot_enteredBacklot"))
      {
         this.openGate();
         this._carson.destroy();
         this._harvey.destroy();
         this.ledge._visible = false;
         this.ledgePlatform.id = null;
      }
      else
      {
         this.setGate();
         this.scene.onEnterFrame = Delegate.create(this,this.update);
         this.scene.trespassTarget.targetFunction = Delegate.create(this,this.commentOnTrespass);
      }
      if(super.avatar.checkEvent("backlot_pagesBlewAway"))
      {
         this.setPages();
      }
      else
      {
         this.scene.page1._visible = this.scene.page2._visible = false;
      }
      if(super.avatar.checkItem(this.medallionNum))
      {
         this.setLights();
         this.setHaveMedallion();
         this.setCashierDialogue3();
         this._tourist1.destroy();
         this._tourist2.destroy();
         this._critic1.destroy();
         this._critic2.destroy();
         this._critic3.destroy();
      }
      else if(super.avatar.checkEvent("backlot_sawMovie"))
      {
         this.setSawMovie();
         this.setCashierDialogue3();
         this._tourist1.destroy();
         this._tourist2.destroy();
      }
      else if(super.avatar.checkEvent("backlot_completedEditing") && super.avatar.checkEvent("backlot_completedFoley"))
      {
         this.setSeeMovie();
         this.setCashierDialogue2();
         this.setTouristsDialogue2();
         this._critic1.destroy();
         this._critic2.destroy();
         this._critic3.destroy();
      }
      else
      {
         this.blockTheaterExit();
         this.setCashierDialogue1();
         this.setTouristsDialogue1();
         this._critic1.destroy();
         this._critic2.destroy();
         this._critic3.destroy();
         this._sofia.destroy();
      }
      if(super.avatar.checkItem(this.movieCameraNum))
      {
         this._sofia.destroy();
      }
      if(!super.avatar.checkEvent("backlot_sawSidewalk"))
      {
         this.setForceSidewalk();
      }
      utils.ImageUtils.convertToBitmap(this.scene.movieTitle,false);
   }
   function init2()
   {
      if(this.startingSawMovie)
      {
         this.startSawMovie();
      }
   }
   function update()
   {
      this.i = 1;
      var _loc3_;
      while(this.i <= 4)
      {
         _loc3_ = this.scene["trespassPlatform" + this.i];
         if(this._player.clip.currentHit == _loc3_)
         {
            super.blockInput = true;
            this._player.clip.clickClipTarget(this.scene.trespassTarget);
         }
         this.i++;
      }
   }
   function commentOnTrespass()
   {
      _root.manualSay(this._player.clip,"The sign says, \'\'no trespassing.\'\'");
      super.blockInput = false;
   }
   function setCashier()
   {
      delete this._cashier.clip.onEnterFrame;
      this._cashier.clip.setMask(this.scene.cashierMask);
      this._cashier.clip.avatar._y += -50;
      this._cashier.clip.talkHeight = 150;
   }
   function setCashierDialogue1()
   {
      this._cashier.clip.interaction = "chat";
      this._cashier.clip.q1 = "How much for a ticket?";
      this._cashier.clip.a1 = "Only $50 for the matinee.";
      this._cashier.clip.q2 = "Wow, pricey. Why so much?";
      this._cashier.clip.a2 = "3D projection, smell-o-vision,\nextra-wide memory foam seats. That\nstuff doesn\'t come cheap, you know!";
      this._cashier.clip.q3 = "Is there anything\nworth seeing?";
      this._cashier.clip.a3 = "Oh, goodness no.";
   }
   function setCashierDialogue2()
   {
      this._cashier.clip.interaction = "phrase";
      this._cashier.clip.talkyText = "Everyone is excited to see the\nnew film by Carson Willis!";
   }
   function setCashierDialogue3()
   {
      this._cashier.clip.interaction = "phrase";
      this._cashier.clip.talkyText = "Ticket sales are\nhigher than ever!";
   }
   function setTouristsDialogue1()
   {
      this._tourist1.clip.interaction = "phrase";
      this._tourist1.clip.talkyText = "To be honest, I expected a little\nmore tinseltown glamor. But this\nWalk of Fame is pretty neat.";
      this._tourist2.clip.interaction = "phrase";
      this._tourist2.clip.talkyText = "We\'re huge movie buffs,\nso we\'ve been saving for years\nto take a trip out here.";
      this.scene.sidewalk.onRollOver = _root.useArrow;
      this.scene.sidewalk.onRelease = Delegate.create(this,this.clickSidewalk);
      this.scene.sidewalk.targetFunction = Delegate.create(this,this.reachSidewalk);
   }
   function setTouristsDialogue2()
   {
      this._tourist1.clip.interaction = "phrase";
      this._tourist1.clip.talkyText = "Can it be? The first Carson\nWillis movie in decades?";
      this._tourist2.clip.interaction = "phrase";
      this._tourist2.clip.talkyText = "I knew there was still some\nold-time magic around here!";
   }
   function clickSidewalk()
   {
      this._player.clip.clickClipTarget(this.scene.sidewalk);
   }
   function reachSidewalk()
   {
      super.avatar.completeEvent("backlot_sawSidewalk");
      super.popup("Backlot/walkOfFame.swf",true,true);
      _root.closePopupFunction = Delegate.create(this,this.commentOnSidewalk);
   }
   function commentOnSidewalk()
   {
      if(this.commentedOnSidewalk)
      {
         return undefined;
      }
      this.commentedOnSidewalk = true;
      super.blockInput = true;
      this._tourist1.clip._xscale = 100;
      this._tourist2.clip._xscale = -100;
      _root.manualSay(this._tourist1.clip,"Those are Carson Willis\'s prints!\nHe\'s one of the greatest filmmakers\nof all time. A real visionary.");
      this._tourist1.clip.sayFunction = Delegate.create(this,this.commentOnSidewalk2);
   }
   function commentOnSidewalk2()
   {
      this._tourist2.clip._xscale = -100;
      _root.manualSay(this._tourist2.clip,"Well, he was, until his\ncareer went off the rails.\nI wonder where he is now?");
      delete this._tourist1.clip.sayFunction;
      super.blockInput = false;
   }
   function setHarvey()
   {
      this._harvey.clip.interaction = "chat";
      this._harvey.clip.q1 = "Who are you?";
      this._harvey.clip.a1 = "Harvey Scoops, Hollywood muckraker!\nI\'m investigating unusual activity at\nthe old Grand Majestic Studios.";
      this._harvey.clip.q2 = "It doesn\'t look like\nanything is happening.";
      this._harvey.clip.a2 = "That\'s just it! It\'s been closed for\nyears. But the rumors are swirling that\nsomeone\'s been busy in there.";
      this._harvey.clip.q3 = "Can I help?";
      this._harvey.clip.a3 = "Say... why don\'t you climb this greenish-blue\nbuilding and try to get a picture? If you\nsee anything, I\'ll post it on my blog!";
      if(!super.avatar.checkItem(this.cameraNum))
      {
         this._harvey.clip.askFunction3 = Delegate.create(this,this.getCamera1);
         this._harvey.clip.chatFunction3 = Delegate.create(this,this.getCamera2);
      }
   }
   function openGate()
   {
      this.scene.gate.nextFrame();
      utils.ImageUtils.convertToBitmap(this.scene.gate,false);
   }
   function setGate()
   {
      this.scene.gateExit.onRollOver = _root.useArrow;
      this.scene.gateExit.onRelease = Delegate.create(this,this.commentOnGate);
      utils.ImageUtils.convertToBitmap(this.scene.gate,false);
   }
   function commentOnGate()
   {
      _root.manualSay(this._player.clip,"Looks like the place\nis closed down.");
   }
   function getCamera1()
   {
      super.blockInput = true;
   }
   function getCamera2()
   {
      super.avatar.getItem(this.cameraNum);
      _root.pickedItem = this.cameraNum;
      super.popup("getcard.swf");
      super.blockInput = false;
      delete this._harvey.clip.askFunction3;
      delete this._harvey.clip.chatFunction3;
   }
   function useCamera()
   {
      if(super.avatar.checkEvent("backlot_enteredBacklot"))
      {
         _root.manualSay(this._player.clip,"There\'s no reason to use\nthe camera here again.");
      }
      else if(Math.abs(this._player.clip._x - this.ledgePlatform._x) < 300 && Math.abs(this._player.clip._y - this.ledgePlatform._y) < 300)
      {
         this._player.clip.clickClipTarget(this.ledgePlatform);
         this.ledgePlatform.targetFunction = Delegate.create(this,this.loadCamera);
      }
      else
      {
         _root.manualSay(this._player.clip,"I need to get to a\nbetter vantage point.");
      }
   }
   function loadCamera()
   {
      super.blockInput = true;
      var _loc5_ = new MovieClipLoader();
      var _loc4_ = new Object();
      _loc4_.onLoadInit = Delegate.create(this,this.startCamera);
      _loc5_.addListener(_loc4_);
      this.cameraOverlay = _root.createEmptyMovieClip("backlotCameraOverlay",_root.getNextHighestDepth());
      this.cameraOverlay._visible = false;
      _loc5_.loadClip("scenes/islandBacklot/assets/telephotoOverlay.swf",this.cameraOverlay);
   }
   function startCamera()
   {
      _root.navBar._visible = false;
      this.cameraOverlay.onRollOver = Delegate.create(this,this.useTargetCursor);
      this.cameraOverlay.onPress = Delegate.create(this,this.showPhotoFlash);
      this.cameraControl = this.scene.createEmptyMovieClip("cameraControl",this.scene.getNextHighestDepth());
      this.scene.panChar = this.cameraControl;
      super.blockInput = false;
      this.cameraControl.onEnterFrame = Delegate.create(this,this.moveCameraControl);
      this.cameraOverlay._visible = true;
      super.rightLimit = this.cameraRightEdge;
      super.leftLimit = - this.cameraLeftEdge;
      _root.camera._x = - (this.cameraRightEdge - 640);
      this._player.clip._x = this.ledgePlatform._x;
      this.savedPanMax = _root.panMax;
      _root.panMax = 10;
   }
   function useTargetCursor()
   {
      super.pointer.gotoAndStop("target");
   }
   function showPhotoFlash()
   {
      this.cameraOverlay.whiteFlash.gotoAndPlay(1);
   }
   function moveCameraControl()
   {
      this.cameraControl._x = this.scene._xmouse;
      this.cameraControl._y = this.scene._ymouse;
      this._player.clip._x = this.ledgePlatform._x;
      this._player.clip._y = this.ledgePlatform._y;
      if(this.scene._xmouse < this.cameraLeftEdge + 400 && this.scene._ymouse > super.downLimit - 300)
      {
         delete this.cameraControl.onEnterFrame;
         this.scene.panChar = this._carson.clip;
         this._carson.moveToPoint(new flash.geom.Point(this._carson.clip._x + 400,this._carson.clip._y));
         super.eventManager.add(this._carson,"npc","ReachedPoint",Delegate.create(this,this.carsonLooksAtCamera));
      }
   }
   function carsonLooksAtCamera()
   {
      this._carson.clip.avatar.head.eyes.pupils.gotoAndStop("front");
      this._carson.clip.avatar.eyesFrame = "open";
      this._carson.clip.avatar.head.eyes.gotoAndStop("open");
      this._carson.clip.avatar.head.eyes.eyelids._visible = false;
      super.timer.setTimer(1,Delegate.create(this,this.startEarthquake));
   }
   function startEarthquake()
   {
      this.scene.shakeTime = 0;
      this.scene.onEnterFrame = Delegate.create(this,this.shakeScene);
      super.timer.setTimer(2,Delegate.create(this,this.endCamera));
   }
   function shakeScene()
   {
      this.scene.shakeTime += 0.7853981633974483;
      this.scene._x = 2 * Math.sin(this.scene.shakeTime);
      this.scene._y = 4 * Math.sin(this.scene.shakeTime / 8) * Math.sin(this.scene.shakeTime);
      if(this._player.clip._y > 975 && this._player.clip._visible)
      {
         delete this._player.clip.onEnterFrame;
         this._player.clip._visible = false;
         _root.showSound("boom",this._player.clip._x,this._player.clip._y,3);
         this.startDarkFade();
      }
   }
   function endCamera()
   {
      _root.navBar._visible = true;
      super.blockInput = true;
      this.cameraOverlay._visible = false;
      this.scene.panChar = this._player.clip;
      super.rightLimit = this.rightEdge;
      super.leftLimit = 0;
      _root.camera._x = - (this._player.clip._x - 320);
      _root.camera._y = - (this._player.clip._y - 100);
      _root.panMax = this.savedPanMax;
      this._player.clip.avatar.gotoAndPlay("standNinja");
      _root.manualSay(this._player.clip,"It\'s an earthquake!");
      super.timer.setTimer(3,Delegate.create(this,this.fallFromLedge));
      this._harvey.clip._visible = false;
   }
   function fallFromLedge()
   {
      this.ledgePlatform.id = null;
      this._player.clip.platformOff();
      super.gravity = 0.5;
      this._player.clip.hitChar(-4,-2,5);
      this._player.clip.swapDepths(this.scene.bg.getDepth() - 1);
      this.scene.trespassPlatform3.id = null;
      this.scene.trespassPlatform4.id = null;
      this.ledge.vy = 0;
      this.ledge.onEnterFrame = Delegate.create(this,this.moveLedge);
   }
   function moveLedge()
   {
      this.ledge.vy += super.gravity;
      this.ledge._y += this.ledge.vy;
      this.ledge._rotation += 1;
   }
   function startDarkFade()
   {
      this.darkFade = _root.createEmptyMovieClip("backlotDarkFade",_root.getNextHighestDepth());
      this.darkFade.beginFill(0);
      this.darkFade.moveTo(-100,-100);
      this.darkFade.lineTo(740,-100);
      this.darkFade.lineTo(740,580);
      this.darkFade.lineTo(-100,580);
      this.darkFade.endFill();
      this.darkFade._alpha = 0;
      this.darkFade.onEnterFrame = Delegate.create(this,this.doDarkFade);
   }
   function doDarkFade()
   {
      this.darkFade._alpha += 1;
      if(this.darkFade._alpha > 130)
      {
         delete this.darkFade.onEnterFrame;
         this._player.clip.loadScene("ExternalSoundstage1",1843,1148,_root.island);
      }
   }
   function setPages()
   {
      this.i = 1;
      var _loc4_;
      while(this.i <= 2)
      {
         _loc4_ = this.scene["page" + this.i];
         _loc4_.eventName = "backlot_gotPage" + this.i;
         if(super.avatar.checkEvent(_loc4_.eventName))
         {
            _loc4_._visible = false;
         }
         else
         {
            _loc4_.onRollOver = _root.useArrow;
            _loc4_.onPress = Delegate.create(this,this.clickPage,_loc4_);
            _loc4_.onEnterFrame = Delegate.create(this,this.pageHitCheck,_loc4_);
         }
         this.i++;
      }
   }
   function clickPage(curPage)
   {
      this._player.clip.clickClipTarget(curPage);
   }
   function pageHitCheck(curPage)
   {
      if(this._player.clip.avatar.hit.hitTest(curPage))
      {
         delete curPage.onEnterFrame;
         curPage._visible = false;
         super.avatar.completeEvent(curPage.eventName);
         if(!super.avatar.checkItem(this.screenplayNum))
         {
            super.avatar.getItem(this.screenplayNum);
         }
         _root.pickedItem = this.screenplayNum;
         super.popup("getcard.swf");
      }
   }
   function setSpringPlatform(plat)
   {
      plat.startRotation = plat._rotation;
      plat.vr = 0;
      plat.ar = 0;
      plat.dir = 1;
      plat.art = this.scene[plat._name + "Art"];
      if(plat._rotation < 0)
      {
         plat.dir = -1;
      }
      plat.reboundSpeed = 0;
      plat.onEnterFrame = Delegate.create(this,this.moveSpringPlatform,plat);
   }
   function moveSpringPlatform(plat)
   {
      plat.ar = (plat.startRotation - plat._rotation) / 10;
      plat.vr += plat.ar;
      plat.vr *= 0.8;
      plat._rotation += plat.vr;
      if(this._player.clip.currentHit == plat)
      {
         plat._rotation += (this._player.clip._x - plat._x) / 20;
         if(this._player.clip.vSpeed > 0)
         {
            plat.reboundSpeed = - this._player.clip.vSpeed;
         }
         if(plat.dir == 1 && plat.vr > 2 || plat.dir == -1 && plat.vr < -2)
         {
            this._player.clip.vSpeed = (- plat.dir) * plat.vr * 2 + plat.reboundSpeed;
            this._player.clip.platformOff();
         }
      }
      plat.art._rotation = plat._rotation;
   }
   function blockTheaterExit()
   {
      this.scene.theaterExit.onRelease = Delegate.create(this,this.commentOnTheaterExit);
      this.scene.lightBulbs._visible = false;
      this.scene.searchLight1._visible = this.scene.searchLight2._visible = false;
   }
   function commentOnTheaterExit()
   {
      _root.manualSay(this.char,"There\'s nothing worth seeing.");
   }
   function setSeeMovie()
   {
      this.setLights();
      this.scene.theaterExit._visible = false;
      this._sofia.clip.interaction = "chat";
      this._sofia.clip.q1 = "I brought the film.";
      this._sofia.clip.a1 = "Thanks. It\'s a big night.\nCarson\'s comeback!";
      this._sofia.clip.q2 = "Say, where is Carson?";
      this._sofia.clip.a2 = "He can never watch his own\nmovies. Makes him nervous.";
      this._sofia.clip.q3 = "He\'s a strange guy.\nWhat\'s his deal?";
      this._sofia.clip.a3 = "Watch the movie and\nyou may understand.";
      this._sofia.clip.askFunction3 = Delegate.create(this,this.seeMovie1);
      this._sofia.clip.chatFunction3 = Delegate.create(this,this.seeMovie2);
   }
   function seeMovie1()
   {
      super.blockInput = true;
   }
   function seeMovie2()
   {
      this.scene.theaterExit._visible = true;
      super.blockInput = false;
      delete this._sofia.clip.onRollOver;
      delete this._sofia.clip.onPress;
      delete this._tourist1.clip.onRollOver;
      delete this._tourist1.clip.onPress;
      delete this._tourist2.clip.onRollOver;
      delete this._tourist2.clip.onPress;
      this._sofia.clip.clickClipTarget(this.scene.theaterExit);
      this._tourist1.clip.clickClipTarget(this.scene.theaterExit);
      this._tourist2.clip.clickClipTarget(this.scene.theaterExit);
      this._sofia.clip.reachedTargetFunction = Delegate.create(this,this.hideNPC,this._sofia.clip);
      this._tourist1.clip.reachedTargetFunction = Delegate.create(this,this.hideNPC,this._tourist1.clip);
      this._tourist2.clip.reachedTargetFunction = Delegate.create(this,this.hideNPC,this._tourist2.clip);
   }
   function hideNPC(clip)
   {
      clip._visible = false;
   }
   function setSawMovie()
   {
      this.setLights();
      this.startingSawMovie = true;
      this._sofia.clip._visible = false;
   }
   function startSawMovie()
   {
      super.blockInput = true;
      _root.manualSay(this._player.clip,"That didn\'t make\na lick of sense.");
      this._player.clip.sayFunction = Delegate.create(this,this.sawMovie1);
   }
   function sawMovie1()
   {
      this._player.moveToPoint(new flash.geom.Point(this.scene.theaterExit._x + 200,super.baseGround));
      this.scene.panChar = this._critic2.clip;
      _root.manualSay(this._critic1.clip,"Genius. Absolutely genius!");
      this._critic1.clip.sayFunction = Delegate.create(this,this.sawMovie2);
   }
   function sawMovie2()
   {
      _root.manualSay(this._critic2.clip,"Carson Willis is back!");
      this._critic2.clip.sayFunction = Delegate.create(this,this.sawMovie3);
   }
   function sawMovie3()
   {
      _root.manualSay(this._critic3.clip,"If only I had thumbs to\ngive to this movie!");
      this._critic3.clip.sayFunction = Delegate.create(this,this.sawMovie4);
   }
   function sawMovie4()
   {
      this._critic1.moveToPoint(new flash.geom.Point(super.rightLimit + 200,super.baseGround));
      this._critic2.moveToPoint(new flash.geom.Point(super.rightLimit + 200,super.baseGround));
      this._critic3.moveToPoint(new flash.geom.Point(super.rightLimit + 200,super.baseGround));
      this.scene.panChar = this._player.clip;
      this._sofia.clip._visible = true;
      this._sofia.clip._x = this._sofia.clip.targetX = this.scene.theaterExit._x;
      super.timer.setTimer(1,Delegate.create(this,this.sawMovie5));
   }
   function sawMovie5()
   {
      this._sofia.clip.interaction = "phrase";
      this._sofia.clip.talkyText = "You see? It was him. He had so\nmuch early success, but he lost his\nimagination and went after the money.\nAnd it turned him into a monster.";
      this._sofia.clip.onPress();
      this._sofia.clip.sayFunction = Delegate.create(this,this.sawMovie6);
   }
   function sawMovie6()
   {
      _root.manualSay(this._player.clip,"So this movie was his\nway back home, huh?");
      this._player.clip.sayFunction = Delegate.create(this,this.sawMovie7);
   }
   function sawMovie7()
   {
      _root.manualSay(this._sofia.clip,"Yes. And I think it may have been\nhis swan song. He left for Cannes\njust before this screening. But\nhe told me to give you this.");
      this._sofia.clip.sayFunction = Delegate.create(this,this.getMedallion);
   }
   function getMedallion()
   {
      _root.pickedItem = super.medallionNum;
      super.avatar.getItem(super.medallionNum);
      super.popup("congratsBonus.swf",true);
      delete this._sofia.clip.sayFunction;
      super.blockInput = false;
      this.setHaveMedallion();
      this._sofia.clip.onPress();
   }
   function setHaveMedallion()
   {
      this._sofia.clip.interaction = "phrase";
      this._sofia.clip.talkyText = "Shoot! I think we left the\ncamera running on soundstage 1.\nWould you go shut it off?";
      this._sofia.clip.sayFunction = Delegate.create(this,this.startBonusQuest);
   }
   function startBonusQuest()
   {
      super.popup("Backlot/bonusQuest.swf",true);
   }
   function continueBonusQuest()
   {
      super.avatar.completeEvent("backlot_day2Started");
      delete this._sofia.clip.sayFunction;
      _root.manualSay(this._sofia.clip,"Thanks. Just head over\nto soundstage 1 and\nshut the camera off.");
   }
   function setLights()
   {
      this.scene.movieTitle.nextFrame();
      this.i = 1;
      var _loc2_;
      while(this.i <= 24)
      {
         utils.ImageUtils.convertToBitmap(this.scene.lightBulbs["lighted_bulb" + this.i],false);
         _loc2_ = this.scene.lightBulbs["lighted_bulb" + this.i];
         _loc2_.num = this.i % 3;
         _loc2_._visible = _loc2_.num == 0;
         this.i++;
      }
      this.scene.lightBulbs.wait = 0;
      this.scene.lightBulbs.onEnterFrame = Delegate.create(this,this.updateLights,this.scene.lightBulbs);
      utils.ImageUtils.convertToBitmap(this.scene.searchLight1.vectorArt,true);
      utils.ImageUtils.convertToBitmap(this.scene.searchLight2.vectorArt,true);
      this.scene.searchLight1.angleT = 0;
      this.scene.searchLight2.angleT = 3.141592653589793;
      this.scene.searchLight1.onEnterFrame = Delegate.create(this,this.updateSearchLight,this.scene.searchLight1);
      this.scene.searchLight2.onEnterFrame = Delegate.create(this,this.updateSearchLight,this.scene.searchLight2);
   }
   function updateLights(clip)
   {
      clip.wait++;
      var _loc2_;
      if(clip.wait > 3)
      {
         clip.wait = 0;
         this.i = 1;
         while(this.i <= 24)
         {
            _loc2_ = this.scene.lightBulbs["lighted_bulb" + this.i];
            _loc2_.num++;
            if(_loc2_.num > 2)
            {
               _loc2_.num = 0;
            }
            _loc2_._visible = _loc2_.num == 0;
            this.i++;
         }
      }
   }
   function updateSearchLight(clip)
   {
      clip.angleT += 0.05;
      clip._rotation = -90 + 45 * Math.sin(clip.angleT);
   }
   function setForceSidewalk()
   {
      this.scene.sidewalk.onEnterFrame = Delegate.create(this,this.checkSidewalk);
   }
   function checkSidewalk()
   {
      if(this._player.clip._x > this.scene.sidewalk._x + 50 && this._player.clip._x < this.scene.sidewalk._x + 200 && this._player.clip._y > this.scene.sidewalk._y - 100)
      {
         delete this.scene.sidewalk.onEnterFrame;
         this._player.clip.mouseFollow = false;
         this._player.clip.tracking = false;
         this.scene.useTargetControl = false;
         this._player.clip.speed = 0;
         this._player.clip._xscale = this._player.clip.charScale;
         _root.manualSay(this._player.clip,"There\'s something written\non the sidewalk here.");
      }
   }
}
