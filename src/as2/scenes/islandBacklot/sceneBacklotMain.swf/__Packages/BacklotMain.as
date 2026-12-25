class BacklotMain extends BacklotScene
{
   function BacklotMain(container, base) /*: 4 3 2 */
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
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      _loc3_._visible = false;
      super.__set__baseGround(1192);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Main Street");
      super.__set__roomNo(787);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit(), false, 16777215, 0.87);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16506827, 1118481, 3, 71, 1, "bl_pap01", 1, "mikesmarket", "shadycop", 1, "bl_camera", 1, 1), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 13806194, 10066329, 3, 381, 1, "bl_pap02", 1, "glighthouse", "policeman", 1, "notepadpaper", 1, 1), [0, 0, 0, 0]);
      this._npc3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(0, 16703704, 15162414, 3, 9, 1, 1, "bl_pap03", "bl_pap03", "bl_pap03", 1, "bl_camera", 1, 1), [0, 0, 0, 0]);
      this._alan = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(1, 15781012, 0, 1, "hashimoto", "hashimoto", "hashimoto", "hashimoto", "hashimoto", "adams", 1, 1, "hashimoto", 1), [100, 100, 0, 0]);
      this._photographer = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(1, 16639926, 10066329, "squint", 384, "wrinkles", "mttownie02", "bartenderpub", "edworker1", "counterres1", 1, 1, "camera", 1), [100, 100, 0, 0]);
      super.__get__characterManager().addNpc(super.__get__sceneContainer().char6, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.__get__sceneContainer().char6);
      this.scene = super.sceneContainer;
      this.car = this.scene.car;
      this.setCar();
      this.setAlan();
      if(super.__get__avatar().checkItem(this.medallionNum))
      {
         this.setPaparazziEnd();
      }
      else if(super.__get__avatar().checkEvent("backlot_paparazziLeft"))
      {
         this._npc1.destroy();
         this._npc2.destroy();
         this._npc3.destroy();
      }
      else
      {
         this.setPaparazzi();
      }
      if(super.__get__avatar().checkEvent("backlot_pagesBlewAway"))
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
      this._npc1.__get__clip().interaction = this._npc2.__get__clip().interaction = this._npc3.__get__clip().interaction = "none";
      this.scene.onEnterFrame = Delegate.create(this, this.checkForPaparazziEnd);
   }
   function checkForPaparazziEnd()
   {
      if(this._player.__get__clip()._x < this._npc3.__get__clip()._x + 200 && this._player.__get__clip()._x > this._npc1.__get__clip()._x - 200 && this._player.__get__clip()._y > super.__get__baseGround() - 100)
      {
         this.scene.useTargetControl = false;
         this.scene.onEnterFrame = Delegate.create(this, this.doFlashes2);
         this._npc1.__get__clip().followPlayer(this._player.__get__clip());
         this._npc2.__get__clip().followPlayer(this._npc1.__get__clip());
         this._npc3.__get__clip().followPlayer(this._npc2.__get__clip());
         _loc4_ = this._player.__get__clip().avatar.loadName();
         _root.manualSay(this._npc3.__get__clip(), "Look! It's the famous movie\nproducer, " + _loc4_ + "!");
      }
   }
   function doFlashes2()
   {
      if(this._npc1.__get__clip().speed == 0 && this._npc1.__get__clip().charState != "action" && Math.random() < 0.2)
      {
         this._npc1.__get__clip().action("salute");
      }
      if(this._npc3.__get__clip().speed == 0 && this._npc3.__get__clip().charState != "action" && Math.random() < 0.2)
      {
         this._npc3.__get__clip().action("salute");
      }
   }
   function setPaparazzi()
   {
      super.__set__blockInput(true);
      this._player.__get__clip()._x = 3030;
      this._player.__get__clip()._y = 575;
      this._npc1.__get__clip()._xscale = -100;
      this._npc2.__get__clip()._xscale = -100;
      this.wait = 0;
      this.scene.onEnterFrame = Delegate.create(this, this.waitForPaparazzi);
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
            this._npc1.__get__clip()._xscale = 100;
         }
      }
   }
   function paparazzi1()
   {
      _root.manualSay(this._npc1.__get__clip(), "Look, a celebrity!");
      this._npc1.__get__clip().sayFunction = Delegate.create(this, this.paparazzi2);
      this._player.__get__clip()._xscale = -this._player.__get__clip().charScale;
      this._npc2.moveToPoint(new flash.geom.Point(this._npc1.__get__clip()._x + 100, this._npc2.__get__clip()._y));
      this._npc3.moveToPoint(new flash.geom.Point(this._npc1.__get__clip()._x + 150, this._npc3.__get__clip()._y));
   }
   function paparazzi2()
   {
      this.wait = 0;
      this.scene.onEnterFrame = Delegate.create(this, this.doFlashes);
   }
   function doFlashes()
   {
      if(this._npc1.__get__clip().charState != "action" && Math.random() < 0.2)
      {
         this._npc1.__get__clip().action("salute");
      }
      if(this._npc3.__get__clip().charState != "action" && Math.random() < 0.2)
      {
         this._npc3.__get__clip().action("salute");
      }
      this.wait++;
      if(this.wait > 130)
      {
         delete this.scene.onEnterFrame;
         _root.manualSay(this._npc3.__get__clip(), "Wait a minute,\nyou aren't famous.");
         this._npc3.__get__clip().sayFunction = Delegate.create(this, this.paparazzi4);
      }
   }
   function paparazzi4()
   {
      _root.manualSay(this._npc1.__get__clip(), "How could somebody traveling in\na golden blimp not be a star?");
      this._npc1.__get__clip().sayFunction = Delegate.create(this, this.paparazzi5);
   }
   function paparazzi5()
   {
      this._npc2.__get__clip()._xscale = -100;
      _root.manualSay(this._npc2.__get__clip(), "Hey, look over there! Isn't that\nformer child star Willy Bingleman\ngoing into Queequeg's?");
      this._npc2.__get__clip().sayFunction = Delegate.create(this, this.paparazzi6);
   }
   function paparazzi6()
   {
      this.i = 1;
      while(this.i <= 3)
      {
         _loc3_ = this.scene["char" + this.i];
         _loc3_.canRun = true;
         _loc3_.maxSpeed = 12;
         _loc3_.targetX = super.__get__rightLimit() + 200;
         this.i++;
      }
      this.scene.panChar = this._player.clip;
      this.wait = 0;
      this.scene.onEnterFrame = Delegate.create(this, this.waitForPaparazziToLeave);
   }
   function waitForPaparazziToLeave()
   {
      this.wait++;
      if(this.wait > 45)
      {
         delete this.scene.onEnterFrame;
         super.__set__blockInput(false);
         this._npc1.destroy();
         this._npc2.destroy();
         this._npc3.destroy();
         super.__get__avatar().completeEvent("backlot_paparazziLeft");
      }
   }
   function setPages()
   {
      this.i = 3;
      while(this.i <= 4)
      {
         _loc4_ = this.scene["page" + this.i];
         _loc4_.eventName = "backlot_gotPage" + this.i;
         if(super.__get__avatar().checkEvent(_loc4_.eventName))
         {
            _loc4_._visible = false;
         }
         else
         {
            _loc4_.onRollOver = _root.useArrow;
            _loc4_.onPress = Delegate.create(this, this.clickPage, _loc4_);
            _loc4_.onEnterFrame = Delegate.create(this, this.pageHitCheck, _loc4_);
         }
         this.i++;
      }
   }
   function clickPage(curPage)
   {
      this._player.__get__clip().clickClipTarget(curPage);
   }
   function pageHitCheck(curPage)
   {
      if(this._player.__get__clip().avatar.hit.hitTest(curPage))
      {
         delete curPage.onEnterFrame;
         curPage._visible = false;
         super.__get__avatar().completeEvent(curPage.eventName);
         if(!super.__get__avatar().checkItem(this.screenplayNum))
         {
            super.__get__avatar().getItem(this.screenplayNum);
         }
         _root.pickedItem = this.screenplayNum;
         super.popup("getcard.swf");
      }
   }
   function setAlan()
   {
      this._alan.__get__clip().interaction = "phrase";
      this._alan.__get__clip().talkyText = "I've got a great idea for a script.\nImagine astronauts mixed with\nmedieval knights and robots!";
      this._alan.__get__clip().targetFunction = Delegate.create(this, this.approachAlan);
      this._alan.__get__clip().sayFunction = Delegate.create(this, this.respondToAlan);
   }
   function approachAlan()
   {
      super.__set__blockInput(true);
   }
   function respondToAlan()
   {
      _root.manualSay(this._player.__get__clip(), "Uh... I think that's\nalready been done.");
      super.__set__blockInput(false);
   }
   function setPhotographer()
   {
      this._photographer.__get__clip().interaction = "phrase";
      this._photographer.__get__clip().talkyText = "Lighting... composition... F-stops...\nPhotography is such a lost art!";
   }
   function setGetFilm()
   {
      this._photographer.__get__clip().interaction = "phrase";
      this._photographer.__get__clip().talkyText = "Ah, a fine piece of equipment!\nYou just need the right film.";
      this._photographer.__get__clip().sayFunction = Delegate.create(this, this.getFilm1);
   }
   function getFilm1()
   {
      _root.manualSay(this._player.__get__clip(), "What the heck is ''film''?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.getFilm2);
   }
   function getFilm2()
   {
      _root.manualSay(this._photographer.__get__clip(), "*sigh* Just put this in the camera.\nIt'll work. I promise.");
      this._photographer.__get__clip().sayFunction = Delegate.create(this, this.getFilm3);
   }
   function getFilm3()
   {
      delete this._photographer.__get__clip().sayFunction;
      delete this._player.__get__clip().sayFunction;
      super.__get__avatar().getItem(this.cameraFilmNum);
      _root.pickedItem = this.cameraFilmNum;
      super.popup("getcard.swf");
      super.__set__blockInput(false);
      this.setPhotographer();
   }
   function useCamera()
   {
      if(super.__get__avatar().checkItem(this.cameraFilmNum) || super.__get__avatar().checkEvent("backlot_gotFilm"))
      {
         _root.manualSay(this._player.__get__clip(), "There's no reason to use\nthe camera here.");
      }
      else if(Math.abs(this._player.__get__clip()._x - this._photographer.__get__clip()._x) < 300 && this._player.__get__clip()._y > this._photographer.__get__clip()._y - 100)
      {
         this.setGetFilm();
         this._photographer.__get__clip().onPress();
         super.__set__blockInput(true);
      }
      else
      {
         _root.manualSay(this._player.__get__clip(), "Maybe someone around here can\nhelp me fix this thing.");
      }
   }
}
