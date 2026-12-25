class ScreeningRoom extends BacklotScene
{
   var _player;
   var blockInput;
   var boyTourist;
   var cameraTarget;
   var critic1;
   var critic2;
   var critic3;
   var dakota;
   var girlTourist;
   var hipDad;
   var hipMom;
   var larry;
   var mom1;
   var mom2;
   var projector;
   var sceneContainer;
   var willy;
   var currentMovie = 1;
   function ScreeningRoom(container, base)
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
      super.baseGround = 674;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "ScreeningRoom";
      super.roomNo = 788;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this.hipDad = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16441545,5785918,"casual",229,"beardmed4",1,"bl_hipd","wlgoon","edison",1,"paper",1,1),[0,0,0,0]);
      this.hipMom = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(0,13806194,16445609,"open",235,1,"explorer","bl_hipm","bl_hipm","egyptarch",1,1,1,1),[0,0,0,0]);
      this.girlTourist = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(0,14658386,5987163,1,18,"bl_tourist01","bl_tourist01","bl_tourist01","bl_tourist01","girlskirt3",1,"bl_tourist01",1,1),[0,0,0,0]);
      this.boyTourist = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,14658386,5987163,1,421,"bl_tourist02","bl_tourist02",0,1,"mttwain",1,0,"bl_tourist01","bl_tourist01"),[0,0,0,0]);
      this.mom1 = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(0,7686703,10066329,"casual",236,1,8,1,"distressedmom","distressedmom",1,1,1,1),[0,0,0,0]);
      this.mom2 = super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(1,16441545,15764268,"casual",243,1,1,32,"ad_eunice","ad_eunice",1,1,1,1),[0,0,0,0]);
      this.willy = super.characterManager.addNpc(super.sceneContainer.char7,new entity.character.NpcLook(1,16441545,10066329,"casual",16,"shadow1b",1,"tourguide","tux","wwmarshal",1,1,1,1),[0,0,0,0]);
      this.larry = super.characterManager.addNpc(super.sceneContainer.char8,new entity.character.NpcLook(1,16506827,4536617,1,2,"rowboatman",1,"sponsor_kk_bully04","farmerboy","butler",1,1,"hyde",1),[0,0,0,0]);
      this.dakota = super.characterManager.addNpc(super.sceneContainer.char9,new entity.character.NpcLook(0,16441545,15764268,"casual",313,1,1,43,23,"astroalien2",1,1,1,1),[0,0,0,0]);
      this.critic1 = super.characterManager.addNpc(super.sceneContainer.char10,new entity.character.NpcLook(1,16631717,4273188,1,356,1,1,"bl_critic01","bl_critic01","farmerboy",1,1,1,1),[0,0,0,0]);
      this.critic2 = super.characterManager.addNpc(super.sceneContainer.char11,new entity.character.NpcLook(1,16700837,657930,1,337,"bl_critic02","bl_critic02","bl_critic02","bl_critic02","sponsorcwmb1",1,1,1,1),[0,0,0,0]);
      this.critic3 = super.characterManager.addNpc(super.sceneContainer.char12,new entity.character.NpcLook(1,16693157,15327966,1,78,"freckles","lawyer","bl_critic03","bl_critic03","sponsorfizzy",1,1,1,1),[0,0,0,0]);
      this.projector = super.characterManager.addNpc(super.sceneContainer.char13,new entity.character.NpcLook(1,16693157,15327966,1,78,"freckles","lawyer","bl_critic03","bl_critic03","sponsorfizzy",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this.hipDad.clip.interaction = "phrase";
      this.hipDad.clip.talkyText = "Hello there.";
      super.base.nextFrame();
   }
   function init()
   {
      super.baseGround = 716;
      this.projector.clip._visible = false;
      delete this.projector.clip.onEnterFrame;
      delete this.projector.clip.onRollOver;
      delete this.projector.clip.onPress;
      _root.convertToBitmap(this.sceneContainer.chairs);
      _root.convertToBitmap(this.sceneContainer.smChairs);
      _root.convertToBitmap(this.sceneContainer.balconies);
      this.sceneContainer.balconies._visible = false;
      if(this._player.clip.avatar.checkEvent("backlot_sawMovie"))
      {
         delete this.critic1.clip.onRollOver;
         delete this.critic1.clip.onPress;
         delete this.critic2.clip.onRollOver;
         delete this.critic2.clip.onPress;
         delete this.critic3.clip.onRollOver;
         delete this.critic3.clip.onPress;
         delete this.hipDad.clip.onRollOver;
         delete this.hipDad.clip.onPress;
         delete this.hipMom.clip.onRollOver;
         delete this.hipMom.clip.onPress;
         delete this.girlTourist.clip.onRollOver;
         delete this.girlTourist.clip.onPress;
         delete this.boyTourist.clip.onRollOver;
         delete this.boyTourist.clip.onPress;
         delete this.mom1.clip.onRollOver;
         delete this.mom1.clip.onPress;
         delete this.mom2.clip.onRollOver;
         delete this.mom2.clip.onPress;
         delete this.willy.clip.onRollOver;
         delete this.willy.clip.onPress;
         delete this.larry.clip.onRollOver;
         delete this.larry.clip.onPress;
         delete this.dakota.clip.onRollOver;
         delete this.dakota.clip.onPress;
         delete this.critic1.clip.onEnterFrame;
         delete this.critic2.clip.onEnterFrame;
         delete this.critic3.clip.onEnterFrame;
         delete this.hipDad.clip.onEnterFrame;
         delete this.hipMom.clip.onEnterFrame;
         delete this.girlTourist.clip.onEnterFrame;
         delete this.boyTourist.clip.onEnterFrame;
         delete this.mom1.clip.onEnterFrame;
         delete this.mom2.clip.onEnterFrame;
         delete this.willy.clip.onEnterFrame;
         delete this.larry.clip.onEnterFrame;
         delete this.dakota.clip.onEnterFrame;
         this.hipDad.clip._visible = this.hipMom.clip._visible = this.girlTourist.clip._visible = this.boyTourist.clip._visible = this.mom1.clip._visible = this.mom2.clip._visible = this.willy.clip._visible = this.larry.clip._visible = this.dakota.clip._visible = this.critic1.clip._visible = this.critic2.clip._visible = this.critic3.clip._visible = false;
         this.sceneContainer.useFilmReels = Delegate.create(this,this.useFilmReels);
         this.sceneContainer.finishMovieAgain = Delegate.create(this,this.finishMovieAgain);
      }
      else
      {
         this.hipDad.clip._xscale = this.hipMom.clip._xscale = this.girlTourist.clip._xscale = this.boyTourist.clip._xscale = this.mom1.clip._xscale = this.mom2.clip._xscale = this.willy.clip._xscale = this.larry.clip._xscale = this.dakota.clip._xscale = this.critic1.clip._xscale = this.critic2.clip._xscale = this.critic3.clip._xscale = -100;
         this.hipDad.clip.interaction = this.hipMom.clip.interaction = this.girlTourist.clip.interaction = this.boyTourist.clip.interaction = this.mom1.clip.interaction = this.mom2.clip.interaction = this.willy.clip.interaction = this.larry.clip.interaction = this.dakota.clip.interaction = this.critic1.clip.interaction = this.critic2.clip.interaction = this.critic3.clip.interaction = "phrase";
         this.hipDad.clip.action("sit");
         this.hipMom.clip.action("sit");
         this.girlTourist.clip.action("sit");
         this.boyTourist.clip.action("sit");
         this.mom1.clip.action("sit");
         this.mom2.clip.action("sit");
         this.willy.clip.action("sit");
         this.larry.clip.action("sit");
         this.dakota.clip.action("sit");
         this.hipDad.clip._rotation -= 20;
         this.hipDad.clip.avatar.head._rotation -= 20;
         this.hipMom.clip._rotation -= 20;
         this.hipMom.clip.avatar.head._rotation -= 20;
         this.girlTourist.clip._rotation -= 20;
         this.girlTourist.clip.avatar.head._rotation -= 20;
         this.boyTourist.clip._rotation -= 20;
         this.boyTourist.clip.avatar.head._rotation -= 20;
         this.mom1.clip._rotation -= 20;
         this.mom1.clip.avatar.head._rotation -= 20;
         this.mom2.clip._rotation -= 20;
         this.mom2.clip.avatar.head._rotation -= 20;
         this.willy.clip._rotation -= 20;
         this.willy.clip.avatar.head._rotation -= 20;
         this.larry.clip._rotation -= 20;
         this.larry.clip.avatar.head._rotation -= 20;
         this.dakota.clip._rotation -= 20;
         this.dakota.clip.avatar.head._rotation -= 20;
         this.hipDad.clip.isMasked = true;
         this.hipMom.clip.isMasked = true;
         this.girlTourist.clip.isMasked = true;
         this.boyTourist.clip.isMasked = true;
         this.mom1.clip.isMasked = true;
         this.mom2.clip.isMasked = true;
         this.willy.clip.isMasked = true;
         this.larry.clip.isMasked = true;
         this.dakota.clip.isMasked = true;
         this.critic1.clip.isMasked = true;
         this.critic2.clip.isMasked = true;
         this.critic3.clip.isMasked = true;
         this.hipDad.clip.talkyText = "I can\'t wait... like,\nI seriously can\'t wait...";
         this.hipMom.clip.talkyText = "So exciting!";
         this.girlTourist.clip.talkyText = "It\'s just like\nI read about!";
         this.boyTourist.clip.talkyText = "I could sleep pretty\nwell in this chair.";
         this.mom1.clip.talkyText = "This is what we\'ve\nbeen waiting for!";
         this.mom2.clip.talkyText = "I wish this would\nstart already.";
         this.willy.clip.talkyText = "I still get butterflies!";
         this.larry.clip.talkyText = "Good show, good show!";
         this.dakota.clip.talkyText = "Are you talking to me?";
         this.critic1.clip.onPress = Delegate.create(this,this.criticTalk1);
         this.critic2.clip.onPress = Delegate.create(this,this.criticTalk2);
         this.critic3.clip.onPress = Delegate.create(this,this.criticTalk3);
         super.timer.setTimer(2,Delegate.create(this,this.criticOpening1));
         this.sceneContainer.useFilmReels = Delegate.create(this,this.useFilmReels);
         this.sceneContainer.finishMovie = Delegate.create(this,this.finishMovie);
         this.sceneContainer.finishMovieAgain = Delegate.create(this,this.finishMovieAgain);
         this.setupProjector();
      }
   }
   function setupProjector()
   {
      this.sceneContainer.projection.onRollOver = _root.useArrow;
      this.sceneContainer.projection.onPress = Delegate.create(this,this.sayProjectionLine);
   }
   function sayProjectionLine()
   {
      _root.manualSay(this._player.clip,"Time for the big premiere!\nI just need to load the film.");
   }
   function criticTalk1()
   {
      _root.manualSay(this.critic1.clip,"The back row is the best\nplace to sit. Only an imbecile\nwould think otherwise.");
   }
   function criticTalk2()
   {
      _root.manualSay(this.critic2.clip,"How did I end up\nbetween these two\nbickering critics?");
   }
   function criticTalk3()
   {
      _root.manualSay(this.critic3.clip,"The front row is the best\nplace to sit. Anyone who thinks\notherwise is a fool.");
   }
   function criticOpening1()
   {
      this.blockInput = true;
      this.cameraTarget = this.critic1;
      _root.manualSay(this.critic1.clip,"Carson Willis hasn’t made\na good movie in years!");
      this.critic1.clip.sayFunction = Delegate.create(this,this.criticOpening2);
   }
   function criticOpening2()
   {
      delete this.critic1.clip.sayFunction;
      this.cameraTarget = this.critic2;
      _root.manualSay(this.critic2.clip,"Carson Willis hasn’t made\nany movie in years.");
      this.critic2.clip.sayFunction = Delegate.create(this,this.criticOpening3);
   }
   function criticOpening3()
   {
      delete this.critic2.clip.sayFunction;
      this.cameraTarget = this.critic3;
      _root.manualSay(this.critic3.clip,"Hey, free popcorn\nis free popcorn.");
      this.critic3.clip.sayFunction = Delegate.create(this,this.criticOpening4);
   }
   function criticOpening4()
   {
      delete this.critic3.clip.sayFunction;
      this.blockInput = false;
      this.cameraTarget = this._player.clip;
   }
   function finishMovieAgain()
   {
      _root.closePopup();
      this.sceneContainer.onEnterFrame = Delegate.create(this,this.lightsOn);
      this.blockInput = false;
      this.cameraTarget = this._player.clip;
   }
   function finishMovie()
   {
      this.blockInput = true;
      _root.closePopup();
      switch(this.currentMovie)
      {
         case 1:
            this.afterMovie1_1();
            break;
         case 2:
            this.afterMovie2_1();
            break;
         case 3:
            this.afterMovie3_1();
            break;
         case 4:
            this.afterMovie4_1();
         default:
            return;
      }
   }
   function afterMovie1_1()
   {
      this.cameraTarget = this.hipDad;
      this.sayPhrase(this.hipDad.clip,"Ha, ha, ha!");
      this.hipDad.clip.sayFunction = Delegate.create(this,this.afterMovie1_2);
   }
   function afterMovie1_2()
   {
      delete this.hipDad.clip.manualSay;
      this.sayPhrase(this.hipMom.clip,"You thought that was funny?");
      this.hipMom.clip.sayFunction = Delegate.create(this,this.afterMovie1_3);
   }
   function afterMovie1_3()
   {
      delete this.hipMom.clip.manualSay;
      this.sayPhrase(this.hipDad.clip,"What? No, of course not.");
      this.hipDad.clip.sayFunction = Delegate.create(this,this.afterMovie1_4);
   }
   function afterMovie1_4()
   {
      delete this.hipDad.clip.manualSay;
      this.sayPhrase(this.hipDad.clip,"Heh, heh.");
      this.hipDad.clip.sayFunction = Delegate.create(this,this.afterMovie1_5);
   }
   function afterMovie1_5()
   {
      delete this.hipDad.clip.manualSay;
      this.currentMovie = 2;
      super.timer.setTimer(2,Delegate.create(this,this.afterMovie1_6));
   }
   function afterMovie1_6()
   {
      super.popup("Backlot/moviePlayer.swf",false,false);
   }
   function afterMovie2_1()
   {
      this.cameraTarget = this.girlTourist;
      this.sayPhrase(this.girlTourist.clip,"Gee Whillikers! I did\nnot see that coming.");
      this.girlTourist.clip.sayFunction = Delegate.create(this,this.afterMovie2_2);
   }
   function afterMovie2_2()
   {
      delete this.girlTourist.clip.manualSay;
      this.sayPhrase(this.boyTourist.clip,"Thank goodness I brought\nmy heart medication!");
      this.boyTourist.clip.sayFunction = Delegate.create(this,this.afterMovie2_3);
   }
   function afterMovie2_3()
   {
      delete this.boyTourist.clip.manualSay;
      this.currentMovie = 3;
      super.timer.setTimer(2,Delegate.create(this,this.afterMovie2_4));
   }
   function afterMovie2_4()
   {
      super.popup("Backlot/moviePlayer.swf",false,false);
   }
   function afterMovie3_1()
   {
      this.cameraTarget = this.willy;
      this.sayPhrase(this.willy.clip,"Wonderful performance, old bean.\nA star turn.");
      this.willy.clip.sayFunction = Delegate.create(this,this.afterMovie3_2);
   }
   function afterMovie3_2()
   {
      delete this.willy.clip.manualSay;
      this.sayPhrase(this.larry.clip,"It helps to work with an\nactor as great as you!");
      this.larry.clip.sayFunction = Delegate.create(this,this.afterMovie3_3);
   }
   function afterMovie3_3()
   {
      delete this.larry.clip.manualSay;
      this.currentMovie = 4;
      super.timer.setTimer(2,Delegate.create(this,this.afterMovie3_4));
   }
   function afterMovie3_4()
   {
      super.popup("Backlot/moviePlayer.swf",false,false);
   }
   function afterMovie4_1()
   {
      this.walkOut();
      this.cameraTarget = this.mom1;
      this.sayPhrase(this.mom1.clip,"That monkey...\nhe was so brave.");
      this.mom1.clip.sayFunction = Delegate.create(this,this.afterMovie4_2);
   }
   function afterMovie4_2()
   {
      delete this.mom1.clip.manualSay;
      this.sayPhrase(this.mom2.clip,"See that, honey? That\'s\nhow you connect with an audience\n-- just like the gorilla did.");
      this.mom2.clip.sayFunction = Delegate.create(this,this.afterMovie4_3);
      this._player.clip.avatar.completeEvent("backlot_sawMovie");
   }
   function afterMovie4_3()
   {
      this.momsWalkOut();
      delete this.mom2.clip.manualSay;
      this.sceneContainer.onEnterFrame = Delegate.create(this,this.lightsOn);
      this.blockInput = false;
      this.cameraTarget = this._player.clip;
   }
   function walkOut()
   {
      this.sceneContainer.chairs._visible = false;
      this.sceneContainer.smChairs._visible = true;
      this.sceneContainer.balconies._visible = true;
      this.critic1.clip._visible = false;
      delete this.critic1.clip.onEnterFrame;
      delete this.critic1.clip.onRollOver;
      delete this.critic1.clip.onPress;
      this.critic2.clip._visible = false;
      delete this.critic2.clip.onEnterFrame;
      delete this.critic2.clip.onRollOver;
      delete this.critic2.clip.onPress;
      this.critic3.clip._visible = false;
      delete this.critic3.clip.onEnterFrame;
      delete this.critic3.clip.onRollOver;
      delete this.critic3.clip.onPress;
      this.hipDad.clip._visible = false;
      delete this.hipDad.clip.onEnterFrame;
      delete this.hipDad.clip.onRollOver;
      delete this.hipDad.clip.onPress;
      this.hipMom.clip._visible = false;
      delete this.hipMom.clip.onEnterFrame;
      delete this.hipMom.clip.onRollOver;
      delete this.hipMom.clip.onPress;
      delete this.girlTourist.clip.onRollOver;
      delete this.girlTourist.clip.onPress;
      delete this.boyTourist.clip.onRollOver;
      delete this.boyTourist.clip.onPress;
      delete this.mom1.clip.onRollOver;
      delete this.mom1.clip.onPress;
      delete this.mom2.clip.onRollOver;
      delete this.mom2.clip.onPress;
      delete this.willy.clip.onRollOver;
      delete this.willy.clip.onPress;
      delete this.larry.clip.onRollOver;
      delete this.larry.clip.onPress;
      delete this.dakota.clip.onRollOver;
      delete this.dakota.clip.onPress;
      this.girlTourist.clip.checkHits = true;
      this.girlTourist.moveToPoint(new flash.geom.Point(256,674));
      this.girlTourist.clip._rotation += 20;
      this.girlTourist.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.girlTourist,"_girlTourist","ReachedPoint",Delegate.create(this,this.hideGirlTourist));
      this.boyTourist.clip.checkHits = true;
      this.boyTourist.moveToPoint(new flash.geom.Point(256,674));
      this.boyTourist.clip._rotation += 20;
      this.boyTourist.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.boyTourist,"_boyTourist","ReachedPoint",Delegate.create(this,this.hideBoyTourist));
      this.willy.clip.checkHits = true;
      this.willy.moveToPoint(new flash.geom.Point(256,674));
      this.willy.clip._rotation += 20;
      this.willy.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.willy,"_willy","ReachedPoint",Delegate.create(this,this.hideWilly));
      this.larry.clip.checkHits = true;
      this.larry.moveToPoint(new flash.geom.Point(256,674));
      this.larry.clip._rotation += 20;
      this.larry.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.larry,"_larry","ReachedPoint",Delegate.create(this,this.hideLarry));
   }
   function momsWalkOut()
   {
      this.sceneContainer.smChairs._visible = false;
      this.mom1.clip.checkHits = true;
      this.mom1.moveToPoint(new flash.geom.Point(256,674));
      this.mom1.clip._rotation += 20;
      this.mom1.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.mom1,"_mom1","ReachedPoint",Delegate.create(this,this.hideMom1));
      this.mom2.clip.checkHits = true;
      this.mom2.moveToPoint(new flash.geom.Point(256,674));
      this.mom2.clip._rotation += 20;
      this.mom2.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.mom2,"_mom2","ReachedPoint",Delegate.create(this,this.hideMom2));
      this.dakota.clip.checkHits = true;
      this.dakota.moveToPoint(new flash.geom.Point(256,674));
      this.dakota.clip._rotation += 20;
      this.dakota.clip.avatar.head._rotation += 20;
      super.eventManager.add(this.dakota,"_dakota","ReachedPoint",Delegate.create(this,this.hideDakota));
   }
   function hideMom1()
   {
      super.eventManager.remove(this.mom1,"_mom1","ReachedPoint");
      this.mom1.clip._visible = false;
      delete this.mom1.clip.onEnterFrame;
   }
   function hideMom2()
   {
      super.eventManager.remove(this.mom2,"_mom2","ReachedPoint");
      this.mom2.clip._visible = false;
      delete this.mom2.clip.onEnterFrame;
   }
   function hideDakota()
   {
      super.eventManager.remove(this.dakota,"_dakota","ReachedPoint");
      this.dakota.clip._visible = false;
      delete this.dakota.clip.onEnterFrame;
   }
   function hideGirlTourist()
   {
      super.eventManager.remove(this.girlTourist,"_girlTourist","ReachedPoint");
      this.girlTourist.clip._visible = false;
      delete this.girlTourist.clip.onEnterFrame;
   }
   function hideBoyTourist()
   {
      super.eventManager.remove(this.boyTourist,"_boyTourist","ReachedPoint");
      this.boyTourist.clip._visible = false;
      delete this.boyTourist.clip.onEnterFrame;
   }
   function hideWilly()
   {
      super.eventManager.remove(this.willy,"_willy","ReachedPoint");
      this.willy.clip._visible = false;
      delete this.willy.clip.onEnterFrame;
   }
   function hideLarry()
   {
      super.eventManager.remove(this.larry,"_larry","ReachedPoint");
      this.larry.clip._visible = false;
      delete this.larry.clip.onEnterFrame;
   }
   function useFilmReels()
   {
      if(this._player.clip._x < 400 && this._player.clip._y < 350)
      {
         this._player.moveToPoint(new flash.geom.Point(120,316));
         super.eventManager.add(this._player,"_player","ReachedPoint",Delegate.create(this,this.loadReels));
      }
      else
      {
         _root.manualSay(this._player.clip,"I can\'t use this here.");
      }
   }
   function loadReels()
   {
      super.eventManager.remove(this._player,"_player","ReachedPoint");
      this._player.clip._xscale = - this._player.clip.charScale;
      _root.pickedItem = this.filmReelsNum;
      _root.giveTarget = this.projector.clip;
      _root.popup("givecard.swf");
      super.timer.setTimer(4,Delegate.create(this,this.readyStartMovie));
   }
   function readyStartMovie()
   {
      this.sceneContainer.onEnterFrame = Delegate.create(this,this.startMovie);
   }
   function startMovie()
   {
      delete this.projector.clip.onEnterFrame;
      if(this.sceneContainer.darkness._alpha < 50)
      {
         this.sceneContainer.darkness._alpha++;
      }
      else
      {
         delete this.sceneContainer.onEnterFrame;
         super.popup("Backlot/moviePlayer.swf",false,false);
      }
   }
   function lightsOn()
   {
      if(this.sceneContainer.darkness._alpha > 0)
      {
         this.sceneContainer.darkness._alpha--;
      }
      else
      {
         delete this.sceneContainer.onEnterFrame;
      }
   }
   function sayPhrase(npc, line)
   {
      _root.manualSay(npc,line);
      npc.action("sitstart");
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
