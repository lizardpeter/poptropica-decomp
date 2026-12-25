class ScreeningRoom extends BacklotScene
{
   var currentMovie = 1;
   function ScreeningRoom(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(674);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("ScreeningRoom");
      super.__set__roomNo(788);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this.hipDad = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16441545, 5785918, "casual", 229, "beardmed4", 1, "bl_hipd", "wlgoon", "edison", 1, "paper", 1, 1), [0, 0, 0, 0]);
      this.hipMom = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(0, 13806194, 16445609, "open", 235, 1, "explorer", "bl_hipm", "bl_hipm", "egyptarch", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.girlTourist = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(0, 14658386, 5987163, 1, 18, "bl_tourist01", "bl_tourist01", "bl_tourist01", "bl_tourist01", "girlskirt3", 1, "bl_tourist01", 1, 1), [0, 0, 0, 0]);
      this.boyTourist = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(1, 14658386, 5987163, 1, 421, "bl_tourist02", "bl_tourist02", 0, 1, "mttwain", 1, 0, "bl_tourist01", "bl_tourist01"), [0, 0, 0, 0]);
      this.mom1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(0, 7686703, 10066329, "casual", 236, 1, 8, 1, "distressedmom", "distressedmom", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.mom2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char6, new entity.character.NpcLook(1, 16441545, 15764268, "casual", 243, 1, 1, 32, "ad_eunice", "ad_eunice", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.willy = super.__get__characterManager().addNpc(super.__get__sceneContainer().char7, new entity.character.NpcLook(1, 16441545, 10066329, "casual", 16, "shadow1b", 1, "tourguide", "tux", "wwmarshal", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.larry = super.__get__characterManager().addNpc(super.__get__sceneContainer().char8, new entity.character.NpcLook(1, 16506827, 4536617, 1, 2, "rowboatman", 1, "sponsor_kk_bully04", "farmerboy", "butler", 1, 1, "hyde", 1), [0, 0, 0, 0]);
      this.dakota = super.__get__characterManager().addNpc(super.__get__sceneContainer().char9, new entity.character.NpcLook(0, 16441545, 15764268, "casual", 313, 1, 1, 43, 23, "astroalien2", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.critic1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char10, new entity.character.NpcLook(1, 16631717, 4273188, 1, 356, 1, 1, "bl_critic01", "bl_critic01", "farmerboy", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.critic2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char11, new entity.character.NpcLook(1, 16700837, 657930, 1, 337, "bl_critic02", "bl_critic02", "bl_critic02", "bl_critic02", "sponsorcwmb1", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.critic3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char12, new entity.character.NpcLook(1, 16693157, 15327966, 1, 78, "freckles", "lawyer", "bl_critic03", "bl_critic03", "sponsorfizzy", 1, 1, 1, 1), [0, 0, 0, 0]);
      this.projector = super.__get__characterManager().addNpc(super.__get__sceneContainer().char13, new entity.character.NpcLook(1, 16693157, 15327966, 1, 78, "freckles", "lawyer", "bl_critic03", "bl_critic03", "sponsorfizzy", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this.hipDad.__get__clip().interaction = "phrase";
      this.hipDad.__get__clip().talkyText = "Hello there.";
      super.__get__base().nextFrame();
   }
   function init()
   {
      super.__set__baseGround(716);
      this.projector.__get__clip()._visible = false;
      delete this.projector.__get__clip().onEnterFrame;
      delete this.projector.__get__clip().onRollOver;
      delete this.projector.__get__clip().onPress;
      _root.convertToBitmap(this.__get__sceneContainer().chairs);
      _root.convertToBitmap(this.__get__sceneContainer().smChairs);
      _root.convertToBitmap(this.__get__sceneContainer().balconies);
      this.__get__sceneContainer().balconies._visible = false;
      if(this._player.__get__clip().avatar.checkEvent("backlot_sawMovie"))
      {
         delete this.critic1.__get__clip().onRollOver;
         delete this.critic1.__get__clip().onPress;
         delete this.critic2.__get__clip().onRollOver;
         delete this.critic2.__get__clip().onPress;
         delete this.critic3.__get__clip().onRollOver;
         delete this.critic3.__get__clip().onPress;
         delete this.hipDad.__get__clip().onRollOver;
         delete this.hipDad.__get__clip().onPress;
         delete this.hipMom.__get__clip().onRollOver;
         delete this.hipMom.__get__clip().onPress;
         delete this.girlTourist.__get__clip().onRollOver;
         delete this.girlTourist.__get__clip().onPress;
         delete this.boyTourist.__get__clip().onRollOver;
         delete this.boyTourist.__get__clip().onPress;
         delete this.mom1.__get__clip().onRollOver;
         delete this.mom1.__get__clip().onPress;
         delete this.mom2.__get__clip().onRollOver;
         delete this.mom2.__get__clip().onPress;
         delete this.willy.__get__clip().onRollOver;
         delete this.willy.__get__clip().onPress;
         delete this.larry.__get__clip().onRollOver;
         delete this.larry.__get__clip().onPress;
         delete this.dakota.__get__clip().onRollOver;
         delete this.dakota.__get__clip().onPress;
         delete this.critic1.__get__clip().onEnterFrame;
         delete this.critic2.__get__clip().onEnterFrame;
         delete this.critic3.__get__clip().onEnterFrame;
         delete this.hipDad.__get__clip().onEnterFrame;
         delete this.hipMom.__get__clip().onEnterFrame;
         delete this.girlTourist.__get__clip().onEnterFrame;
         delete this.boyTourist.__get__clip().onEnterFrame;
         delete this.mom1.__get__clip().onEnterFrame;
         delete this.mom2.__get__clip().onEnterFrame;
         delete this.willy.__get__clip().onEnterFrame;
         delete this.larry.__get__clip().onEnterFrame;
         delete this.dakota.__get__clip().onEnterFrame;
         this.hipDad.__get__clip()._visible = this.hipMom.__get__clip()._visible = this.girlTourist.__get__clip()._visible = this.boyTourist.__get__clip()._visible = this.mom1.__get__clip()._visible = this.mom2.__get__clip()._visible = this.willy.__get__clip()._visible = this.larry.__get__clip()._visible = this.dakota.__get__clip()._visible = this.critic1.__get__clip()._visible = this.critic2.__get__clip()._visible = this.critic3.__get__clip()._visible = false;
         this.__get__sceneContainer().useFilmReels = Delegate.create(this, this.useFilmReels);
         this.__get__sceneContainer().finishMovieAgain = Delegate.create(this, this.finishMovieAgain);
      }
      else
      {
         this.hipDad.__get__clip()._xscale = this.hipMom.__get__clip()._xscale = this.girlTourist.__get__clip()._xscale = this.boyTourist.__get__clip()._xscale = this.mom1.__get__clip()._xscale = this.mom2.__get__clip()._xscale = this.willy.__get__clip()._xscale = this.larry.__get__clip()._xscale = this.dakota.__get__clip()._xscale = this.critic1.__get__clip()._xscale = this.critic2.__get__clip()._xscale = this.critic3.__get__clip()._xscale = -100;
         this.hipDad.__get__clip().interaction = this.hipMom.__get__clip().interaction = this.girlTourist.__get__clip().interaction = this.boyTourist.__get__clip().interaction = this.mom1.__get__clip().interaction = this.mom2.__get__clip().interaction = this.willy.__get__clip().interaction = this.larry.__get__clip().interaction = this.dakota.__get__clip().interaction = this.critic1.__get__clip().interaction = this.critic2.__get__clip().interaction = this.critic3.__get__clip().interaction = "phrase";
         this.hipDad.__get__clip().action("sit");
         this.hipMom.__get__clip().action("sit");
         this.girlTourist.__get__clip().action("sit");
         this.boyTourist.__get__clip().action("sit");
         this.mom1.__get__clip().action("sit");
         this.mom2.__get__clip().action("sit");
         this.willy.__get__clip().action("sit");
         this.larry.__get__clip().action("sit");
         this.dakota.__get__clip().action("sit");
         this.hipDad.__get__clip()._rotation -= 20;
         this.hipDad.__get__clip().avatar.head._rotation -= 20;
         this.hipMom.__get__clip()._rotation -= 20;
         this.hipMom.__get__clip().avatar.head._rotation -= 20;
         this.girlTourist.__get__clip()._rotation -= 20;
         this.girlTourist.__get__clip().avatar.head._rotation -= 20;
         this.boyTourist.__get__clip()._rotation -= 20;
         this.boyTourist.__get__clip().avatar.head._rotation -= 20;
         this.mom1.__get__clip()._rotation -= 20;
         this.mom1.__get__clip().avatar.head._rotation -= 20;
         this.mom2.__get__clip()._rotation -= 20;
         this.mom2.__get__clip().avatar.head._rotation -= 20;
         this.willy.__get__clip()._rotation -= 20;
         this.willy.__get__clip().avatar.head._rotation -= 20;
         this.larry.__get__clip()._rotation -= 20;
         this.larry.__get__clip().avatar.head._rotation -= 20;
         this.dakota.__get__clip()._rotation -= 20;
         this.dakota.__get__clip().avatar.head._rotation -= 20;
         this.hipDad.__get__clip().isMasked = true;
         this.hipMom.__get__clip().isMasked = true;
         this.girlTourist.__get__clip().isMasked = true;
         this.boyTourist.__get__clip().isMasked = true;
         this.mom1.__get__clip().isMasked = true;
         this.mom2.__get__clip().isMasked = true;
         this.willy.__get__clip().isMasked = true;
         this.larry.__get__clip().isMasked = true;
         this.dakota.__get__clip().isMasked = true;
         this.critic1.__get__clip().isMasked = true;
         this.critic2.__get__clip().isMasked = true;
         this.critic3.__get__clip().isMasked = true;
         this.hipDad.__get__clip().talkyText = "I can't wait... like,\nI seriously can't wait...";
         this.hipMom.__get__clip().talkyText = "So exciting!";
         this.girlTourist.__get__clip().talkyText = "It's just like\nI read about!";
         this.boyTourist.__get__clip().talkyText = "I could sleep pretty\nwell in this chair.";
         this.mom1.__get__clip().talkyText = "This is what we've\nbeen waiting for!";
         this.mom2.__get__clip().talkyText = "I wish this would\nstart already.";
         this.willy.__get__clip().talkyText = "I still get butterflies!";
         this.larry.__get__clip().talkyText = "Good show, good show!";
         this.dakota.__get__clip().talkyText = "Are you talking to me?";
         this.critic1.__get__clip().onPress = Delegate.create(this, this.criticTalk1);
         this.critic2.__get__clip().onPress = Delegate.create(this, this.criticTalk2);
         this.critic3.__get__clip().onPress = Delegate.create(this, this.criticTalk3);
         super.__get__timer().setTimer(2, Delegate.create(this, this.criticOpening1));
         this.__get__sceneContainer().useFilmReels = Delegate.create(this, this.useFilmReels);
         this.__get__sceneContainer().finishMovie = Delegate.create(this, this.finishMovie);
         this.__get__sceneContainer().finishMovieAgain = Delegate.create(this, this.finishMovieAgain);
         this.setupProjector();
      }
   }
   function setupProjector()
   {
      this.__get__sceneContainer().projection.onRollOver = _root.useArrow;
      this.__get__sceneContainer().projection.onPress = Delegate.create(this, this.sayProjectionLine);
   }
   function sayProjectionLine()
   {
      _root.manualSay(this._player.__get__clip(), "Time for the big premiere!\nI just need to load the film.");
   }
   function criticTalk1()
   {
      _root.manualSay(this.critic1.__get__clip(), "The back row is the best\nplace to sit. Only an imbecile\nwould think otherwise.");
   }
   function criticTalk2()
   {
      _root.manualSay(this.critic2.__get__clip(), "How did I end up\nbetween these two\nbickering critics?");
   }
   function criticTalk3()
   {
      _root.manualSay(this.critic3.__get__clip(), "The front row is the best\nplace to sit. Anyone who thinks\notherwise is a fool.");
   }
   function criticOpening1()
   {
      this.__set__blockInput(true);
      this.__set__cameraTarget(this.critic1);
      _root.manualSay(this.critic1.__get__clip(), "Carson Willis hasn’t made\na good movie in years!");
      this.critic1.__get__clip().sayFunction = Delegate.create(this, this.criticOpening2);
   }
   function criticOpening2()
   {
      delete this.critic1.__get__clip().sayFunction;
      this.__set__cameraTarget(this.critic2);
      _root.manualSay(this.critic2.__get__clip(), "Carson Willis hasn’t made\nany movie in years.");
      this.critic2.__get__clip().sayFunction = Delegate.create(this, this.criticOpening3);
   }
   function criticOpening3()
   {
      delete this.critic2.__get__clip().sayFunction;
      this.__set__cameraTarget(this.critic3);
      _root.manualSay(this.critic3.__get__clip(), "Hey, free popcorn\nis free popcorn.");
      this.critic3.__get__clip().sayFunction = Delegate.create(this, this.criticOpening4);
   }
   function criticOpening4()
   {
      delete this.critic3.__get__clip().sayFunction;
      this.__set__blockInput(false);
      this.__set__cameraTarget(this._player.clip);
   }
   function finishMovieAgain()
   {
      _root.closePopup();
      this.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.lightsOn);
      this.__set__blockInput(false);
      this.__set__cameraTarget(this._player.clip);
   }
   function finishMovie()
   {
      this.__set__blockInput(true);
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
            break;
      }
   }
   function afterMovie1_1()
   {
      this.__set__cameraTarget(this.hipDad);
      this.sayPhrase(this.hipDad.__get__clip(), "Ha, ha, ha!");
      this.hipDad.__get__clip().sayFunction = Delegate.create(this, this.afterMovie1_2);
   }
   function afterMovie1_2()
   {
      delete this.hipDad.__get__clip().manualSay;
      this.sayPhrase(this.hipMom.__get__clip(), "You thought that was funny?");
      this.hipMom.__get__clip().sayFunction = Delegate.create(this, this.afterMovie1_3);
   }
   function afterMovie1_3()
   {
      delete this.hipMom.__get__clip().manualSay;
      this.sayPhrase(this.hipDad.__get__clip(), "What? No, of course not.");
      this.hipDad.__get__clip().sayFunction = Delegate.create(this, this.afterMovie1_4);
   }
   function afterMovie1_4()
   {
      delete this.hipDad.__get__clip().manualSay;
      this.sayPhrase(this.hipDad.__get__clip(), "Heh, heh.");
      this.hipDad.__get__clip().sayFunction = Delegate.create(this, this.afterMovie1_5);
   }
   function afterMovie1_5()
   {
      delete this.hipDad.__get__clip().manualSay;
      this.currentMovie = 2;
      super.__get__timer().setTimer(2, Delegate.create(this, this.afterMovie1_6));
   }
   function afterMovie1_6()
   {
      super.popup("Backlot/moviePlayer.swf", false, false);
   }
   function afterMovie2_1()
   {
      this.__set__cameraTarget(this.girlTourist);
      this.sayPhrase(this.girlTourist.__get__clip(), "Gee Whillikers! I did\nnot see that coming.");
      this.girlTourist.__get__clip().sayFunction = Delegate.create(this, this.afterMovie2_2);
   }
   function afterMovie2_2()
   {
      delete this.girlTourist.__get__clip().manualSay;
      this.sayPhrase(this.boyTourist.__get__clip(), "Thank goodness I brought\nmy heart medication!");
      this.boyTourist.__get__clip().sayFunction = Delegate.create(this, this.afterMovie2_3);
   }
   function afterMovie2_3()
   {
      delete this.boyTourist.__get__clip().manualSay;
      this.currentMovie = 3;
      super.__get__timer().setTimer(2, Delegate.create(this, this.afterMovie2_4));
   }
   function afterMovie2_4()
   {
      super.popup("Backlot/moviePlayer.swf", false, false);
   }
   function afterMovie3_1()
   {
      this.__set__cameraTarget(this.willy);
      this.sayPhrase(this.willy.__get__clip(), "Wonderful performance, old bean.\nA star turn.");
      this.willy.__get__clip().sayFunction = Delegate.create(this, this.afterMovie3_2);
   }
   function afterMovie3_2()
   {
      delete this.willy.__get__clip().manualSay;
      this.sayPhrase(this.larry.__get__clip(), "It helps to work with an\nactor as great as you!");
      this.larry.__get__clip().sayFunction = Delegate.create(this, this.afterMovie3_3);
   }
   function afterMovie3_3()
   {
      delete this.larry.__get__clip().manualSay;
      this.currentMovie = 4;
      super.__get__timer().setTimer(2, Delegate.create(this, this.afterMovie3_4));
   }
   function afterMovie3_4()
   {
      super.popup("Backlot/moviePlayer.swf", false, false);
   }
   function afterMovie4_1()
   {
      this.walkOut();
      this.__set__cameraTarget(this.mom1);
      this.sayPhrase(this.mom1.__get__clip(), "That monkey...\nhe was so brave.");
      this.mom1.__get__clip().sayFunction = Delegate.create(this, this.afterMovie4_2);
   }
   function afterMovie4_2()
   {
      delete this.mom1.__get__clip().manualSay;
      this.sayPhrase(this.mom2.__get__clip(), "See that, honey? That's\nhow you connect with an audience\n-- just like the gorilla did.");
      this.mom2.__get__clip().sayFunction = Delegate.create(this, this.afterMovie4_3);
      this._player.__get__clip().avatar.completeEvent("backlot_sawMovie");
   }
   function afterMovie4_3()
   {
      this.momsWalkOut();
      delete this.mom2.__get__clip().manualSay;
      this.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.lightsOn);
      this.__set__blockInput(false);
      this.__set__cameraTarget(this._player.clip);
   }
   function walkOut()
   {
      this.__get__sceneContainer().chairs._visible = false;
      this.__get__sceneContainer().smChairs._visible = true;
      this.__get__sceneContainer().balconies._visible = true;
      this.critic1.__get__clip()._visible = false;
      delete this.critic1.__get__clip().onEnterFrame;
      delete this.critic1.__get__clip().onRollOver;
      delete this.critic1.__get__clip().onPress;
      this.critic2.__get__clip()._visible = false;
      delete this.critic2.__get__clip().onEnterFrame;
      delete this.critic2.__get__clip().onRollOver;
      delete this.critic2.__get__clip().onPress;
      this.critic3.__get__clip()._visible = false;
      delete this.critic3.__get__clip().onEnterFrame;
      delete this.critic3.__get__clip().onRollOver;
      delete this.critic3.__get__clip().onPress;
      this.hipDad.__get__clip()._visible = false;
      delete this.hipDad.__get__clip().onEnterFrame;
      delete this.hipDad.__get__clip().onRollOver;
      delete this.hipDad.__get__clip().onPress;
      this.hipMom.__get__clip()._visible = false;
      delete this.hipMom.__get__clip().onEnterFrame;
      delete this.hipMom.__get__clip().onRollOver;
      delete this.hipMom.__get__clip().onPress;
      delete this.girlTourist.__get__clip().onRollOver;
      delete this.girlTourist.__get__clip().onPress;
      delete this.boyTourist.__get__clip().onRollOver;
      delete this.boyTourist.__get__clip().onPress;
      delete this.mom1.__get__clip().onRollOver;
      delete this.mom1.__get__clip().onPress;
      delete this.mom2.__get__clip().onRollOver;
      delete this.mom2.__get__clip().onPress;
      delete this.willy.__get__clip().onRollOver;
      delete this.willy.__get__clip().onPress;
      delete this.larry.__get__clip().onRollOver;
      delete this.larry.__get__clip().onPress;
      delete this.dakota.__get__clip().onRollOver;
      delete this.dakota.__get__clip().onPress;
      this.girlTourist.__get__clip().checkHits = true;
      this.girlTourist.moveToPoint(new flash.geom.Point(256, 674));
      this.girlTourist.__get__clip()._rotation += 20;
      this.girlTourist.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.girlTourist, "_girlTourist", "ReachedPoint", Delegate.create(this, this.hideGirlTourist));
      this.boyTourist.__get__clip().checkHits = true;
      this.boyTourist.moveToPoint(new flash.geom.Point(256, 674));
      this.boyTourist.__get__clip()._rotation += 20;
      this.boyTourist.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.boyTourist, "_boyTourist", "ReachedPoint", Delegate.create(this, this.hideBoyTourist));
      this.willy.__get__clip().checkHits = true;
      this.willy.moveToPoint(new flash.geom.Point(256, 674));
      this.willy.__get__clip()._rotation += 20;
      this.willy.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.willy, "_willy", "ReachedPoint", Delegate.create(this, this.hideWilly));
      this.larry.__get__clip().checkHits = true;
      this.larry.moveToPoint(new flash.geom.Point(256, 674));
      this.larry.__get__clip()._rotation += 20;
      this.larry.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.larry, "_larry", "ReachedPoint", Delegate.create(this, this.hideLarry));
   }
   function momsWalkOut()
   {
      this.__get__sceneContainer().smChairs._visible = false;
      this.mom1.__get__clip().checkHits = true;
      this.mom1.moveToPoint(new flash.geom.Point(256, 674));
      this.mom1.__get__clip()._rotation += 20;
      this.mom1.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.mom1, "_mom1", "ReachedPoint", Delegate.create(this, this.hideMom1));
      this.mom2.__get__clip().checkHits = true;
      this.mom2.moveToPoint(new flash.geom.Point(256, 674));
      this.mom2.__get__clip()._rotation += 20;
      this.mom2.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.mom2, "_mom2", "ReachedPoint", Delegate.create(this, this.hideMom2));
      this.dakota.__get__clip().checkHits = true;
      this.dakota.moveToPoint(new flash.geom.Point(256, 674));
      this.dakota.__get__clip()._rotation += 20;
      this.dakota.__get__clip().avatar.head._rotation += 20;
      super.__get__eventManager().add(this.dakota, "_dakota", "ReachedPoint", Delegate.create(this, this.hideDakota));
   }
   function hideMom1()
   {
      super.__get__eventManager().remove(this.mom1, "_mom1", "ReachedPoint");
      this.mom1.__get__clip()._visible = false;
      delete this.mom1.__get__clip().onEnterFrame;
   }
   function hideMom2()
   {
      super.__get__eventManager().remove(this.mom2, "_mom2", "ReachedPoint");
      this.mom2.__get__clip()._visible = false;
      delete this.mom2.__get__clip().onEnterFrame;
   }
   function hideDakota()
   {
      super.__get__eventManager().remove(this.dakota, "_dakota", "ReachedPoint");
      this.dakota.__get__clip()._visible = false;
      delete this.dakota.__get__clip().onEnterFrame;
   }
   function hideGirlTourist()
   {
      super.__get__eventManager().remove(this.girlTourist, "_girlTourist", "ReachedPoint");
      this.girlTourist.__get__clip()._visible = false;
      delete this.girlTourist.__get__clip().onEnterFrame;
   }
   function hideBoyTourist()
   {
      super.__get__eventManager().remove(this.boyTourist, "_boyTourist", "ReachedPoint");
      this.boyTourist.__get__clip()._visible = false;
      delete this.boyTourist.__get__clip().onEnterFrame;
   }
   function hideWilly()
   {
      super.__get__eventManager().remove(this.willy, "_willy", "ReachedPoint");
      this.willy.__get__clip()._visible = false;
      delete this.willy.__get__clip().onEnterFrame;
   }
   function hideLarry()
   {
      super.__get__eventManager().remove(this.larry, "_larry", "ReachedPoint");
      this.larry.__get__clip()._visible = false;
      delete this.larry.__get__clip().onEnterFrame;
   }
   function useFilmReels()
   {
      if(this._player.__get__clip()._x < 400 && this._player.__get__clip()._y < 350)
      {
         this._player.moveToPoint(new flash.geom.Point(120, 316));
         super.__get__eventManager().add(this._player, "_player", "ReachedPoint", Delegate.create(this, this.loadReels));
      }
      else
      {
         _root.manualSay(this._player.__get__clip(), "I can't use this here.");
      }
   }
   function loadReels()
   {
      super.__get__eventManager().remove(this._player, "_player", "ReachedPoint");
      this._player.__get__clip()._xscale = -this._player.__get__clip().charScale;
      _root.pickedItem = this.filmReelsNum;
      _root.giveTarget = this.projector.clip;
      _root.popup("givecard.swf");
      super.__get__timer().setTimer(4, Delegate.create(this, this.readyStartMovie));
   }
   function readyStartMovie()
   {
      this.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.startMovie);
   }
   function startMovie()
   {
      delete this.projector.__get__clip().onEnterFrame;
      if(this.__get__sceneContainer().darkness._alpha < 50)
      {
         this.__get__sceneContainer().darkness._alpha++;
      }
      else
      {
         delete this.__get__sceneContainer().onEnterFrame;
         super.popup("Backlot/moviePlayer.swf", false, false);
      }
   }
   function lightsOn()
   {
      if(this.__get__sceneContainer().darkness._alpha > 0)
      {
         this.__get__sceneContainer().darkness._alpha--;
      }
      else
      {
         delete this.__get__sceneContainer().onEnterFrame;
      }
   }
   function sayPhrase(npc, line)
   {
      _root.manualSay(npc, line);
      npc.action("sitstart");
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
