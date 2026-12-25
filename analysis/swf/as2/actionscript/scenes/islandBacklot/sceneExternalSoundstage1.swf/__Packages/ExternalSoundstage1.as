class ExternalSoundstage1 extends BacklotScene
{
   var _dog;
   var _erin;
   var _goldie;
   var _lauren;
   var _player;
   var _sofia;
   var overlay;
   var scene;
   var doingIntro = false;
   var showingSisters = false;
   function ExternalSoundstage1(container, base)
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
      super.baseGround = 1148;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "External Soundstage 1";
      super.roomNo = 789;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit,false,16777215,0.87);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.sceneContainer.char1.isCreature = true;
      this._dog = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,10066329,16106580,"squint",323,"sponsorcddog","sponsorbarbieggdog1","bald","sponsorbarbieggdog4",1,"sponsorbarbleggdog3",1,1,1),[0,0,0,0]);
      this._sofia = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(0,13806194,4536617,1,272,"astroprincess","bl_sofia","sears1","bl_sofia","bl_sofia",1,"clipboard",1,1),[0,0,0,0]);
      this._goldie = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,16639926,10066329,"casual",232,"goat7","edworker4","bl_critic03","sponsorcityboy","mttesla",1,1,1,1),[0,0,0,0]);
      this._lauren = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,16376778,10066329,"1",353,"bl_lauren","bl_lauren","bl_lauren","bl_lauren","bl_lauren",1,1,"bl_lauren",1),[0,0,0,0]);
      this._erin = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16376778,10066329,1,353,"bl_erin","grandma","bl_erin","bl_erin","girlskirt3",1,1,"bl_erin",1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._dog.clip.charScale = 75;
      this._dog.clip._xscale = this._dog.clip._yscale = 75;
      this._goldie.clip.avatar.gotoAndPlay("type");
      this._lauren.clip._xscale *= -1;
      this._erin.clip._xscale *= -1;
      super.base.nextFrame();
   }
   function init()
   {
      this.scene = super.sceneContainer;
      this.overlay = this.scene.overlay;
      this._goldie.clip.avatar.resetFace();
      this.setCartPosition();
      if(super.avatar.checkEvent("backlot_enteredBacklot"))
      {
         this.overlay._visible = false;
         this._dog.destroy();
      }
      else
      {
         this.setIntro();
      }
      if(super.avatar.checkEvent("backlot_openedBacklotGate"))
      {
         this.scene.signClasp._rotation = this.scene.signPlate._rotation = 0;
         this.scene.fenceAnimation.gotoAndStop("open");
      }
      else
      {
         this.setFence();
      }
      if(super.avatar.checkEvent("backlot_completeSoundstage1"))
      {
         this._sofia.destroy();
         this.scene.flashingLight._visible = false;
      }
      else if(super.avatar.checkEvent("backlot_kirkReturnedStage1"))
      {
         this._sofia.destroy();
      }
      else if(super.avatar.checkEvent("backlot_disruptedKirk"))
      {
         this.setSofia2();
         this.scene.flashingLight._visible = false;
      }
      else
      {
         this.setSofia1();
      }
      if(super.avatar.checkEvent("backlot_day2Started") && !super.avatar.checkEvent("backlot_sawSisters"))
      {
         this.blockCart2();
      }
      else if(!super.avatar.checkEvent("backlot_canUseCart"))
      {
         this.blockCart();
      }
      if(super.avatar.checkEvent("backlot_gotPage1") && super.avatar.checkEvent("backlot_gotPage2") && super.avatar.checkEvent("backlot_gotPage3") && super.avatar.checkEvent("backlot_gotPage4"))
      {
         this.setFoundPages();
      }
      else if(super.avatar.checkEvent("backlot_pagesBlewAway"))
      {
         this.setPagesBlewAway();
      }
      else if(super.avatar.checkEvent("backlot_screenplayMissing"))
      {
         this.setScreenplayMissing();
      }
      else
      {
         this.setGoldieStart();
      }
      if(super.avatar.checkEvent("backlot_day2Completed"))
      {
         this.setSistersFinal();
      }
      else if(super.avatar.checkEvent("backlot_day2EscapedLot"))
      {
         this.setSisters();
      }
      else
      {
         this._lauren.destroy();
         this._erin.destroy();
      }
   }
   function init2()
   {
      if(this.doingIntro)
      {
         super.timer.setTimer(2,Delegate.create(this,this.intro1));
      }
      if(this.showingSisters)
      {
         super.blockInput = true;
         this._lauren.clip.action("angry");
         this._erin.clip.action("stomp");
         super.timer.setTimer(2,Delegate.create(this,this.startSisters));
      }
   }
   function setIntro()
   {
      super.blockInput = true;
      this.doingIntro = true;
      this._player.clip._x = 1843;
      this._player.clip._y = super.baseGround;
      this._player.clip._xscale = - this._player.clip.charScale;
      this._player.clip.action("dizzy");
   }
   function intro1()
   {
      _root.manualSay(this._dog.clip,"Arf! Arf!");
      super.timer.setTimer(2,Delegate.create(this,this.intro2));
   }
   function intro2()
   {
      this.overlay.play();
   }
   function intro3()
   {
      _root.manualSay(this._dog.clip,"Arf! Arf!");
      this._dog.clip.sayFunction = Delegate.create(this,this.intro4);
      this._player.clip.action("pop");
   }
   function intro4()
   {
      _root.manualSay(this._player.clip,"I don\'t think we\'re\nin Poptropica anymore!");
      this._player.clip.sayFunction = Delegate.create(this,this.intro5);
   }
   function intro5()
   {
      delete this._player.clip.sayFunction;
      this._dog.clip.canRun = true;
      this._dog.clip.maxSpeed = 15;
      this._dog.moveToPoint(new flash.geom.Point(super.rightLimit + 200,super.baseGround));
      super.blockInput = false;
      super.avatar.completeEvent("backlot_enteredBacklot");
   }
   function setFence()
   {
      this.scene.fenceExit.labelText = "OPEN";
      this.scene.fenceExit.onRelease = Delegate.create(this,this.openFence);
   }
   function openFence()
   {
      this.scene.fenceAnimation.play();
      this.startSwing(this.scene.signPlate,0.8);
      this.startSwing(this.scene.signClasp,0.9);
      this.scene.fenceExit._visible = false;
      this.scene.fenceExit.labelText = "EXIT";
      this.scene.fenceExit.onRelease = Delegate.create(this,this.resetFenceExit);
      super.avatar.completeEvent("backlot_openedBacklotGate");
   }
   function resetFenceExit()
   {
      this._player.clip.clickClipTarget(this.scene.fenceExit);
   }
   function startSwing(clip, damp)
   {
      clip.vr = 0;
      clip.ar = 0;
      clip.damp = damp;
      clip.onEnterFrame = Delegate.create(this,this.doSwing,clip);
   }
   function doSwing(clip)
   {
      clip.ar = (- clip._rotation) / 20;
      clip.vr += clip.ar;
      clip.vr *= clip.damp;
      clip._rotation += clip.vr;
   }
   function setSofia1()
   {
      if(!super.avatar.checkEvent("backlot_metSofia"))
      {
         this.scene.soundstageExit.onRelease = Delegate.create(this,this.introduceSofia1);
         this._sofia.clip._visible = false;
         this._sofia.clip.startX = this._sofia.clip._x;
         this._sofia.clip._x = this._sofia.clip.targetX = this.scene.soundstageExit._x;
         this._sofia.clip.interaction = "phrase";
         this._sofia.clip.talkyText = "Uh oh! Are you from\nstudio security?";
         this._sofia.clip.askFunction3 = Delegate.create(this,this.introduceSofia4);
      }
      else
      {
         this._sofia.clip.interaction = "chat";
      }
      this._sofia.clip.q1 = "Me? No.";
      this._sofia.clip.a1 = "Thank goodness! We\'re so close to\nfinishing our movie. It would be\na tragedy to get caught now.";
      this._sofia.clip.q2 = "Who\'s making a movie?";
      this._sofia.clip.a2 = "Carson Willis, the greatest filmmaker\nof all time! And I\'m his\nassistant director, Sofia May.";
      this._sofia.clip.q3 = "Nice to meet you.";
      this._sofia.clip.a3 = "Listen, feel free to head inside\nand check things out. Just stay\nout of the way, okay?";
   }
   function introduceSofia1()
   {
      super.blockInput = true;
      this.scene.soundstageExit._visible = false;
      this._sofia.clip._visible = true;
      this._sofia.moveToPoint(new flash.geom.Point(this._sofia.clip.startX,this._sofia.clip._y));
      super.eventManager.add(this._sofia,"npc","ReachedPoint",Delegate.create(this,this.introduceSofia2));
   }
   function introduceSofia2()
   {
      this._sofia.clip._xscale = 100;
      this._sofia.clip.onPress();
      this._sofia.clip.sayFunction = Delegate.create(this,this.introduceSofia3);
   }
   function introduceSofia3()
   {
      delete this._sofia.clip.sayFunction;
      this._sofia.clip.interaction = "chat";
      this._sofia.clip.onPress();
      super.blockInput = false;
      super.avatar.completeEvent("backlot_metSofia");
   }
   function introduceSofia4()
   {
      delete this._sofia.clip.askFunction3;
      this.scene.soundstageExit.onRelease = Delegate.create(this,this.introduceSofia5);
      this.scene.soundstageExit._visible = true;
   }
   function introduceSofia5()
   {
      this._player.clip.clickClipTarget(this.scene.soundstageExit);
   }
   function setSofia2()
   {
      this._sofia.clip._xscale = -100;
      this._sofia.clip.interaction = "phrase";
      this._sofia.clip.talkyText = "We\'re going to blow our schedule\nif we can\'t get Kirk back in here.";
      this._sofia.clip.sayFunction = Delegate.create(this,this.giveCart);
   }
   function giveCart()
   {
      delete this._sofia.clip.sayFunction;
      this._sofia.clip.talkyText = "I\'ve got a ton to do here -- can you\ngo try to get him out of his\ntrailer? You can take that cart.";
      _root.manualSay(this._sofia.clip,this._sofia.clip.talkyText);
      super.avatar.completeEvent("backlot_canUseCart");
      this.allowCart();
   }
   function blockCart()
   {
      this.scene.cartExit.targetFunction = Delegate.create(this,this.commentOnCart);
   }
   function commentOnCart()
   {
      _root.manualSay(this._player.clip,"The sign says, \'\'For official\nback lot business only!\'\'");
   }
   function blockCart2()
   {
      this.scene.cartExit.targetFunction = Delegate.create(this,this.commentOnCart2);
   }
   function commentOnCart2()
   {
      _root.manualSay(this._player.clip,"I sould head inside and turn\noff that camera for Sofia.");
   }
   function allowCart()
   {
      this.scene.cartExit.targetFunction = Delegate.create(this,this.loadCartMap);
   }
   function setGoldieStart()
   {
      this._goldie.clip.interaction = "phrase";
      this._goldie.clip.talkyText = "I like to do all my writing\nup here where I have a\nview of the hills.";
   }
   function setScreenplayMissing()
   {
      this._goldie.clip.interaction = "phrase";
      this._goldie.clip.talkyText = "This is it! It\'s genius!\nMy best work ever!";
      this._goldie.clip.targetFunction = Delegate.create(this,this.losePages1);
      this._goldie.clip.sayFunction = Delegate.create(this,this.losePages2);
   }
   function losePages1()
   {
      delete this._goldie.clip.targetFunction;
      super.blockInput = true;
   }
   function losePages2()
   {
      delete this._goldie.clip.sayFunction;
      this.scene.papers.play();
      this._goldie.clip._xscale = -100;
      this._goldie.clip.avatar.gotoAndPlay("stand");
      super.timer.setTimer(1.5,Delegate.create(this,this.losePages3));
   }
   function losePages3()
   {
      _root.manualSay(this._goldie.clip,"Uh oh. This\nis not good.");
      this._goldie.clip.sayFunction = Delegate.create(this,this.losePages4);
   }
   function losePages4()
   {
      delete this._goldie.clip.sayFunction;
      this.setPagesBlewAway();
      this._goldie.clip._xscale = 100;
      this._goldie.clip.onPress();
      super.blockInput = false;
      super.avatar.completeEvent("backlot_pagesBlewAway");
   }
   function setPagesBlewAway()
   {
      this._goldie.clip.interaction = "phrase";
      this._goldie.clip.talkyText = "Now my script is scattered\nacross Sunrise Street!";
      this.scene.papers._visible = false;
   }
   function setFoundPages()
   {
      this._goldie.clip.interaction = "phrase";
      this._goldie.clip.talkyText = "I\'m glad you were able to find all\nthose pages. Now if I could just\nfigure out how to get down...";
      this.scene.papers._visible = false;
   }
   function setCartPosition()
   {
      this.scene.cartExit.targetFunction = Delegate.create(this,this.loadCartMap);
      if(this._player.clip._x > 3300 || !super.avatar.checkEvent("backlot_canUseCart"))
      {
         super.avatar.FunBrain_so.data.backlotCartIsLeft = false;
      }
      var _loc4_;
      if(super.avatar.FunBrain_so.data.backlotCartIsLeft)
      {
         _loc4_ = -2850;
         this.scene.cart._x += _loc4_;
         this.scene.cartExit._x += _loc4_;
         this.scene.cartPlatform._x += _loc4_;
         super.avatar.FunBrain_so.data.backlot_prevScene = "SunriseStreet";
      }
      else
      {
         super.avatar.FunBrain_so.data.backlot_prevScene = _root.desc;
      }
      utils.ImageUtils.convertToBitmap(this.scene.cart,false);
   }
   function loadCartMap()
   {
      super.avatar.FunBrain_so.data.backlotCartIsLeft = true;
      this._player.clip.exitRoom(this.scene.cartExit);
   }
   function setSisters()
   {
      this.showingSisters = true;
      this._lauren.clip.interaction = "phrase";
      this._lauren.clip.talkyText = "How...? You\'ve completely\nfoiled our security!";
      this._lauren.clip.sayFunction = Delegate.create(this,this.sisters1);
   }
   function startSisters()
   {
      this._lauren.clip.onPress();
   }
   function sisters1()
   {
      _root.manualSay(this._erin.clip,"You may have a future\nas a stunt driver.");
      this._erin.clip.sayFunction = Delegate.create(this,this.sisters2);
   }
   function sisters2()
   {
      _root.manualSay(this._lauren.clip,"Tell you what: leave here\nnow, and we\'ll let you keep\nanything you\'ve taken.");
      this._lauren.clip.sayFunction = Delegate.create(this,this.sisters3);
   }
   function sisters3()
   {
      super.avatar.completeEvent("backlot_day2Completed");
      delete this._lauren.clip.sayFunction;
      delete this._erin.clip.sayFunction;
      this.setSistersFinal();
      super.blockInput = false;
      super.popup("Backlot/bonusQuestFinish.swf",true);
   }
   function setSistersFinal()
   {
      this._lauren.clip.interaction = "phrase";
      this._erin.clip.interaction = "phrase";
      this._lauren.clip.talkyText = "Tell you what: leave here\nnow, and we\'ll let you keep\nanything you\'ve taken.";
      this._erin.clip.talkyText = "You may have a future\nas a stunt driver.";
   }
}
