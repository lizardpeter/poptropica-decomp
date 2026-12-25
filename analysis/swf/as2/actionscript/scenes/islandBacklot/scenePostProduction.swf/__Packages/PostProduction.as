class PostProduction extends BacklotScene
{
   var _bothGamesComplete;
   var _carson;
   var _carsonSaidFilmingComplete;
   var _eventManager;
   var _player;
   var FINISHED_REEL_NUM = 747;
   function PostProduction(container, base)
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
      _loc3_._visible = false;
      super.baseGround = 560;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Post Production Suite";
      super.roomNo = 795;
      this._carsonSaidFilmingComplete = false;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._carson = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16441545,6710886,"squint",69,"bl_carson",1,"bl_carson","bl_carson","bl_carson",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function checkMinigameInteractivity()
   {
      this.setEditingBayInteractive(!super.avatar.checkEvent("backlot_completedEditing"));
      this.setFoleyInteractive(!super.avatar.checkEvent("backlot_completedFoley"));
   }
   function setEditingBayInteractive(b)
   {
      if(b)
      {
         super.sceneContainer.editingBay.onRollOver = _root.useArrow;
         super.sceneContainer.editingBay.onRelease = Delegate.create(this,this.onEditingBayRelease);
      }
      else
      {
         delete super.sceneContainer.editingBay.onRollOver;
         delete super.sceneContainer.editingBay.onRelease;
      }
   }
   function setFoleyInteractive(b)
   {
      if(b)
      {
         super.sceneContainer.foleyClickZone.onRollOver = _root.useArrow;
         super.sceneContainer.foleyClickZone.onRelease = Delegate.create(this,this.onFoleyRelease);
      }
      else
      {
         delete super.sceneContainer.foleyClickZone.onRollOver;
         delete super.sceneContainer.foleyClickZone.onRelease;
      }
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._carson.clip.interaction = "phrase";
      var _loc7_ = ["dummy0","backlot_completeSoundstage1","backlot_completeSoundstage2","backlot_didWesternFilm","backlot_completeSoundstage4"];
      var _loc5_ = [];
      var _loc4_ = 1;
      while(_loc4_ <= 4)
      {
         if(!super.avatar.checkEvent(_loc7_[_loc4_]))
         {
            _loc5_.push(_loc4_);
         }
         _loc4_ = _loc4_ + 1;
      }
      trace("[PostProduction] scenesNotCompleted:" + _loc5_);
      var _loc6_;
      var _loc3_;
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
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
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
            _loc3_ = _loc3_ + 1;
         }
         _loc6_ += " \nfirst before going\n into post-production.";
         this._carson.clip.talkyText = _loc6_;
      }
      if(super.avatar.checkItem(this.medallionNum))
      {
         this._carson.destroy();
      }
   }
   function checkCarsonDialog()
   {
      trace("[PostProduction] events:" + super.avatar.checkEvent("backlot_completedEditing") + " ," + super.avatar.checkEvent("backlot_completedFoley"));
      var _loc3_ = String(super.avatar.checkEvent("backlot_completedEditing")) + String(super.avatar.checkEvent("backlot_completedFoley"));
      switch(_loc3_)
      {
         case "truetrue":
            this._carson.clip.talkyText = "My masterpiece, finished\n at last. Will you take\n the film to the theater?\n I have... other\n business to attend to.";
            this._carson.clip.targetFunction = Delegate.create(this,this.timeOutGame);
            this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayMasterpieceDone);
            this._bothGamesComplete = true;
            break;
         case "truefalse":
            this._carson.clip.talkyText = "Now, to add sound.";
            this._carson.clip.targetFunction = Delegate.create(this,this.timeOutGame);
            this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonAddSoundSayDone);
            break;
         case "falsetrue":
            this._carson.clip.talkyText = "Now to excise some\n of these continuity\n errors.";
            this._carson.clip.targetFunction = Delegate.create(this,this.timeOutGame);
            this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayMustEditDone);
            break;
         case "falsefalse":
            if(!this._carsonSaidFilmingComplete)
            {
               this._carson.clip.talkyText = "Filming is only\n the first step. \nWe\'ve still got work\n to do to finish\n the movie!";
               this._carson.clip.targetFunction = Delegate.create(this,this.timeOutGame);
               this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayFilmingFirstStepDone);
               this._carsonSaidFilmingComplete = true;
            }
            else
            {
               this._carson.clip.talkyText = "First, we must \nexcise some of these\n continuity errors.";
               this._carson.clip.targetFunction = Delegate.create(this,this.timeOutGame);
               this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayMustEditDone);
            }
      }
      this.checkMinigameInteractivity();
   }
   function timeOutGame()
   {
      super.blockInput = true;
   }
   function onCarsonSayMustEditDone()
   {
      this._carson.moveToPoint(new flash.geom.Point(160,this._carson.y));
      super.eventManager.add(this._carson,"npc","ReachedPoint",Delegate.create(this,this.onCarsonReachedEditor));
      delete this._carson.clip.targetFunction;
      delete this._carson.clip.sayFunction;
      super.blockInput = false;
   }
   function onCarsonSayFilmingFirstStepDone()
   {
      this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayMustEditDone);
      _root.manualSay(this._carson.clip,"First, we must \nexcise some of these\n continuity errors.");
   }
   function onCarsonSayNeophyteComplete()
   {
      this._carson.moveToPoint(new flash.geom.Point(2200,this._carson.y));
      delete this._carson.clip.targetFunction;
      delete this._carson.clip.sayFunction;
      super.blockInput = false;
   }
   function onCarsonReachedEditor()
   {
      this._eventManager.remove(this._carson,"npc","ReachedPoint");
      this._carson.clip._xscale = -100;
   }
   function onEditingBayRelease()
   {
      super.popup("Backlot/FilmEditorPopup.swf",true,true);
      _root.closePopupFunction = Delegate.create(this,this.onEditingBayClosed);
      _root.takeClick._visible = false;
   }
   function onEditingBayClosed()
   {
      this.checkCarsonDialog();
   }
   function onFoleyPopupClosed()
   {
      if(super.avatar.checkEvent("backlot_completedFoley"))
      {
         this._carson.moveToPoint(new flash.geom.Point(1800,this._carson.y));
         super.eventManager.add(this._carson,"npc","ReachedPoint",Delegate.create(this,this.onCarsonReachFoley));
      }
      this.checkMinigameInteractivity();
   }
   function onCarsonReachFoley()
   {
      this.checkCarsonDialog();
   }
   function onCarsonAddSoundSayDone()
   {
      delete this._carson.clip.sayFunction;
      this._player.clip.sayFunction = Delegate.create(this,this.carsonSayNeophyte);
      _root.manualSay(this._player.clip,"Didn’t we record\n the sound when we\n were filming?");
   }
   function onCarsonSayMasterpieceDone()
   {
      if(!super.avatar.checkItem(this.FINISHED_REEL_NUM))
      {
         super.avatar.getItem(this.FINISHED_REEL_NUM);
         _root.pickedItem = this.FINISHED_REEL_NUM;
         _root.popup("getcard.swf");
      }
      delete this._carson.clip.targetFunction;
      delete this._carson.clip.sayFunction;
      super.blockInput = false;
   }
   function carsonSayNeophyte()
   {
      _root.manualSay(this._carson.clip,"I forget, you are a neophyte.\n No, we will add most of\n the audio effects now,\n so that we can make \nthem sound exactly as\nwe desire.");
      this._carson.clip.sayFunction = Delegate.create(this,this.onCarsonSayNeophyteComplete);
      delete this._player.clip.sayFunction;
   }
   function onFoleyRelease()
   {
      super.popup("Backlot/foleyGame.swf",true,true);
      _root.closePopupFunction = Delegate.create(this,this.onFoleyPopupClosed);
      _root.takeClick._visible = false;
   }
}
