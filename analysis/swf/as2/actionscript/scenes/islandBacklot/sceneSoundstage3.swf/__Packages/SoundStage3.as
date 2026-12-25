class SoundStage3 extends BacklotScene
{
   var _carson;
   var _larry;
   var _player;
   var _sofia;
   var _sofia2;
   var _trigger;
   var _willy;
   var _counter = 0;
   var _speed = 0;
   var _whiteHatNum = 745;
   var _blackHatNum = 746;
   var _sofiaText = "Grab the hats from upstairs and try to find\nthe right actors for the parts. There are plenty\nof actors milling around Sunrise Street.";
   function SoundStage3(container, base)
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
      super.baseGround = super.sceneContainer.char._y;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Soundstage3";
      super.roomNo = 793;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.stageVector,super.sceneContainer.stageBitmap,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._sofia = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(0,13806194,4536617,1,272,"astroprincess","bl_sofia","sears1","bl_sofia","bl_sofia",1,"clipboard",1,1),[0,0,0,0]);
      this._larry = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16441545,10066329,"casual",16,"shadow1b",1,"wwannouncer","mttwain","mttwain",1,1,"wwmarshal","wwmarshal"),[0,0,0,0]);
      this._willy = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,16506827,4536617,2,135,"rowboatman",1,"bl_villain","bartenderpub","mttownie02",1,1,1,"wwyounggun"),[0,0,0,0]);
      this._sofia2 = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(0,13806194,4536617,1,272,"astroprincess","bl_sofia","sears1","bl_sofia","bl_sofia",1,"clipboard",1,1),[0,0,0,0]);
      this._carson = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16441545,6710886,"squint",69,"bl_carson",1,"bl_carson","bl_carson","bl_carson",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._carson.clip._visible = false;
      this._carson.clip.interaction = "phrase";
      this._carson.clip.talkyText = "Meet me in post-production.";
      if(super.avatar.checkEvent("backlot_usedWhiteHat") && super.avatar.checkEvent("backlot_usedBlackHat"))
      {
         this._sofia.clip._visible = false;
         this._sofia2.clip.interaction = "phrase";
         if(super.avatar.checkEvent("backlot_didWesternFilm"))
         {
            this._sofia2.clip.talkyText = "Great work! Thanks\nfor your help.";
            this._trigger = this._sofia2.clip;
            if(super.avatar.checkEvent("backlot_completeSoundstage1") && super.avatar.checkEvent("backlot_completeSoundstage2") && super.avatar.checkEvent("backlot_completeSoundstage4"))
            {
               this._carson.clip._visible = true;
               this._trigger = this._carson.clip;
            }
         }
         else
         {
            this._sofia2.clip._xscale = -100;
            this._sofia2.clip.talkyText = "We need you to be the stunt coordinator.\nWhen we call for an effect, you set it off!";
            this._sofia2.clip.sayFunction = Delegate.create(this,this.fnStunts);
            this._sofia2.clip.targetFunction = Delegate.create(this,this.fnBlock);
         }
      }
      else
      {
         this._sofia.clip._xscale = -100;
         this._sofia2.clip._visible = false;
         if(!super.avatar.checkEvent("backlot_usedWhiteHat"))
         {
            this._larry.clip._visible = false;
         }
         if(!super.avatar.checkEvent("backlot_usedBlackHat"))
         {
            this._willy.clip._visible = false;
         }
      }
      this._larry.clip.interaction = "phrase";
      this._larry.clip.talkyText = "Finally, a heroic role!";
      this._willy.clip.interaction = "phrase";
      this._willy.clip.talkyText = "At last, a chance to\nshow my dark side!";
      if(super.avatar.checkEvent("backlot_didWesternFilm"))
      {
         this._larry.clip._xscale = -100;
         this._larry.clip.talkyText = "Whew! Real acting is\nharder than I remember.";
         this._willy.clip.talkyText = "I really connected with\nmy inner bad guy.";
      }
      else
      {
         this._larry.clip.talkyText = "Finally, a heroic role!";
         this._willy.clip.talkyText = "At last, a chance to\nshow my dark side!";
      }
      super.base.nextFrame();
   }
   function fnBlock()
   {
      super.blockInput = true;
   }
   function init()
   {
      super.sceneContainer.mcTrain._visible = false;
      if(this._trigger)
      {
         super.base.manualSay(this._trigger,this._trigger.talkyText);
      }
      if(super.avatar.checkEvent("backlot_madeTrainProp"))
      {
         this._sofia.clip.interaction = "phrase";
         this._sofia.clip.talkyText = this._sofiaText;
      }
      else
      {
         this._sofia.clip.interaction = "phrase";
         this._sofia.clip.talkyText = "The set builder\'s a no-show. Sift through\nthat pile of old props over there\nand try to get a prop train together.";
         super.sceneContainer.mcProps.onRollOver = super.base.useArrow;
         super.sceneContainer.mcProps.onRelease = Delegate.create(this,this.fnLoadTrainPuzzle);
      }
      if(super.avatar.checkEvent("backlot_usedWhiteHat") || super.avatar.checkItem(this._whiteHatNum))
      {
         super.sceneContainer.mcWhiteHat._visible = false;
      }
      else
      {
         super.sceneContainer.mcWhiteHat.onRollOver = super.base.useArrow;
         super.sceneContainer.mcWhiteHat.onRelease = Delegate.create(this,this.fnCollectWhiteHat);
      }
      if(super.avatar.checkEvent("backlot_usedBlackHat") || super.avatar.checkItem(this._blackHatNum))
      {
         super.sceneContainer.mcBlackHat._visible = false;
      }
      else
      {
         super.sceneContainer.mcBlackHat.onRollOver = super.base.useArrow;
         super.sceneContainer.mcBlackHat.onRelease = Delegate.create(this,this.fnCollectBlackHat);
      }
      if(!super.avatar.checkEvent("backlot_madeTrainProp"))
      {
         super.sceneContainer.mcWhiteHat._visible = false;
         super.sceneContainer.mcBlackHat._visible = false;
      }
   }
   function fnCollectWhiteHat()
   {
      super.sceneContainer.mcWhiteHat._visible = false;
      super.base.pickedItem = this._whiteHatNum;
      super.popup("getcard.swf");
      super.avatar.getItem(this._whiteHatNum);
   }
   function fnCollectBlackHat()
   {
      super.sceneContainer.mcBlackHat._visible = false;
      super.base.pickedItem = this._blackHatNum;
      super.popup("getcard.swf");
      super.avatar.getItem(this._blackHatNum);
   }
   function fnLoadTrainPuzzle()
   {
      super.popup("Backlot/PropAssemblyPopup.swf",true,false,true);
   }
   function fnAssembleProp()
   {
      super.blockInput = true;
      super.sceneContainer.mcProps._visible = false;
      super.sceneContainer.mcTrain._visible = true;
      super.sceneContainer.mcWhiteHat._visible = true;
      super.sceneContainer.mcBlackHat._visible = true;
      this._player.clip._x = 420;
      this._player.clip.targetHor = false;
      this._player.clip.speed = 0;
      this._player.clip.targetX = this._player.clip._x;
      this._player.clip.targetVer = false;
      this._player.clip.targetY = this._player.clip._y;
      super.sceneContainer.useTargetControl = false;
      this._player.clip.action("stand");
      if(this._player.clip._xscale > 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      this._sofia.clip.avatar.loadPart("item","brush");
      super.base.manualSay(this._player.clip,"This doesn\'t look like\na train at all!");
      this._player.clip.sayFunction = Delegate.create(this,this.fnSophiaSpeak);
   }
   function fnSophiaSpeak()
   {
      delete this._player.clip.sayFunction;
      super.base.manualSay(this._sofia.clip,"Nothing a fresh coat\nof paint can\'t fix.");
      this._sofia.clip.sayFunction = Delegate.create(this,this.fnSophiaWave);
   }
   function fnSophiaWave()
   {
      delete this._sofia.clip.sayFunction;
      this._sofia.clip.action("salute");
      super.sceneContainer.mcProps.onEnterFrame = Delegate.create(this,this.fnWait);
   }
   function fnWait()
   {
      this._counter++;
      if(this._counter == 5)
      {
         super.sceneContainer.mcTrain.gotoAndPlay("transition");
      }
      if(this._sofia.clip.charState != "action")
      {
         delete super.sceneContainer.mcProps.onEnterFrame;
         super.sceneContainer.mcProps.onEnterFrame = Delegate.create(this,this.fnMoveTrain);
      }
   }
   function fnMoveTrain()
   {
      this._speed += 0.5;
      super.sceneContainer.mcTrain._x -= this._speed;
      var _loc3_ = 0;
      while(_loc3_ != 11)
      {
         super.sceneContainer.mcTrain.finished["axis" + _loc3_]._rotation += this._speed * 3;
         _loc3_ = _loc3_ + 1;
      }
      if(super.sceneContainer.mcTrain._x < 0)
      {
         super.base.manualSay(this._sofia.clip,"See? Movie magic!\nBut we\'re not done yet.");
         this._sofia.clip.sayFunction = Delegate.create(this,this.fnSophia2ndDialog);
         delete super.sceneContainer.mcProps.onEnterFrame;
      }
      else if(super.sceneContainer.mcTrain._x < 600 && this._sofia.clip._xscale == -100)
      {
         this._sofia.clip._xscale = 100;
      }
   }
   function fnSophia2ndDialog()
   {
      delete this._sofia.clip.sayFunction;
      super.base.manualSay(this._sofia.clip,this._sofiaText);
      this._sofia.clip.sayFunction = Delegate.create(this,this.fnSophiaDone);
   }
   function fnSophiaDone()
   {
      super.blockInput = false;
      delete this._sofia.clip.sayFunction;
      this._sofia.clip.interaction = "phrase";
      this._sofia.clip.talkyText = this._sofiaText;
      super.avatar.completeEvent("backlot_madeTrainProp");
   }
   function fnStunts()
   {
      super.char.loadScene("Soundstage3Chase",484,451);
   }
}
