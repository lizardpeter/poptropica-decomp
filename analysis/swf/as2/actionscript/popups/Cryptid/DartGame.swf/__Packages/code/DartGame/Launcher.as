class code.DartGame.Launcher
{
   var _activeDart;
   var _automateThrow;
   var _ax1;
   var _ax2;
   var _ay1;
   var _ay2;
   var _bounceTime;
   var _currentPlayer;
   var _currentShakeAmplitude;
   var _currentShakeTime;
   var _damp;
   var _dartFloatingPoints;
   var _dartboard;
   var _dartsPlayer1;
   var _dartsPlayer2;
   var _gameContainer;
   var _gameIteration;
   var _highlightCircle;
   var _horizontalOffset;
   var _idleDartClips;
   var _idleDartContainers;
   var _idleDartListeners_onRelease;
   var _idleDartListeners_onRollOut;
   var _idleDartListeners_onRollOver;
   var _idleDartSet;
   var _initialTargetLocation;
   var _nextDart;
   var _opponentScript;
   var _scoreP1;
   var _scoreP2;
   var _scoreboardClip;
   var _scoreboardContainer;
   var _shakerUtilityClip;
   var _statusTF;
   var _targetClip;
   var _targetContainer;
   var _transitionTimer;
   var _vx;
   var _vy;
   var _waitingForPlayer;
   var _winLoseTextClip;
   var _winLoseTextContainer;
   var _SWF_HEIGHT = 480;
   var _FRAME_RATE = 31;
   static var _LIBRARY_ID_TARGET = "Target";
   var _DARTS_PER_PLAYER = 3;
   static var _OPPONENT_SCORE_MIN_LEVEL_1 = 30;
   static var _OPPONENT_SCORE_MAX_LEVEL_1 = 40;
   static var _OPPONENT_SCORE_MIN_LEVEL_2 = 45;
   static var _OPPONENT_SCORE_MAX_LEVEL_2 = 55;
   static var _OPPONENT_SCORE_MIN_LEVEL_3 = 75;
   static var _OPPONENT_SCORE_MAX_LEVEL_3 = 80;
   static var _DARTBOARD_LOCATION = new flash.geom.Point(438.7,200);
   static var _LIBRARY_ID_SCOREBOARD = "Scoreboard";
   static var _SCOREBOARD_LOCATION = new flash.geom.Point(25,25);
   static var _HIGHLIGHT_CIRCLE_LOCATION_P1 = new flash.geom.Point(87,207);
   static var _HIGHLIGHT_CIRCLE_LOCATION_P2 = new flash.geom.Point(172.8,207);
   static var _LIBRARY_ID_IDLE_DART_RATTY = "IdleDartRatty";
   static var _LIBRARY_ID_IDLE_DART_OSPREY = "IdleDartOsprey";
   static var _LIBRARY_ID_IDLE_DART_PEREGRINE = "IdleDartPeregrine";
   static var _IDLE_DART_LOCATIONS = new Array(new flash.geom.Point(41.5,-68.3),new flash.geom.Point(-22.5,-68.3),new flash.geom.Point(-86.6,-68.3));
   static var _LIBRARY_ID_WIN_LOSE_TEXT = "winloseText";
   static var _WIN_LOSE_TEXT_LOCATION = new flash.geom.Point(126.55,326.5);
   static var _HIT_CEILING = 1;
   static var _HIT_FLOOR = 2;
   static var _DAMPENING_LEVEL_1 = 0.9;
   static var _DAMPENING_LEVEL_2 = 0.85;
   static var _DAMPENING_LEVEL_3 = 0.8;
   static var _STARTING_SHAKE_AMPLITUDE = 12;
   static var _SHAKE_DECREMENT = 4;
   function Launcher(parentContainer)
   {
      _root.pointer.gotoAndStop("arrow");
      this._gameIteration = _root.dartGameLevel;
      if(this._gameIteration != 1 && this._gameIteration != 2 && this._gameIteration != 3)
      {
         this._gameIteration = 1;
      }
      this._statusTF = parentContainer.statusTF;
      this._gameContainer = parentContainer.createEmptyMovieClip("gameContainer_INSTANCE",parentContainer.getNextHighestDepth());
      this._dartboard = new code.DartGame.GameObjects.Dartboard(this._gameContainer,0,_DARTBOARD_LOCATION);
      this._scoreboardContainer = this._gameContainer.createEmptyMovieClip("scoreboardContainer_INSTANCE",this._gameContainer.getNextHighestDepth());
      this._scoreboardClip = this._scoreboardContainer.attachMovie(_LIBRARY_ID_SCOREBOARD,"scoreboard_INSTANCE",this._scoreboardContainer.getNextHighestDepth());
      this._scoreboardContainer._x = _SCOREBOARD_LOCATION.x;
      this._scoreboardContainer._y = _SCOREBOARD_LOCATION.y;
      this._scoreboardClip.scoreboardP1.text = this._scoreboardClip.scoreboardP2.text = "";
      this._highlightCircle = new code.DartGame.GameObjects.HighlightCircle(this._gameContainer,0);
      this._targetContainer = this._gameContainer.createEmptyMovieClip("targetContainer_INSTANCE",this._gameContainer.getNextHighestDepth());
      this._targetContainer._visible = false;
      this._targetClip = this._targetContainer.attachMovie(_LIBRARY_ID_TARGET,"target_INSTANCE",this._targetContainer.getNextHighestDepth());
      this._dartsPlayer1 = new Array(this._DARTS_PER_PLAYER);
      this._dartsPlayer2 = new Array(this._DARTS_PER_PLAYER);
      var _loc8_ = 0;
      while(_loc8_ < this._DARTS_PER_PLAYER)
      {
         switch(this._gameIteration)
         {
            case 1:
               this._dartsPlayer1[_loc8_] = new code.DartGame.GameObjects.Dart(this._gameContainer,"player1_dart" + _loc8_,code.DartGame.GameObjects.Dart.DART_TYPE_0,this._SWF_HEIGHT);
               this._dartsPlayer2[_loc8_] = new code.DartGame.GameObjects.Dart(this._gameContainer,"player2_dart" + _loc8_,code.DartGame.GameObjects.Dart.DART_TYPE_1,this._SWF_HEIGHT);
               break;
            case 2:
               this._dartsPlayer1[_loc8_] = new code.DartGame.GameObjects.Dart(this._gameContainer,"player1_dart" + _loc8_,code.DartGame.GameObjects.Dart.DART_TYPE_1,this._SWF_HEIGHT);
               this._dartsPlayer2[_loc8_] = new code.DartGame.GameObjects.Dart(this._gameContainer,"player2_dart" + _loc8_,code.DartGame.GameObjects.Dart.DART_TYPE_2,this._SWF_HEIGHT);
               break;
            case 3:
               this._dartsPlayer1[_loc8_] = new code.DartGame.GameObjects.Dart(this._gameContainer,"player1_dart" + _loc8_,code.DartGame.GameObjects.Dart.DART_TYPE_2,this._SWF_HEIGHT);
               this._dartsPlayer2[_loc8_] = new code.DartGame.GameObjects.Dart(this._gameContainer,"player2_dart" + _loc8_,code.DartGame.GameObjects.Dart.DART_TYPE_3,this._SWF_HEIGHT);
         }
         _loc8_ = _loc8_ + 1;
      }
      this._activeDart = this._dartsPlayer1[0];
      this._activeDart.updatePosition(new flash.geom.Point(this._gameContainer._xmouse,this._gameContainer._ymouse));
      this._shakerUtilityClip = this._gameContainer.createEmptyMovieClip("shakerUtilityClip_INSTANCE",this._gameContainer.getNextHighestDepth());
      this._idleDartSet = parentContainer.background.dartSet;
      this._idleDartContainers = new Array(3);
      this._idleDartClips = new Array(3);
      this._idleDartListeners_onRelease = new Array(3);
      this._idleDartListeners_onRollOver = new Array(3);
      this._idleDartListeners_onRollOut = new Array(3);
      var _loc11_ = new Array(3);
      _loc8_ = 0;
      var _loc0_;
      while(_loc8_ < this._idleDartContainers.length)
      {
         this._idleDartContainers[_loc8_] = this._idleDartSet.createEmptyMovieClip("idleDartContainer_INSTANCE_" + _loc8_,this._idleDartSet.getNextHighestDepth());
         this._idleDartContainers[_loc8_]._x = _IDLE_DART_LOCATIONS[_loc8_].x;
         this._idleDartContainers[_loc8_]._y = _IDLE_DART_LOCATIONS[_loc8_].y;
         switch(this._gameIteration)
         {
            case 1:
               this._idleDartClips[_loc8_] = this._idleDartContainers[_loc8_].attachMovie(_LIBRARY_ID_IDLE_DART_RATTY,"idleDart_INSTANCE_" + _loc8_,this._idleDartContainers[_loc8_].getNextHighestDepth());
               break;
            case 2:
               this._idleDartClips[_loc8_] = this._idleDartContainers[_loc8_].attachMovie(_LIBRARY_ID_IDLE_DART_OSPREY,"idleDart_INSTANCE_" + _loc8_,this._idleDartContainers[_loc8_].getNextHighestDepth());
               break;
            case 3:
               this._idleDartClips[_loc8_] = this._idleDartContainers[_loc8_].attachMovie(_LIBRARY_ID_IDLE_DART_PEREGRINE,"idleDart_INSTANCE_" + _loc8_,this._idleDartContainers[_loc8_].getNextHighestDepth());
         }
         var _temp_4 = this._idleDartListeners_onRelease;
         var _temp_3 = _loc8_;
         this._idleDartContainers[_loc8_].onRelease = _loc0_ = mx.utils.Delegate.create(this,this.getDart);
         _temp_4[_temp_3] = _loc0_;
         this._idleDartListeners_onRelease[_loc8_].dartID = _loc8_;
         var _temp_6 = this._idleDartListeners_onRollOver;
         var _temp_5 = _loc8_;
         this._idleDartContainers[_loc8_].onRollOver = _loc0_ = mx.utils.Delegate.create(this,this.useCursorClick);
         _temp_6[_temp_5] = _loc0_;
         var _temp_8 = this._idleDartListeners_onRollOut;
         var _temp_7 = _loc8_;
         this._idleDartContainers[_loc8_].onRollOut = _loc0_ = mx.utils.Delegate.create(this,this.useCursorNormal);
         _temp_8[_temp_7] = _loc0_;
         _loc8_ = _loc8_ + 1;
      }
      _root.popupClose.btnClose.onRollOver = mx.utils.Delegate.create(this,this.useCursorClick);
      _root.popupClose.btnClose.onRollOut = mx.utils.Delegate.create(this,this.useCursorNormal);
      this._winLoseTextContainer = this._gameContainer.createEmptyMovieClip("winloseTextContainer_INSTANCE",this._gameContainer.getNextHighestDepth());
      this._winLoseTextContainer._visible = false;
      this._winLoseTextContainer._x = _WIN_LOSE_TEXT_LOCATION.x;
      this._winLoseTextContainer._y = _WIN_LOSE_TEXT_LOCATION.y;
      var _temp_9 = this._winLoseTextContainer;
      this._winLoseTextContainer._yscale = _loc0_ = 0;
      _temp_9._xscale = _loc0_;
      this._winLoseTextClip = this._winLoseTextContainer.attachMovie(_LIBRARY_ID_WIN_LOSE_TEXT,"winloseText_INSTANCE",this._winLoseTextContainer.getNextHighestDepth());
      this._winLoseTextClip.gotoAndStop("_win");
      this._dartFloatingPoints = new code.DartGame.GameObjects.FloatyTextField(this._gameContainer,0,this._FRAME_RATE,75,2);
      this.resetTarget();
      this._currentPlayer = 1;
      this._automateThrow = false;
      this._scoreP2 = _loc0_ = 0;
      this._scoreP1 = _loc0_;
      var _loc5_;
      switch(this._gameIteration)
      {
         case 1:
            _loc5_ = code.DartGame.Utils.RandomGenerator.randomInteger(_OPPONENT_SCORE_MIN_LEVEL_1,_OPPONENT_SCORE_MAX_LEVEL_1);
            break;
         case 2:
            _loc5_ = code.DartGame.Utils.RandomGenerator.randomInteger(_OPPONENT_SCORE_MIN_LEVEL_2,_OPPONENT_SCORE_MAX_LEVEL_2);
            break;
         case 3:
            _loc5_ = code.DartGame.Utils.RandomGenerator.randomInteger(_OPPONENT_SCORE_MIN_LEVEL_3,_OPPONENT_SCORE_MAX_LEVEL_3);
      }
      this._opponentScript = new Array();
      var _loc4_ = 0;
      var _loc3_;
      while(this._opponentScript.length < this._DARTS_PER_PLAYER)
      {
         if(this._opponentScript.length == this._DARTS_PER_PLAYER - 1)
         {
            _loc3_ = _loc5_ - _loc4_;
         }
         else if(_loc4_ + 50 < _loc5_)
         {
            _loc3_ = 50;
         }
         else
         {
            _loc3_ = code.DartGame.Utils.RandomGenerator.randomInteger(0,20);
            while(_loc4_ + _loc3_ > _loc5_)
            {
               _loc3_ = _loc3_ - 1;
            }
            while(_loc4_ + _loc3_ + 20 * (this._DARTS_PER_PLAYER - this._opponentScript.length - 1) < _loc5_)
            {
               _loc3_ = _loc3_ + 1;
            }
         }
         this._opponentScript.push(_loc3_);
         _loc4_ += _loc3_;
      }
      var _loc6_;
      var _loc7_;
      var _loc9_;
      _loc8_ = 0;
      while(_loc8_ < 100)
      {
         _loc6_ = code.DartGame.Utils.RandomGenerator.randomInteger(0,this._opponentScript.length - 1);
         _loc7_ = code.DartGame.Utils.RandomGenerator.randomInteger(0,this._opponentScript.length - 1);
         if(_loc6_ != _loc7_)
         {
            _loc9_ = this._opponentScript[_loc6_];
            this._opponentScript[_loc6_] = this._opponentScript[_loc7_];
            this._opponentScript[_loc7_] = _loc9_;
         }
         _loc8_ = _loc8_ + 1;
      }
      this._statusTF.text = "Click on a dart to start!";
      this._transitionTimer = _loc0_ = 0;
      this._bounceTime = _loc0_;
      this._waitingForPlayer = true;
   }
   function useCursorNormal()
   {
      _root.pointer.gotoAndStop("arrow");
   }
   function useCursorClick()
   {
      _root.pointer.gotoAndStop("click");
   }
   function animateWinLoseText()
   {
      if(this._bounceTime <= 2.284794657156213)
      {
         this._winLoseTextContainer._xscale = this._winLoseTextContainer._yscale = Math.abs(Math.sin(this._bounceTime)) * 125;
         this._bounceTime += 0.10471975511965977;
      }
      else
      {
         delete this._winLoseTextContainer.onEnterFrame;
      }
   }
   function getDart()
   {
      if(!this._waitingForPlayer)
      {
         return undefined;
      }
      this._waitingForPlayer = false;
      _root.popupClose.btnClose._visible = false;
      this._statusTF.text = "Click and drag the dart back, then release to throw!";
      this._activeDart.updatePosition(new flash.geom.Point(this._gameContainer._xmouse,this._gameContainer._ymouse));
      this.aimDart();
      _root.pointer._visible = false;
      this._activeDart.show();
      delete this._idleDartContainers[arguments.caller.dartID].onMouseUp;
      this._idleDartContainers[arguments.caller.dartID]._visible = false;
      this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this,this.aimDart);
      this._gameContainer.onMouseDown = mx.utils.Delegate.create(this,this.beginDartThrow);
   }
   function resetTarget()
   {
      this._vx = 0;
      this._vy = 0;
      this._ax1 = 0;
      this._ay1 = 0;
      this._ax2 = 0;
      this._ay2 = 0;
      switch(this._gameIteration)
      {
         case 1:
            this._damp = _DAMPENING_LEVEL_1;
            break;
         case 2:
            this._damp = _DAMPENING_LEVEL_2;
            break;
         case 3:
            this._damp = _DAMPENING_LEVEL_3;
         default:
            return;
      }
   }
   function aimDart()
   {
      this._ax1 = (this._gameContainer._xmouse - this._activeDart.getDartLocation().x) / 20;
      this._ay1 = (this._gameContainer._ymouse - this._activeDart.getDartLocation().y) / 20;
      if(Math.random() < 0.1)
      {
         this._ax2 = Math.random() * 2 - 1;
         this._ay2 = Math.random() * 2 - 1;
      }
      this._vx += this._ax1 + this._ax2;
      this._vy += this._ay1 + this._ay2;
      this._vx *= this._damp;
      this._vy *= this._damp;
      this._activeDart.updatePosition(new flash.geom.Point(this._activeDart.getDartLocation().x + this._vx,this._activeDart.getDartLocation().y + this._vy));
   }
   function beginDartThrow()
   {
      delete this._gameContainer.onEnterFrame;
      delete this._gameContainer.onMouseDown;
      this._targetContainer._x = this._activeDart.getDartLocation().x;
      this._targetContainer._y = this._activeDart.getDartLocation().y;
      this._targetContainer._visible = true;
      this._horizontalOffset = this._gameContainer._xmouse - this._activeDart.getDartLocation().x;
      this._activeDart.aimBasePosition = new flash.geom.Point(this._targetContainer._x,this._targetContainer._y);
      this._gameContainer.onMouseMove = mx.utils.Delegate.create(this,this.adjustDartThrow);
      this._gameContainer.onMouseUp = mx.utils.Delegate.create(this,this.commenceDartThrow);
   }
   function adjustDartThrow()
   {
      var _loc3_ = new flash.geom.Point(this._gameContainer._xmouse - this._horizontalOffset,this._gameContainer._ymouse);
      var _loc6_ = this._targetContainer._y + this._targetContainer._x;
      var _loc5_ = this._targetContainer._y - this._targetContainer._x;
      var _loc2_ = new flash.geom.Point(0,0);
      var _loc7_;
      var _loc4_;
      if(_loc3_.x <= this._targetContainer._x && - _loc3_.x + _loc6_ > _loc3_.y)
      {
         _loc7_ = - _loc3_.x + _loc3_.y;
         _loc2_.x = (_loc6_ - _loc7_) / 2;
         _loc2_.y = _loc2_.x + _loc7_;
         if(_loc2_.x >= this._targetContainer._x)
         {
            _loc2_.x = this._targetContainer._x;
            _loc2_.y = this._targetContainer._y;
         }
         this._activeDart.rotate(_loc2_);
         this._activeDart.setNewScale(_loc2_.y,this._targetContainer._y);
         this._activeDart.updatePosition(_loc2_);
      }
      else if(_loc3_.x >= this._targetContainer._x && _loc3_.x + _loc5_ > _loc3_.y)
      {
         _loc4_ = _loc3_.x + _loc3_.y;
         _loc2_.x = (_loc4_ - _loc5_) / 2;
         _loc2_.y = - _loc2_.x + _loc4_;
         if(_loc2_.x <= this._targetContainer._x)
         {
            _loc2_.x = this._targetContainer._x;
            _loc2_.y = this._targetContainer._y;
         }
         this._activeDart.rotate(_loc2_);
         this._activeDart.setNewScale(_loc2_.y,this._targetContainer._y);
         this._activeDart.updatePosition(_loc2_);
      }
      else
      {
         this._activeDart.rotate(new flash.geom.Point(_loc3_.x,this._activeDart.getDartLocation().y));
         this._activeDart.setNewScale(_loc3_.y,this._targetContainer._y);
         this._activeDart.updatePosition(new flash.geom.Point(_loc3_.x,this._activeDart.getDartLocation().y));
      }
   }
   function commenceDartThrow()
   {
      delete this._gameContainer.onMouseMove;
      delete this._gameContainer.onMouseUp;
      this._activeDart.setInitialSpeeds(new flash.geom.Point(this._targetContainer._x,this._targetContainer._y));
      this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this,this.dartTraveling);
   }
   function dartTraveling()
   {
      this._activeDart.prepareDartAnimation();
      this._activeDart.move();
      if(this._activeDart.checkForHitBoard())
      {
         this.dartHit();
      }
      else if(this._activeDart.checkForHitFloor())
      {
         this.dartMiss(_HIT_FLOOR);
      }
      else if(this._activeDart.checkForHitCeiling())
      {
         this.dartMiss(_HIT_CEILING);
      }
      else
      {
         this._activeDart.scale();
      }
   }
   function dartHit()
   {
      this._activeDart.setFinalScale();
      var _loc3_ = this._dartboard.getValueAt(new flash.geom.Point(this._activeDart.getDartLocation().x + _root._x,this._activeDart.getDartLocation().y + _root._y));
      if(code.DartGame.GameObjects.Dartboard.LOCATION_OFF_BOARD == _loc3_)
      {
         this._statusTF.text = "Missed the board!  No points scored.";
      }
      else
      {
         this._activeDart.hitBoard();
         if(code.DartGame.GameObjects.Dartboard.BULLSEYE_VALUE == _loc3_)
         {
            this._statusTF.text = "Bullseye!  That\'s 50 points!";
         }
         else if(1 == _loc3_)
         {
            this._statusTF.text = "That\'s " + _loc3_ + " point!";
         }
         else
         {
            this._statusTF.text = "That\'s " + _loc3_ + " points!";
         }
         this._dartFloatingPoints.beginFloat(this._activeDart.getDartLocation(),_loc3_);
      }
      this.updateScore(this._currentPlayer,_loc3_);
      this.startShake();
      this.killDart();
   }
   function dartMiss(direction)
   {
      this._activeDart.hide();
      switch(direction)
      {
         case _HIT_CEILING:
            this._statusTF.text = "The dart hit the ceiling!  No points scored.";
            break;
         case _HIT_FLOOR:
            this._statusTF.text = "The dart fell to the floor!  No points scored.";
      }
      this.updateScore(this._currentPlayer,0);
      this.killDart();
   }
   function killDart()
   {
      delete this._gameContainer.onEnterFrame;
      this._activeDart.markAsThrown();
      this._currentPlayer = this._currentPlayer % 2 + 1;
      this._automateThrow = 1 != this._currentPlayer ? true : false;
      this._transitionTimer = 0;
      var _loc3_ = true;
      if(this._activeDart == this._dartsPlayer2[this._dartsPlayer2.length - 1])
      {
         this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this,this.endGamePause);
         return undefined;
      }
      var _loc2_;
      if(1 == this._currentPlayer)
      {
         _loc2_ = 0;
         while(_loc2_ < this._dartsPlayer1.length)
         {
            if(!this._dartsPlayer1[_loc2_].beenThrown)
            {
               this._nextDart = this._dartsPlayer1[_loc2_];
               _loc2_ = this._dartsPlayer1.length;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      else if(2 == this._currentPlayer)
      {
         _loc2_ = 0;
         while(_loc2_ < this._dartsPlayer2.length)
         {
            if(!this._dartsPlayer2[_loc2_].beenThrown)
            {
               this._nextDart = this._dartsPlayer2[_loc2_];
               _loc2_ = this._dartsPlayer2.length;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this,this.turnChangePause);
   }
   function turnChangePause()
   {
      this._transitionTimer++;
      if(this._transitionTimer > 2 * this._FRAME_RATE)
      {
         delete this._gameContainer.onEnterFrame;
         this.resetDart();
      }
   }
   function endGamePause()
   {
      this._transitionTimer++;
      if(this._transitionTimer > 2 * this._FRAME_RATE)
      {
         delete this._gameContainer.onEnterFrame;
         this.endGame();
      }
   }
   function resetDart()
   {
      delete this._shakerUtilityClip.onEnterFrame;
      this._targetContainer._visible = false;
      this._activeDart.swapDepths(this._targetContainer);
      this._activeDart = this._nextDart;
      this.resetTarget();
      this._activeDart.setInitialScale();
      this._activeDart.resetRotation();
      var _loc4_;
      var _loc3_;
      var _loc5_;
      if(this._automateThrow)
      {
         _loc3_ = 0;
         while(_loc3_ < this._dartsPlayer2.length)
         {
            if(!this._dartsPlayer2[_loc3_].beenThrown)
            {
               _loc4_ = _loc3_;
               _loc3_ = this._dartsPlayer2.length;
            }
            _loc3_ = _loc3_ + 1;
         }
         if(_loc4_ == this._DARTS_PER_PLAYER - 1 && this._scoreP1 == this._scoreP2 + this._opponentScript[_loc4_])
         {
            if(0 == this._opponentScript[_loc4_])
            {
               this._opponentScript[_loc4_]++;
            }
            else if(50 == this._opponentScript[_loc4_])
            {
               this._opponentScript[_loc4_] = 20;
            }
            else
            {
               this._opponentScript[_loc4_]--;
            }
         }
         _loc5_ = this._dartboard.getPointAtValue(this._opponentScript[_loc4_]);
         this._targetContainer._x = _DARTBOARD_LOCATION.x + _loc5_.x;
         this._targetContainer._y = _DARTBOARD_LOCATION.y + _loc5_.y;
         this._activeDart.updatePosition(new flash.geom.Point(this._targetContainer._x,this._targetContainer._y + this._dartboard.optimalDistance));
         this._activeDart.setInitialSpeeds(new flash.geom.Point(this._targetContainer._x,this._targetContainer._y));
         this._activeDart.show();
         this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this,this.dartTraveling);
         this._statusTF.text = "Opponent throws...";
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < this._dartsPlayer1.length)
         {
            if(!this._dartsPlayer1[_loc3_].beenThrown)
            {
               _loc3_ = this._dartsPlayer1.length;
            }
            _loc3_ = _loc3_ + 1;
         }
         this._waitingForPlayer = true;
         this._statusTF.text = "Click a dart to throw!";
         _root.pointer._visible = true;
         _root.popupClose.btnClose._visible = true;
      }
   }
   function updateScore(player, dartValue)
   {
      if(-1 == dartValue)
      {
         dartValue = 0;
      }
      if(1 == player)
      {
         this._scoreP1 += dartValue;
         if(this._activeDart == this._dartsPlayer1[0])
         {
            this._scoreboardClip.scoreboardP1.text = dartValue.toString();
         }
         else
         {
            this._scoreboardClip.scoreboardP1.text += "\n" + this._scoreP1;
         }
      }
      else if(2 == player)
      {
         this._scoreP2 += dartValue;
         if(this._activeDart == this._dartsPlayer2[0])
         {
            this._scoreboardClip.scoreboardP2.text = dartValue.toString();
         }
         else
         {
            this._scoreboardClip.scoreboardP2.text += "\n" + this._scoreP2;
         }
      }
   }
   function endGame()
   {
      delete this._gameContainer.onMouseUp;
      this._statusTF.text = "";
      if(this._scoreP1 >= this._scoreP2)
      {
         this._highlightCircle.moveTo(_HIGHLIGHT_CIRCLE_LOCATION_P1);
         this._winLoseTextClip.gotoAndStop("_win");
      }
      else
      {
         this._highlightCircle.moveTo(_HIGHLIGHT_CIRCLE_LOCATION_P2);
         this._winLoseTextClip.gotoAndStop("_lose");
      }
      this._bounceTime = 0;
      this._winLoseTextContainer._visible = true;
      this._winLoseTextContainer.onEnterFrame = mx.utils.Delegate.create(this,this.animateWinLoseText);
      this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this,this.runExit);
      this._highlightCircle.beginReveal();
   }
   function runExit()
   {
      if(this._transitionTimer > 6 * this._FRAME_RATE)
      {
         delete this._gameContainer.onEnterFrame;
         _root.popupClose.btnClose._visible = true;
         if(this._scoreP1 >= this._scoreP2)
         {
            _root.camera.scene.dartGameWon();
         }
         else
         {
            _root.camera.scene.dartGameLost();
         }
      }
      else
      {
         this._transitionTimer++;
      }
   }
   function startShake()
   {
      this._initialTargetLocation = new flash.geom.Point(this._targetContainer._x,this._targetContainer._y);
      delete this._shakerUtilityClip.onEnterFrame;
      this._currentShakeAmplitude = _STARTING_SHAKE_AMPLITUDE;
      this._currentShakeTime = 0;
      this._shakerUtilityClip.onEnterFrame = mx.utils.Delegate.create(this,this.shake);
   }
   function shake()
   {
      var _loc3_;
      var _loc2_ = Math.sin(this._currentShakeTime) * this._currentShakeAmplitude;
      this._activeDart.shake(_loc2_);
      if(this._currentShakeTime >= 3.141592653589793)
      {
         this._currentShakeTime = 0;
         this._currentShakeAmplitude -= _SHAKE_DECREMENT;
         if(this._currentShakeAmplitude <= 0)
         {
            delete this._shakerUtilityClip.onEnterFrame;
            this._activeDart.setFinalScale();
         }
      }
      else
      {
         this._currentShakeTime += 0.7853981633974483;
      }
   }
}
