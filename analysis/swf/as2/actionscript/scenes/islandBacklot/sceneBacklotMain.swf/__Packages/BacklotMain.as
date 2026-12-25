class BacklotMain extends BacklotScene
{
   var _alan;
   var _npc1;
   var _npc2;
   var _npc3;
   var _photographer;
   var _player;
   var cameraFilmNum;
   var car;
   var i;
   var medallionNum;
   var scene;
   var screenplayNum;
   var wait;
   function BacklotMain(container, base)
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
      super.baseGround = 1192;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Main Street";
      super.roomNo = 787;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit,false,16777215,0.87);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16506827,1118481,3,71,1,"bl_pap01",1,"mikesmarket","shadycop",1,"bl_camera",1,1),[0,0,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,13806194,10066329,3,381,1,"bl_pap02",1,"glighthouse","policeman",1,"notepadpaper",1,1),[0,0,0,0]);
      this._npc3 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(0,16703704,15162414,3,9,1,1,"bl_pap03","bl_pap03","bl_pap03",1,"bl_camera",1,1),[0,0,0,0]);
      this._alan = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,15781012,0,1,"hashimoto","hashimoto","hashimoto","hashimoto","hashimoto","adams",1,1,"hashimoto",1),[100,100,0,0]);
      this._photographer = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16639926,10066329,"squint",384,"wrinkles","mttownie02","bartenderpub","edworker1","counterres1",1,1,"camera",1),[100,100,0,0]);
      super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.sceneContainer.char6);
      this.scene = super.sceneContainer;
      this.car = this.scene.car;
      this.setCar();
      this.setAlan();
      if(super.avatar.checkItem(this.medallionNum))
      {
         this.setPaparazziEnd();
      }
      else if(super.avatar.checkEvent("backlot_paparazziLeft"))
      {
         this._npc1.destroy();
         this._npc2.destroy();
         this._npc3.destroy();
      }
      else
      {
         this.setPaparazzi();
      }
      if(super.avatar.checkEvent("backlot_pagesBlewAway"))
      {
         this.setPages();
      }
      else
      {
         this.scene.page3._visible = this.scene.page4._visible = false;
      }
      this.setPhotographer();
   }
   function setCar()
   {
      this.car.carFrame = 1;
      this.car.funcName = "enemyHit";
      this.car.id = "hit";
      this.car.hitSpin = -8;
      this.car.hitVSpeed = -10;
      this.car.hitSpeed = 15;
      this.car.comicSound = "pow";
   }
   function setPaparazziEnd()
   {
      this._npc1.clip.interaction = this._npc2.clip.interaction = this._npc3.clip.interaction = "none";
      this.scene.onEnterFrame = Delegate.create(this,this.checkForPaparazziEnd);
   }
   function checkForPaparazziEnd()
   {
      var _loc4_;
      if(this._player.clip._x < this._npc3.clip._x + 200 && this._player.clip._x > this._npc1.clip._x - 200 && this._player.clip._y > super.baseGround - 100)
      {
         this.scene.useTargetControl = false;
         this.scene.onEnterFrame = Delegate.create(this,this.doFlashes2);
         this._npc1.clip.followPlayer(this._player.clip);
         this._npc2.clip.followPlayer(this._npc1.clip);
         this._npc3.clip.followPlayer(this._npc2.clip);
         _loc4_ = this._player.clip.avatar.loadName();
         _root.manualSay(this._npc3.clip,"Look! It\'s the famous movie\nproducer, " + _loc4_ + "!");
      }
   }
   function doFlashes2()
   {
      if(this._npc1.clip.speed == 0 && this._npc1.clip.charState != "action" && Math.random() < 0.2)
      {
         this._npc1.clip.action("salute");
      }
      if(this._npc3.clip.speed == 0 && this._npc3.clip.charState != "action" && Math.random() < 0.2)
      {
         this._npc3.clip.action("salute");
      }
   }
   function setPaparazzi()
   {
      super.blockInput = true;
      this._player.clip._x = 3030;
      this._player.clip._y = 575;
      this._npc1.clip._xscale = -100;
      this._npc2.clip._xscale = -100;
      this.wait = 0;
      this.scene.onEnterFrame = Delegate.create(this,this.waitForPaparazzi);
   }
   function waitForPaparazzi()
   {
      if(_root.sceneIsVisible)
      {
         this.wait++;
         if(this.wait > 60)
         {
            delete this.scene.onEnterFrame;
            this.paparazzi1();
         }
         else if(this.wait == 48)
         {
            this.scene.panChar = this._npc1.clip;
            this._npc1.clip._xscale = 100;
         }
      }
   }
   function paparazzi1()
   {
      _root.manualSay(this._npc1.clip,"Look, a celebrity!");
      this._npc1.clip.sayFunction = Delegate.create(this,this.paparazzi2);
      this._player.clip._xscale = - this._player.clip.charScale;
      this._npc2.moveToPoint(new flash.geom.Point(this._npc1.clip._x + 100,this._npc2.clip._y));
      this._npc3.moveToPoint(new flash.geom.Point(this._npc1.clip._x + 150,this._npc3.clip._y));
   }
   function paparazzi2()
   {
      this.wait = 0;
      this.scene.onEnterFrame = Delegate.create(this,this.doFlashes);
   }
   function doFlashes()
   {
      if(this._npc1.clip.charState != "action" && Math.random() < 0.2)
      {
         this._npc1.clip.action("salute");
      }
      if(this._npc3.clip.charState != "action" && Math.random() < 0.2)
      {
         this._npc3.clip.action("salute");
      }
      this.wait++;
      if(this.wait > 130)
      {
         delete this.scene.onEnterFrame;
         _root.manualSay(this._npc3.clip,"Wait a minute,\nyou aren\'t famous.");
         this._npc3.clip.sayFunction = Delegate.create(this,this.paparazzi4);
      }
   }
   function paparazzi4()
   {
      _root.manualSay(this._npc1.clip,"How could somebody traveling in\na golden blimp not be a star?");
      this._npc1.clip.sayFunction = Delegate.create(this,this.paparazzi5);
   }
   function paparazzi5()
   {
      this._npc2.clip._xscale = -100;
      _root.manualSay(this._npc2.clip,"Hey, look over there! Isn\'t that\nformer child star Willy Bingleman\ngoing into Queequeg\'s?");
      this._npc2.clip.sayFunction = Delegate.create(this,this.paparazzi6);
   }
   function paparazzi6()
   {
      this.i = 1;
      var _loc3_;
      while(this.i <= 3)
      {
         _loc3_ = this.scene["char" + this.i];
         _loc3_.canRun = true;
         _loc3_.maxSpeed = 12;
         _loc3_.targetX = super.rightLimit + 200;
         this.i++;
      }
      this.scene.panChar = this._player.clip;
      this.wait = 0;
      this.scene.onEnterFrame = Delegate.create(this,this.waitForPaparazziToLeave);
   }
   function waitForPaparazziToLeave()
   {
      this.wait++;
      if(this.wait > 45)
      {
         delete this.scene.onEnterFrame;
         super.blockInput = false;
         this._npc1.destroy();
         this._npc2.destroy();
         this._npc3.destroy();
         super.avatar.completeEvent("backlot_paparazziLeft");
      }
   }
   function setPages()
   {
      this.i = 3;
      var _loc4_;
      while(this.i <= 4)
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
   function setAlan()
   {
      this._alan.clip.interaction = "phrase";
      this._alan.clip.talkyText = "I\'ve got a great idea for a script.\nImagine astronauts mixed with\nmedieval knights and robots!";
      this._alan.clip.targetFunction = Delegate.create(this,this.approachAlan);
      this._alan.clip.sayFunction = Delegate.create(this,this.respondToAlan);
   }
   function approachAlan()
   {
      super.blockInput = true;
   }
   function respondToAlan()
   {
      _root.manualSay(this._player.clip,"Uh... I think that\'s\nalready been done.");
      super.blockInput = false;
   }
   function setPhotographer()
   {
      this._photographer.clip.interaction = "phrase";
      this._photographer.clip.talkyText = "Lighting... composition... F-stops...\nPhotography is such a lost art!";
   }
   function setGetFilm()
   {
      this._photographer.clip.interaction = "phrase";
      this._photographer.clip.talkyText = "Ah, a fine piece of equipment!\nYou just need the right film.";
      this._photographer.clip.sayFunction = Delegate.create(this,this.getFilm1);
   }
   function getFilm1()
   {
      _root.manualSay(this._player.clip,"What the heck is \'\'film\'\'?");
      this._player.clip.sayFunction = Delegate.create(this,this.getFilm2);
   }
   function getFilm2()
   {
      _root.manualSay(this._photographer.clip,"*sigh* Just put this in the camera.\nIt\'ll work. I promise.");
      this._photographer.clip.sayFunction = Delegate.create(this,this.getFilm3);
   }
   function getFilm3()
   {
      delete this._photographer.clip.sayFunction;
      delete this._player.clip.sayFunction;
      super.avatar.getItem(this.cameraFilmNum);
      _root.pickedItem = this.cameraFilmNum;
      super.popup("getcard.swf");
      super.blockInput = false;
      this.setPhotographer();
   }
   function useCamera()
   {
      if(super.avatar.checkItem(this.cameraFilmNum) || super.avatar.checkEvent("backlot_gotFilm"))
      {
         _root.manualSay(this._player.clip,"There\'s no reason to use\nthe camera here.");
      }
      else if(Math.abs(this._player.clip._x - this._photographer.clip._x) < 300 && this._player.clip._y > this._photographer.clip._y - 100)
      {
         this.setGetFilm();
         this._photographer.clip.onPress();
         super.blockInput = true;
      }
      else
      {
         _root.manualSay(this._player.clip,"Maybe someone around here can\nhelp me fix this thing.");
      }
   }
}
