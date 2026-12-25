class Manager
{
   var _background;
   var _changeCounter1;
   var _changeCounter2;
   var _changeCounter3;
   var _changeCounterTextFormat;
   var _complexPipe1;
   var _complexPipe2;
   var _complexPipe3;
   var _connectorKey;
   var _currentPhase;
   var _gameContainer;
   var _inputGauge;
   var _inputValue;
   var _loadingClip;
   var _mainGrid;
   var _mainWheel;
   var _mainWheelShadow;
   var _objectManager;
   var _outputGauge;
   var _outputValue;
   var _pauseCounter;
   var _takeClick;
   var _targetValue;
   static var _PHASE_PRE_TURN = 0;
   static var _PHASE_INITIAL_PAUSE = 1;
   static var _PHASE_PIPE_1 = 2;
   static var _PHASE_INPUT_GAUGE = 3;
   static var _PHASE_PIPE_2 = 4;
   static var _PHASE_IN_PUZZLE = 5;
   static var _PHASE_OUTPUT_GAUGE = 6;
   static var _PHASE_PIPE_3 = 7;
   static var _PHASE_FINAL_PAUSE = 8;
   static var _PHASE_SUCCESS = 9;
   static var _PHASE_FAILURE = 10;
   static var _PHASE_EXIT_GAME = 11;
   static var _MINIMUM_WHEEL_SPEED = 0.1;
   static var _EMERGENCY_LEFT_SHIFT = 15;
   function Manager(container)
   {
      this._objectManager = new ObjectManager();
      this._pauseCounter = 0;
      this._gameContainer = container;
      this._connectorKey = this._gameContainer.createEmptyMovieClip("connectorKeyMC",this._gameContainer.getNextHighestDepth());
      switch(_root.steamBatteryNum)
      {
         case 3:
            this._connectorKey.attachMovie("keyAttachment3","connectorKeyAttachedMC",this._connectorKey.getNextHighestDepth());
            break;
         case 2:
            this._connectorKey.attachMovie("keyAttachment2","connectorKeyAttachedMC",this._connectorKey.getNextHighestDepth());
            break;
         case 1:
         default:
            this._connectorKey.attachMovie("keyAttachment1","connectorKeyAttachedMC",this._connectorKey.getNextHighestDepth());
      }
      this._connectorKey._x = 585 - _EMERGENCY_LEFT_SHIFT;
      this._connectorKey._y = 280;
      this._background = this._gameContainer.createEmptyMovieClip("backgroundMC",this._gameContainer.getNextHighestDepth());
      this._background.attachMovie("sbBackground","backgroundImageMC",this._background.getNextHighestDepth());
      this._background._x -= _EMERGENCY_LEFT_SHIFT;
      this._takeClick = this._gameContainer.createEmptyMovieClip("takeClickMC",this._gameContainer.getNextHighestDepth());
      this._takeClick.lineStyle(0,0,0);
      this._takeClick.moveTo(0,0);
      this._takeClick.beginFill(0,0);
      this._takeClick.lineTo(640,0);
      this._takeClick.lineTo(640,480);
      this._takeClick.lineTo(0,480);
      this._takeClick.lineTo(0,0);
      this._takeClick.onRollOver = Delegate.create(this,this.takeClickHandler);
      this._mainWheelShadow = new WheelShadow(this._gameContainer,this._objectManager.getNewObjectID());
      this._mainWheel = new Wheel(this._gameContainer,this._objectManager.getNewObjectID(),60,110 - _EMERGENCY_LEFT_SHIFT,105);
      this._mainWheelShadow.updateWheelLocation(this._mainWheel.getWheelLocation());
      this._complexPipe1 = new ComplexPipe(this._gameContainer,this._objectManager.getNewObjectID(),"lib.pipeMain1.png","lib.pipeTinted1.png",false);
      this._complexPipe1.setLocation(76 - _EMERGENCY_LEFT_SHIFT,183);
      this._complexPipe2 = new ComplexPipe(this._gameContainer,this._objectManager.getNewObjectID(),"lib.pipeMain2.png","lib.pipeTinted2.png",true);
      this._complexPipe2.setLocation(117 - _EMERGENCY_LEFT_SHIFT,267);
      this._complexPipe3 = new ComplexPipe(this._gameContainer,this._objectManager.getNewObjectID(),"lib.pipeMain3.png","lib.pipeTinted3.png",true);
      this._complexPipe3.setLocation(517 - _EMERGENCY_LEFT_SHIFT,267);
      this._mainGrid = new HexGrid(this._gameContainer,this._objectManager.getNewObjectID(),6,5);
      this._mainGrid.setLocation(140 - _EMERGENCY_LEFT_SHIFT,143);
      this._inputGauge = new Gauge(this._gameContainer,this._objectManager.getNewObjectID(),0,20);
      this._inputGauge.setLocation(36 - _EMERGENCY_LEFT_SHIFT,229);
      this._outputGauge = new Gauge(this._gameContainer,this._objectManager.getNewObjectID(),0,20);
      this._outputGauge.setLocation(490 - _EMERGENCY_LEFT_SHIFT,229);
      this._outputGauge.showTargetLine();
      this.initValues();
      this._currentPhase = _PHASE_PRE_TURN;
      this._changeCounterTextFormat = new TextFormat("lib.ItaliaITCbyBT-Bold.ttf",18,6445111,null,null,null,null,null,"center");
      this._changeCounter1 = this._gameContainer.createTextField("changeCounter1TF",this._gameContainer.getNextHighestDepth(),278,437,21.5,26);
      this._changeCounter1.embedFonts = true;
      this._changeCounter1.setNewTextFormat(this._changeCounterTextFormat);
      this._changeCounter1.text = "-";
      this._changeCounter2 = this._gameContainer.createTextField("changeCounter2TF",this._gameContainer.getNextHighestDepth(),302,437,21.5,26);
      this._changeCounter2.embedFonts = true;
      this._changeCounter2.setNewTextFormat(this._changeCounterTextFormat);
      this._changeCounter2.text = "-";
      this._changeCounter3 = this._gameContainer.createTextField("changeCounter3TF",this._gameContainer.getNextHighestDepth(),326,437,21.5,26);
      this._changeCounter3.embedFonts = true;
      this._changeCounter3.setNewTextFormat(this._changeCounterTextFormat);
      this._changeCounter3.text = "-";
      this._loadingClip = this._gameContainer.createEmptyMovieClip("loadingClipMC",this._gameContainer.getNextHighestDepth());
      this._loadingClip.lineStyle(0,0,0);
      this._loadingClip.moveTo(0,0);
      this._loadingClip.beginFill(0,0);
      this._loadingClip.lineTo(640,0);
      this._loadingClip.lineTo(640,480);
      this._loadingClip.lineTo(0,480);
      this._loadingClip.lineTo(0,0);
      this._loadingClip._visible = false;
      this._loadingClip.onRollOver = Delegate.create(this,this.showLoadingArrow);
      this._gameContainer.onEnterFrame = Delegate.create(this,this.updateSystem);
   }
   function showLoadingArrow()
   {
      _root.pointer.gotoAndStop("loading");
   }
   function takeClickHandler()
   {
      _root.pointer.gotoAndStop("arrow");
   }
   function initValues()
   {
      this._inputValue = 10;
      switch(_root.steamBatteryNum)
      {
         case 3:
            this._targetValue = 16;
            break;
         case 2:
            this._targetValue = 7;
            break;
         case 1:
         default:
            this._targetValue = 5;
      }
      this._outputValue = 0;
      this._mainGrid.regenHexes(this._inputValue,this._targetValue);
      this._outputGauge.targetValue = this._targetValue;
   }
   function updateSystem()
   {
      this._mainWheelShadow.updateWheelRotation(this._mainWheel.getWheelRotation());
      switch(this._currentPhase)
      {
         case _PHASE_PRE_TURN:
            if(this._mainWheel.startWheel)
            {
               this._mainGrid.preventRotations();
               this._loadingClip._visible = true;
               this._currentPhase = _PHASE_INITIAL_PAUSE;
            }
            else
            {
               this.updateChangeCounter(this._mainGrid.getOutputValue(this._inputValue));
            }
            break;
         case _PHASE_INITIAL_PAUSE:
            if(this._pauseCounter > 46)
            {
               this._complexPipe1.initFloodPipe();
               this._currentPhase = _PHASE_PIPE_1;
            }
            else
            {
               this._pauseCounter = this._pauseCounter + 1;
            }
            break;
         case _PHASE_PIPE_1:
            if(!this._complexPipe1.isFlooding)
            {
               this._inputGauge.currentValue = this._inputValue;
               this._currentPhase = _PHASE_INPUT_GAUGE;
            }
            break;
         case _PHASE_INPUT_GAUGE:
            if(!this._inputGauge.isMoving)
            {
               this._complexPipe2.initFloodPipe();
               this._currentPhase = _PHASE_PIPE_2;
            }
            break;
         case _PHASE_PIPE_2:
            if(!this._complexPipe2.isFlooding)
            {
               this._outputValue = this._mainGrid.startWaterFlow(this._inputValue);
               this._inputGauge.currentValue = this._inputValue;
               this._currentPhase = _PHASE_IN_PUZZLE;
            }
            break;
         case _PHASE_IN_PUZZLE:
            if(this._mainGrid.waterIsFinishedExpanding())
            {
               if(this._mainGrid.pathCompleted)
               {
                  this._outputGauge.currentValue = this._outputValue;
                  this._currentPhase = _PHASE_OUTPUT_GAUGE;
               }
               else
               {
                  this._pauseCounter = 0;
                  this._currentPhase = _PHASE_FINAL_PAUSE;
               }
            }
            break;
         case _PHASE_OUTPUT_GAUGE:
            if(!this._outputGauge.isMoving)
            {
               this._complexPipe3.initFloodPipe();
               this._currentPhase = _PHASE_PIPE_3;
            }
            break;
         case _PHASE_PIPE_3:
            if(!this._complexPipe3.isFlooding)
            {
               this._pauseCounter = 0;
               this._currentPhase = _PHASE_FINAL_PAUSE;
            }
            break;
         case _PHASE_FINAL_PAUSE:
            if(this._pauseCounter == 31)
            {
               this._mainWheel.stopWheel();
            }
            if(this._pauseCounter > 62)
            {
               if(this._outputValue == this._targetValue)
               {
                  this._pauseCounter = 0;
                  this._currentPhase = _PHASE_SUCCESS;
               }
               else
               {
                  this._currentPhase = _PHASE_FAILURE;
               }
            }
            else
            {
               this._pauseCounter = this._pauseCounter + 1;
            }
            break;
         case _PHASE_SUCCESS:
            this._loadingClip._visible = false;
            _root.camera.scene.wonBattery();
            this._currentPhase = _PHASE_EXIT_GAME;
            break;
         case _PHASE_FAILURE:
            this.abortPuzzle();
            break;
         case _PHASE_EXIT_GAME:
         default:
            return;
      }
   }
   function abortPuzzle()
   {
      this._mainWheel.clearStartWheel();
      this._mainGrid.turnOffWater();
      this._pauseCounter = 0;
      this._inputGauge.currentValue = 0;
      this._outputGauge.currentValue = 0;
      this._complexPipe1.clearPipe();
      this._complexPipe2.clearPipe();
      this._complexPipe3.clearPipe();
      this._mainGrid.unlockAllHexes();
      this._mainGrid.allowRotations();
      this._loadingClip._visible = false;
      this._currentPhase = _PHASE_PRE_TURN;
   }
   function updateChangeCounter(newValue)
   {
      var _loc3_;
      if(1000 == newValue)
      {
         this._changeCounter1.text = this._changeCounter2.text = this._changeCounter3.text = "-";
      }
      else if(0 == newValue)
      {
         this._changeCounter1.text = this._changeCounter2.text = this._changeCounter3.text = "0";
      }
      else
      {
         if(newValue < 0)
         {
            this._changeCounter1.text = "-";
            newValue *= -1;
         }
         else
         {
            this._changeCounter1.text = "+";
         }
         _loc3_ = 0;
         while(newValue >= 10)
         {
            _loc3_ = _loc3_ + 1;
            newValue -= 10;
         }
         this._changeCounter2.text = _loc3_.toString();
         this._changeCounter3.text = newValue.toString();
      }
   }
}
