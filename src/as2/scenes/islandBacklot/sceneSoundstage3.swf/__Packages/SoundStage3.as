class SoundStage3 extends BacklotScene
{
   var _counter = 0;
   var _speed = 0;
   var _whiteHatNum = 745;
   var _blackHatNum = 746;
   var _sofiaText = "Grab the hats from upstairs and try to find\nthe right actors for the parts. There are plenty\nof actors milling around Sunrise Street.";
   function SoundStage3(container, base) /*: 4 3 2 */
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
      _loc3_._visible = false;
      super.__set__baseGround(super.__get__sceneContainer().char._y);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Soundstage3");
      super.__set__roomNo(793);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().stageVector, super.__get__sceneContainer().stageBitmap, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._sofia = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(0, 13806194, 4536617, 1, 272, "astroprincess", "bl_sofia", "sears1", "bl_sofia", "bl_sofia", 1, "clipboard", 1, 1), [0, 0, 0, 0]);
      this._larry = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16441545, 10066329, "casual", 16, "shadow1b", 1, "wwannouncer", "mttwain", "mttwain", 1, 1, "wwmarshal", "wwmarshal"), [0, 0, 0, 0]);
      this._willy = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 16506827, 4536617, 2, 135, "rowboatman", 1, "bl_villain", "bartenderpub", "mttownie02", 1, 1, 1, "wwyounggun"), [0, 0, 0, 0]);
      this._sofia2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(0, 13806194, 4536617, 1, 272, "astroprincess", "bl_sofia", "sears1", "bl_sofia", "bl_sofia", 1, "clipboard", 1, 1), [0, 0, 0, 0]);
      this._carson = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(1, 16441545, 6710886, "squint", 69, "bl_carson", 1, "bl_carson", "bl_carson", "bl_carson", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._carson.__get__clip()._visible = false;
      this._carson.__get__clip().interaction = "phrase";
      this._carson.__get__clip().talkyText = "Meet me in post-production.";
      if(super.__get__avatar().checkEvent("backlot_usedWhiteHat") && super.__get__avatar().checkEvent("backlot_usedBlackHat"))
      {
         this._sofia.__get__clip()._visible = false;
         this._sofia2.__get__clip().interaction = "phrase";
         if(super.__get__avatar().checkEvent("backlot_didWesternFilm"))
         {
            this._sofia2.__get__clip().talkyText = "Great work! Thanks\nfor your help.";
            this._trigger = this._sofia2.clip;
            if(super.__get__avatar().checkEvent("backlot_completeSoundstage1") && super.__get__avatar().checkEvent("backlot_completeSoundstage2") && super.__get__avatar().checkEvent("backlot_completeSoundstage4"))
            {
               this._carson.__get__clip()._visible = true;
               this._trigger = this._carson.clip;
            }
         }
         else
         {
            this._sofia2.__get__clip()._xscale = -100;
            this._sofia2.__get__clip().talkyText = "We need you to be the stunt coordinator.\nWhen we call for an effect, you set it off!";
            this._sofia2.__get__clip().sayFunction = Delegate.create(this, this.fnStunts);
            this._sofia2.__get__clip().targetFunction = Delegate.create(this, this.fnBlock);
         }
      }
      else
      {
         this._sofia.__get__clip()._xscale = -100;
         this._sofia2.__get__clip()._visible = false;
         if(!super.__get__avatar().checkEvent("backlot_usedWhiteHat"))
         {
            this._larry.__get__clip()._visible = false;
         }
         if(!super.__get__avatar().checkEvent("backlot_usedBlackHat"))
         {
            this._willy.__get__clip()._visible = false;
         }
      }
      this._larry.__get__clip().interaction = "phrase";
      this._larry.__get__clip().talkyText = "Finally, a heroic role!";
      this._willy.__get__clip().interaction = "phrase";
      this._willy.__get__clip().talkyText = "At last, a chance to\nshow my dark side!";
      if(super.__get__avatar().checkEvent("backlot_didWesternFilm"))
      {
         this._larry.__get__clip()._xscale = -100;
         this._larry.__get__clip().talkyText = "Whew! Real acting is\nharder than I remember.";
         this._willy.__get__clip().talkyText = "I really connected with\nmy inner bad guy.";
      }
      else
      {
         this._larry.__get__clip().talkyText = "Finally, a heroic role!";
         this._willy.__get__clip().talkyText = "At last, a chance to\nshow my dark side!";
      }
      super.__get__base().nextFrame();
   }
   function fnBlock()
   {
      super.__set__blockInput(true);
   }
   function init()
   {
      super.__get__sceneContainer().mcTrain._visible = false;
      if(this._trigger)
      {
         super.__get__base().manualSay(this._trigger, this._trigger.talkyText);
      }
      if(super.__get__avatar().checkEvent("backlot_madeTrainProp"))
      {
         this._sofia.__get__clip().interaction = "phrase";
         this._sofia.__get__clip().talkyText = this._sofiaText;
      }
      else
      {
         this._sofia.__get__clip().interaction = "phrase";
         this._sofia.__get__clip().talkyText = "The set builder's a no-show. Sift through\nthat pile of old props over there\nand try to get a prop train together.";
         super.__get__sceneContainer().mcProps.onRollOver = super.__get__base().useArrow;
         super.__get__sceneContainer().mcProps.onRelease = Delegate.create(this, this.fnLoadTrainPuzzle);
      }
      if(super.__get__avatar().checkEvent("backlot_usedWhiteHat") || super.__get__avatar().checkItem(this._whiteHatNum))
      {
         super.__get__sceneContainer().mcWhiteHat._visible = false;
      }
      else
      {
         super.__get__sceneContainer().mcWhiteHat.onRollOver = super.__get__base().useArrow;
         super.__get__sceneContainer().mcWhiteHat.onRelease = Delegate.create(this, this.fnCollectWhiteHat);
      }
      if(super.__get__avatar().checkEvent("backlot_usedBlackHat") || super.__get__avatar().checkItem(this._blackHatNum))
      {
         super.__get__sceneContainer().mcBlackHat._visible = false;
      }
      else
      {
         super.__get__sceneContainer().mcBlackHat.onRollOver = super.__get__base().useArrow;
         super.__get__sceneContainer().mcBlackHat.onRelease = Delegate.create(this, this.fnCollectBlackHat);
      }
      if(!super.__get__avatar().checkEvent("backlot_madeTrainProp"))
      {
         super.__get__sceneContainer().mcWhiteHat._visible = false;
         super.__get__sceneContainer().mcBlackHat._visible = false;
      }
   }
   function fnCollectWhiteHat()
   {
      super.__get__sceneContainer().mcWhiteHat._visible = false;
      super.__get__base().pickedItem = this._whiteHatNum;
      super.popup("getcard.swf");
      super.__get__avatar().getItem(this._whiteHatNum);
   }
   function fnCollectBlackHat()
   {
      super.__get__sceneContainer().mcBlackHat._visible = false;
      super.__get__base().pickedItem = this._blackHatNum;
      super.popup("getcard.swf");
      super.__get__avatar().getItem(this._blackHatNum);
   }
   function fnLoadTrainPuzzle()
   {
      super.popup("Backlot/PropAssemblyPopup.swf", true, false, true);
   }
   function fnAssembleProp()
   {
      super.__set__blockInput(true);
      super.__get__sceneContainer().mcProps._visible = false;
      super.__get__sceneContainer().mcTrain._visible = true;
      super.__get__sceneContainer().mcWhiteHat._visible = true;
      super.__get__sceneContainer().mcBlackHat._visible = true;
      this._player.__get__clip()._x = 420;
      this._player.__get__clip().targetHor = false;
      this._player.__get__clip().speed = 0;
      this._player.__get__clip().targetX = this._player.__get__clip()._x;
      this._player.__get__clip().targetVer = false;
      this._player.__get__clip().targetY = this._player.__get__clip()._y;
      super.__get__sceneContainer().useTargetControl = false;
      this._player.__get__clip().action("stand");
      if(this._player.__get__clip()._xscale > 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      this._sofia.__get__clip().avatar.loadPart("item", "brush");
      super.__get__base().manualSay(this._player.__get__clip(), "This doesn't look like\na train at all!");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.fnSophiaSpeak);
   }
   function fnSophiaSpeak()
   {
      delete this._player.__get__clip().sayFunction;
      super.__get__base().manualSay(this._sofia.__get__clip(), "Nothing a fresh coat\nof paint can't fix.");
      this._sofia.__get__clip().sayFunction = Delegate.create(this, this.fnSophiaWave);
   }
   function fnSophiaWave()
   {
      delete this._sofia.__get__clip().sayFunction;
      this._sofia.__get__clip().action("salute");
      super.__get__sceneContainer().mcProps.onEnterFrame = Delegate.create(this, this.fnWait);
   }
   function fnWait()
   {
      this._counter++;
      if(this._counter == 5)
      {
         super.__get__sceneContainer().mcTrain.gotoAndPlay("transition");
      }
      if(this._sofia.__get__clip().charState != "action")
      {
         delete super.__get__sceneContainer().mcProps.onEnterFrame;
         super.__get__sceneContainer().mcProps.onEnterFrame = Delegate.create(this, this.fnMoveTrain);
      }
   }
   function fnMoveTrain()
   {
      this._speed += 0.5;
      super.__get__sceneContainer().mcTrain._x -= this._speed;
      for(var _loc3_ = 0; _loc3_ != 11; _loc3_++)
      {
         super.__get__sceneContainer().mcTrain.finished["axis" + _loc3_]._rotation += this._speed * 3;
      }
      if(super.__get__sceneContainer().mcTrain._x < 0)
      {
         super.__get__base().manualSay(this._sofia.__get__clip(), "See? Movie magic!\nBut we're not done yet.");
         this._sofia.__get__clip().sayFunction = Delegate.create(this, this.fnSophia2ndDialog);
         delete super.__get__sceneContainer().mcProps.onEnterFrame;
      }
      else if(super.__get__sceneContainer().mcTrain._x < 600 && this._sofia.__get__clip()._xscale == -100)
      {
         this._sofia.__get__clip()._xscale = 100;
      }
   }
   function fnSophia2ndDialog()
   {
      delete this._sofia.__get__clip().sayFunction;
      super.__get__base().manualSay(this._sofia.__get__clip(), this._sofiaText);
      this._sofia.__get__clip().sayFunction = Delegate.create(this, this.fnSophiaDone);
   }
   function fnSophiaDone()
   {
      super.__set__blockInput(false);
      delete this._sofia.__get__clip().sayFunction;
      this._sofia.__get__clip().interaction = "phrase";
      this._sofia.__get__clip().talkyText = this._sofiaText;
      super.__get__avatar().completeEvent("backlot_madeTrainProp");
   }
   function fnStunts()
   {
      super.__get__char().loadScene("Soundstage3Chase", 484, 451);
   }
}
