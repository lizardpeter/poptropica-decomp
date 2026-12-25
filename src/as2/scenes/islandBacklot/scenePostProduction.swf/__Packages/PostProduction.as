class PostProduction extends BacklotScene
{
   var FINISHED_REEL_NUM = 747;
   function PostProduction(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(560);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Post Production Suite");
      super.__set__roomNo(795);
      this._carsonSaidFilmingComplete = false;
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._carson = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16441545, 6710886, "squint", 69, "bl_carson", 1, "bl_carson", "bl_carson", "bl_carson", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function checkMinigameInteractivity()
   {
      this.setEditingBayInteractive(!super.__get__avatar().checkEvent("backlot_completedEditing"));
      this.setFoleyInteractive(!super.__get__avatar().checkEvent("backlot_completedFoley"));
   }
   function setEditingBayInteractive(b)
   {
      if(b)
      {
         super.__get__sceneContainer().editingBay.onRollOver = _root.useArrow;
         super.__get__sceneContainer().editingBay.onRelease = Delegate.create(this, this.onEditingBayRelease);
      }
      else
      {
         delete super.__get__sceneContainer().editingBay.onRollOver;
         delete super.__get__sceneContainer().editingBay.onRelease;
      }
   }
   function setFoleyInteractive(b)
   {
      if(b)
      {
         super.__get__sceneContainer().foleyClickZone.onRollOver = _root.useArrow;
         super.__get__sceneContainer().foleyClickZone.onRelease = Delegate.create(this, this.onFoleyRelease);
      }
      else
      {
         delete super.__get__sceneContainer().foleyClickZone.onRollOver;
         delete super.__get__sceneContainer().foleyClickZone.onRelease;
      }
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._carson.__get__clip().interaction = "phrase";
      var _loc7_ = ["dummy0", "backlot_completeSoundstage1", "backlot_completeSoundstage2", "backlot_didWesternFilm", "backlot_completeSoundstage4"];
      var _loc5_ = [];
      for(var _loc4_ = 1; _loc4_ <= 4; _loc4_++)
      {
         if(!super.__get__avatar().checkEvent(_loc7_[_loc4_]))
         {
            _loc5_.push(_loc4_);
         }
      }
      trace("[PostProduction] scenesNotCompleted:" + _loc5_);
      if(_loc5_.length == 0)
      {
         this.checkCarsonDialog();
      }
      else
      {
         _loc6_ = "You need to complete \n Soundstage";
         if(_loc5_.length > 1)
         {
            _loc6_ += "s";
         }
         for(_loc3_ = 0; _loc3_ < _loc5_.length; _loc3_++)
         {
            _loc6_ += " " + _loc5_[_loc3_];
            if(_loc3_ < _loc5_.length - 1)
            {
               if(_loc3_ == _loc5_.length - 2)
               {
                  _loc6_ += " and";
               }
               else
               {
                  _loc6_ += ", ";
               }
            }
         }
         _loc6_ += " \nfirst before going\n into post-production.";
         this._carson.__get__clip().talkyText = _loc6_;
      }
      if(super.__get__avatar().checkItem(this.medallionNum))
      {
         this._carson.destroy();
      }
   }
   function checkCarsonDialog()
   {
      trace("[PostProduction] events:" + super.__get__avatar().checkEvent("backlot_completedEditing") + " ," + super.__get__avatar().checkEvent("backlot_completedFoley"));
      var _loc3_ = String(super.__get__avatar().checkEvent("backlot_completedEditing")) + String(super.__get__avatar().checkEvent("backlot_completedFoley"));
      switch(_loc3_)
      {
         case "truetrue":
            this._carson.__get__clip().talkyText = "My masterpiece, finished\n at last. Will you take\n the film to the theater?\n I have... other\n business to attend to.";
            this._carson.__get__clip().targetFunction = Delegate.create(this, this.timeOutGame);
            this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayMasterpieceDone);
            this._bothGamesComplete = true;
            break;
         case "truefalse":
            this._carson.__get__clip().talkyText = "Now, to add sound.";
            this._carson.__get__clip().targetFunction = Delegate.create(this, this.timeOutGame);
            this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonAddSoundSayDone);
            break;
         case "falsetrue":
            this._carson.__get__clip().talkyText = "Now to excise some\n of these continuity\n errors.";
            this._carson.__get__clip().targetFunction = Delegate.create(this, this.timeOutGame);
            this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayMustEditDone);
            break;
         case "falsefalse":
            if(!this._carsonSaidFilmingComplete)
            {
               this._carson.__get__clip().talkyText = "Filming is only\n the first step. \nWe've still got work\n to do to finish\n the movie!";
               this._carson.__get__clip().targetFunction = Delegate.create(this, this.timeOutGame);
               this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayFilmingFirstStepDone);
               this._carsonSaidFilmingComplete = true;
            }
            else
            {
               this._carson.__get__clip().talkyText = "First, we must \nexcise some of these\n continuity errors.";
               this._carson.__get__clip().targetFunction = Delegate.create(this, this.timeOutGame);
               this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayMustEditDone);
            }
            break;
      }
      this.checkMinigameInteractivity();
   }
   function timeOutGame()
   {
      super.__set__blockInput(true);
   }
   function onCarsonSayMustEditDone()
   {
      this._carson.moveToPoint(new flash.geom.Point(160, this._carson.__get__y()));
      super.__get__eventManager().add(this._carson, "npc", "ReachedPoint", Delegate.create(this, this.onCarsonReachedEditor));
      delete this._carson.__get__clip().targetFunction;
      delete this._carson.__get__clip().sayFunction;
      super.__set__blockInput(false);
   }
   function onCarsonSayFilmingFirstStepDone()
   {
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayMustEditDone);
      _root.manualSay(this._carson.__get__clip(), "First, we must \nexcise some of these\n continuity errors.");
   }
   function onCarsonSayNeophyteComplete()
   {
      this._carson.moveToPoint(new flash.geom.Point(2200, this._carson.__get__y()));
      delete this._carson.__get__clip().targetFunction;
      delete this._carson.__get__clip().sayFunction;
      super.__set__blockInput(false);
   }
   function onCarsonReachedEditor()
   {
      this._eventManager.remove(this._carson, "npc", "ReachedPoint");
      this._carson.__get__clip()._xscale = -100;
   }
   function onEditingBayRelease()
   {
      super.popup("Backlot/FilmEditorPopup.swf", true, true);
      _root.closePopupFunction = Delegate.create(this, this.onEditingBayClosed);
      _root.takeClick._visible = false;
   }
   function onEditingBayClosed()
   {
      this.checkCarsonDialog();
   }
   function onFoleyPopupClosed()
   {
      if(super.__get__avatar().checkEvent("backlot_completedFoley"))
      {
         this._carson.moveToPoint(new flash.geom.Point(1800, this._carson.__get__y()));
         super.__get__eventManager().add(this._carson, "npc", "ReachedPoint", Delegate.create(this, this.onCarsonReachFoley));
      }
      this.checkMinigameInteractivity();
   }
   function onCarsonReachFoley()
   {
      this.checkCarsonDialog();
   }
   function onCarsonAddSoundSayDone()
   {
      delete this._carson.__get__clip().sayFunction;
      this._player.__get__clip().sayFunction = Delegate.create(this, this.carsonSayNeophyte);
      _root.manualSay(this._player.__get__clip(), "Didn’t we record\n the sound when we\n were filming?");
   }
   function onCarsonSayMasterpieceDone()
   {
      if(!super.__get__avatar().checkItem(this.FINISHED_REEL_NUM))
      {
         super.__get__avatar().getItem(this.FINISHED_REEL_NUM);
         _root.pickedItem = this.FINISHED_REEL_NUM;
         _root.popup("getcard.swf");
      }
      delete this._carson.__get__clip().targetFunction;
      delete this._carson.__get__clip().sayFunction;
      super.__set__blockInput(false);
   }
   function carsonSayNeophyte()
   {
      _root.manualSay(this._carson.__get__clip(), "I forget, you are a neophyte.\n No, we will add most of\n the audio effects now,\n so that we can make \nthem sound exactly as\nwe desire.");
      this._carson.__get__clip().sayFunction = Delegate.create(this, this.onCarsonSayNeophyteComplete);
      delete this._player.__get__clip().sayFunction;
   }
   function onFoleyRelease()
   {
      super.popup("Backlot/foleyGame.swf", true, true);
      _root.closePopupFunction = Delegate.create(this, this.onFoleyPopupClosed);
      _root.takeClick._visible = false;
   }
}
