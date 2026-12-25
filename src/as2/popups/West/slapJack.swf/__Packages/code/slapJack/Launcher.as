class code.slapJack.Launcher
{
   static var _FRAME_RATE = 31;
   static var _TITLE_SCREEN_ANIMATION_FAST_INTERVAL = 0.2617993877991494;
   static var _TITLE_SCREEN_ANIMATION_SLOW_INTERVAL = 0.1308996938995747;
   static var _TITLE_SCREEN_ANIMATION_LENGTH = 3.141592653589793;
   static var _PLAY_AREA_WARNING_ON_LABEL = "_on";
   static var _PLAY_AREA_WARNING_OFF_LABEL = "_off";
   static var _HAND_CURSOR_SLAP_LABEL = "_slap";
   static var _HAND_CURSOR_GRAB_LABEL = "_grab";
   static var _AVATAR_ACTION_GET_CARDS = "score";
   static var _AVATAR_ACTION_LOSE_CARDS = "stomp";
   static var _AVATAR_ACTION_WIN_GAME = "proud";
   static var _AVATAR_ACTION_LOSE_GAME = "grief";
   static var _AVATAR_ACTION_NO_CARDS = "tremble";
   static var _AVATAR_LABEL_IDLE = "_idle";
   static var _AVATAR_LABEL_EXCITED = "_excited";
   static var _AVATAR_ALPHA_DIM = 30;
   static var _AVATAR_ALPHA_LIT = 100;
   static var _AVATAR_BRIEF_EXCITEMENT_LENGTH = 0.25;
   static var _CARD_BACK_LABEL_NEUTRAL = "_neutral";
   static var _CARD_BACK_LABEL_PLAYERS = new Array("_playerOne", "_playerTwo", "_playerThree", "_playerFour");
   static var _PENALTY_TIP_LABEL_PLAYER_TWO = "_playerTwo";
   static var _PENALTY_TIP_LABEL_PLAYER_THREE = "_playerThree";
   static var _PENALTY_TIP_LABEL_PLAYER_FOUR = "_playerFour";
   static var _TRAVELING_CARD_SPEED_PLAYER_TO_PLAYER = 10;
   static var _TRAVELING_CARD_SPEED_HAND_TO_PLAYER = 30;
   static var _TRAVELING_CARD_SPEED_HAND_TO_TARGET = 10;
   static var _TRAVELING_CARD_SPEED_OPPONENT_TO_TARGET = 10;
   static var _TRAVELING_CARD_SPEED_HAND_TO_OPPONENT = 10;
   static var _TRAVELING_CARD_SPEED_TARGET_TO_PLAYER = 20;
   static var _REVERSE_OPPONENT_CARD_TRAVELING_AMOUNT = 10;
   static var _CARD_FLIP_POSITION = 368;
   static var _FORWARD_FLIP_MODE = 1;
   static var _BACKWARD_FLIP_MODE = -1;
   static var _NO_FLIP_MODE = 0;
   static var _CARD_FLIP_ANIMATION_INTERVAL_FAST = 0.5235987755982988;
   static var _CARD_FLIP_ANIMATION_INTERVAL_SLOW = 0.5235987755982988;
   static var _FLIP_OPPONENT_CARD_PATH_PERCENTAGE = 0.2;
   static var _FLIP_WINNER_RETURN_CARD_PATH_PERCENTAGE = 0.2;
   var _MAX_SHUFFLE_SHIFT_FACTOR = 1.2;
   static var _SHUFFLE_ITERATIONS = 5;
   var _SHUFFLE_SPEED = 0.5235987755982988;
   static var _SHUFFLE_SHIFT_PAUSE_LENGTH = 0.1;
   static var _SLAP_STARTING_TRAVEL_DISTANCE = 425;
   static var _SLAP_TRAVEL_ANGLES = new Array(1.5707963267948966, 3.141592653589793, 4.71238898038469, 0);
   static var _SLAP_FINISH_LOCATION = new flash.geom.Point(320, 240);
   static var _BASE_SLAP_SPEEDS = new Array(15, 30, 45);
   static var _HAND_CURSOR_ALPHA_DIM = 30;
   static var _HAND_CURSOR_ALPHA_LIT = 100;
   static var _SLAP_GRAPHIC_ANIMATION_INTERVAL = 0.1308996938995747;
   static var _SLAP_GRAPHIC_MAX_SCALE_FACTOR = 1.15;
   static var _GAME_OVER_MESSAGE_ANIMATION_FAST_INTERVAL = 0.1308996938995747;
   static var _GAME_OVER_MESSAGE_ANIMATION_SLOW_INTERVAL = 0.10471975511965977;
   static var _GAME_OVER_MESSAGE_ANIMATION_LENGTH = 3.141592653589793;
   static var _CARD_BORDER_PULSE_SPEED = 0.1308996938995747;
   static var _NUMBER_OF_PLAYERS = 4;
   static var _TURN_PAUSE_LENGTH = 0.5;
   static var _PENALTY_PAUSE_LENGTH = 0.25;
   static var _AFTER_SLAP_RESULTS_PAUSE_LENGTH = 1;
   static var _PRE_TOKEN_MOVE_PAUSE_LENGTH = 0.5;
   static var _PLAY_CARD_TIP_PAUSE_LENGTH = 5;
   static var _SLAP_PILE_TIP_PAUSE_LENGTH = 3;
   static var _PLAYER_FAKEOUT_DISTANCE = 50;
   static var _OPPONENT_FAKEOUT_DISTANCE = 50;
   static var _STARTING_ATTENTION_CHANCE = 0.5;
   static var _STARTING_FAKE_OUT_CHANCE = 0.1;
   static var _PLAYER_ATTENTION_CHANCE_DECREMENT = 0.1;
   static var _OPPONENT_ATTENTION_CHANCE_DECREMENT = 0.05;
   static var _FAKE_OUT_CHANCE_DECREMENT = 0.02;
   static var _MAX_CPU_FAKE_OUT_ATTEMPTS = 5;
   static var _STATE_LOADING_AVATARS = 0;
   static var _STATE_ANIMATE_TITLE_SCREEN = 1;
   static var _STATE_TITLE_SCREEN = 2;
   static var _STATE_PLAYER_TURN_INACTIVE = 10;
   static var _STATE_PLAYER_TURN_DRAGGING_CARD = 11;
   static var _STATE_PLAYER_TURN_PLACING_CARD = 12;
   static var _STATE_PLAYER_TURN_RETURNING_CARD = 13;
   static var _STATE_PLAYER_FAKED_OUT_OPPONENT_RETURN_CARD = 14;
   static var _STATE_PLAYER_FAKED_OUT_PENALTY_OCCURING = 15;
   static var _STATE_OPPONENT_WAITING = 20;
   static var _STATE_OPPONENT_PLAYING_CARD = 21;
   static var _STATE_OPPONENT_RETURNING_CARD = 22;
   static var _STATE_OPPONENT_WAITING_TO_PENALIZE = 23;
   static var _STATE_OPPONENT_FAKED_OUT_SOMEONE = 24;
   static var _STATE_SLAP_RACE_OCCURING = 30;
   static var _STATE_SLAP_RACE_FINAL_RESULTS = 31;
   static var _STATE_SLAP_RACE_SHUFFLING = 32;
   static var _STATE_SLAP_RACE_FINAL_PAUSE = 33;
   static var _STATE_TOKEN_WAITING_TO_MOVE = 40;
   static var _STATE_PENALTY_ENFORCING = 50;
   static var _STATE_PENALTY_SHUFFLING = 51;
   static var _STATE_GAME_OVER_REVEAL_RESULT = 60;
   static var _STATE_GAME_OVER_READY_TO_EXIT = 61;
   static var _STATE_GAME_OVER_EXITING = 62;
   function Launcher(parentContainer)
   {
      var _loc2_ = undefined;
      this._parentContainer = parentContainer;
      this._titleScreen = this._parentContainer.instructionsMC;
      this._avatarHolders = new Array(this._parentContainer.a1.char, this._parentContainer.a2.char1, this._parentContainer.a3.char2, this._parentContainer.a4.char3);
      this._avatarStates = new Array(null, null, null, null);
      this._playArea = this._parentContainer.playAreaMC;
      this._handCursors = new Array(this._parentContainer.playerOneHandMC, this._parentContainer.playerTwoHandMC, this._parentContainer.playerThreeHandMC, this._parentContainer.playerFourHandMC);
      this._cardTallies = new Array(this._parentContainer.playerOnePileCardTallyMC, this._parentContainer.playerTwoPileCardTallyMC, this._parentContainer.playerThreePileCardTallyMC, this._parentContainer.playerFourPileCardTallyMC);
      this._targetCardTally = this._parentContainer.targetPileCardTallyMC;
      this._travelingCard = this._parentContainer.travelingCardMC;
      this._playerPileTopCardBack = this._parentContainer.playerCardMC;
      this._targetPileTopCardBack = this._parentContainer.targetCardMC;
      this._playCardTip = this._parentContainer.playCardTipMC;
      this._slapPileTip = this._parentContainer.slapPileTipMC;
      this._penaltyMarker = this._parentContainer.penaltyMarkerMC;
      this._token = this._parentContainer.tokenMC;
      this._tokenPlaceholders = new Array(this._parentContainer.playerOneTokenPlaceholderMC, this._parentContainer.playerTwoTokenPlaceholderMC, this._parentContainer.playerThreeTokenPlaceholderMC, this._parentContainer.playerFourTokenPlaceholderMC);
      this._transparencyBox = this._parentContainer.transparencyBoxMC;
      this._winMessage = this._parentContainer.winMessageMC;
      this._loseMessage = this._parentContainer.loseMessageMC;
      code.slapJack.Launcher._cardBorders = new Array(this._parentContainer.cardBorderPlayerOneMC, this._parentContainer.cardBorderPlayerTwoMC, this._parentContainer.cardBorderPlayerThreeMC, this._parentContainer.cardBorderPlayerFourMC);
      this._slapGraphics = new Array(this._parentContainer.slapPlayerOneMC, this._parentContainer.slapPlayerTwoMC, this._parentContainer.slapPlayerThreeMC, this._parentContainer.slapPlayerFourMC);
      this._penaltyTipPlaceholders = new Array(this._parentContainer.playerTwoTipLocationMC, this._parentContainer.playerThreeTipLocationMC, this._parentContainer.playerFourTipLocationMC);
      this._cpuFooledPlayerTip = this._parentContainer.cpuFooledPlayerTipMC;
      this._playerFooledCpuTip = this._parentContainer.playerFooledCpuTipMC;
      this._cpuFooledCpuOffenderTip = this._parentContainer.cpuFooledCpuOffenderTipMC;
      this._cpuFooledCpuRewardedTip = this._parentContainer.cpuFooledCpuRewardedTipMC;
      this._autoPlayTip = parentContainer.autoPlayTipMC;
      this._cardTallies[3].tallyTF._x += 165;
      this._avatarAnimationTimers = new Array(code.slapJack.utils.RandomGenerator.randomInteger(2, 15), code.slapJack.utils.RandomGenerator.randomInteger(2, 15), code.slapJack.utils.RandomGenerator.randomInteger(2, 15), code.slapJack.utils.RandomGenerator.randomInteger(2, 15));
      this._deck = new code.slapJack.gameObjects.Deck();
      this._cardPiles = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      for(_loc2_ = 0; _loc2_ < this._cardPiles.length; _loc2_++)
      {
         this._cardPiles[_loc2_] = new code.slapJack.gameObjects.CardPile();
      }
      this._targetCardPile = new code.slapJack.gameObjects.CardPile();
      this._playersAlive = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      this._cardOffset = new flash.geom.Point(0, 0);
      this._slapSpeeds = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      this._slapDistances = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      code.slapJack.Launcher._slapSpeedsBaseIndeces = new Array(0, 1, 2);
      this._lastShuffleShifts = new Array(2);
      code.slapJack.Launcher._cardBordersArePulsing = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      code.slapJack.Launcher._cardBorderTime = 0;
      this._slappingEarly = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      this._avatarTimes = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      this._attentionChances = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      this._fakeOutChances = new Array(code.slapJack.Launcher._NUMBER_OF_PLAYERS);
      this.setupNewGame();
      this._parentContainer.onPress = mx.utils.Delegate.create(this, this.checkForPilePresses);
      this._parentContainer.onMouseUp = mx.utils.Delegate.create(this, this.mouseButtonReleased);
      this._parentContainer.onRollOut = mx.utils.Delegate.create(this, this.showCursor);
      this._parentContainer.onRollOver = mx.utils.Delegate.create(this, this.hideCursor);
      this._gameState = code.slapJack.Launcher._STATE_LOADING_AVATARS;
      this._parentContainer.onEnterFrame = mx.utils.Delegate.create(this, this.gameLoop);
   }
   function setupNewGame()
   {
      var _loc2_ = undefined;
      this._currentPlayer = 0;
      for(_loc2_ = 0; _loc2_ < this._playersAlive.length; _loc2_++)
      {
         this._playersAlive[_loc2_] = true;
      }
      this._deck.rebuild();
      for(_loc2_ = 0; _loc2_ < this._cardPiles.length; _loc2_++)
      {
         this._cardPiles[_loc2_].reset();
      }
      var _loc3_ = 0;
      while(this._deck.getCardsLeft() > 0)
      {
         this._cardPiles[_loc3_].addCard(this._deck.removeCard());
         _loc3_++;
         if(_loc3_ >= code.slapJack.Launcher._NUMBER_OF_PLAYERS)
         {
            _loc3_ = 0;
         }
      }
      this._targetCardPile.reset();
      this.updateCardTallies();
      for(_loc2_ = 0; _loc2_ < this._cardTallies.length; _loc2_++)
      {
         this._cardTallies[_loc2_]._visible = true;
      }
      this._travelingCard._visible = false;
      for(_loc2_ = 0; _loc2_ < this._penaltyTipPlaceholders.length; _loc2_++)
      {
         this._penaltyTipPlaceholders[_loc2_]._visible = false;
      }
      this._autoPlayTip._visible = this._cpuFooledPlayerTip._visible = this._playerFooledCpuTip._visible = this._cpuFooledCpuOffenderTip._visible = this._cpuFooledCpuRewardedTip._visible = this._playCardTip._visible = this._slapPileTip._visible = false;
      this.viewedAutoPlayHelp = false;
      if(0 == this._targetCardPile.getCardsLeft())
      {
         this._targetPileTopCardBack._alpha = 0;
      }
      this._token._x = this._tokenPlaceholders[this._currentPlayer]._x;
      this._token._y = this._tokenPlaceholders[this._currentPlayer]._y;
      for(_loc2_ = 1; _loc2_ < this._handCursors.length; _loc2_++)
      {
         this._handCursors[_loc2_]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_LIT;
         if(0 == _loc2_)
         {
            this._handCursors[_loc2_]._visible = true;
         }
         else
         {
            this._handCursors[_loc2_]._visible = false;
         }
      }
      this.resetSlappingEarlyStatuses();
      for(_loc2_ = 0; _loc2_ < this._slapGraphics.length; _loc2_++)
      {
         this._slapGraphics[_loc2_]._visible = false;
      }
      this._slapGraphicPlayer = -1;
      this.randomlySortBaseSlapSpeeds();
      this.resetAvatars();
      this._penaltyMarker._visible = false;
      this._transparencyBox._visible = true;
      for(_loc2_ = 0; _loc2_ < code.slapJack.Launcher._cardBordersArePulsing.length; _loc2_++)
      {
         code.slapJack.Launcher._cardBordersArePulsing[_loc2_] = false;
      }
      this.clearAllListeners();
      this._offendingPlayer = -1;
      this.resetFakeOutChances();
      this._reverseOpponentCardTravelingAmount = 0;
      this._parentContainer.closeButtonMC._visible = false;
      this._tokenAnimationTime = -1;
      this._tokenFullScale = this._token._xscale;
      this._parentContainer.a1.charMaskMC._visible = this._parentContainer.a2.charMaskMC._visible = this._parentContainer.a3.charMaskMC._visible = this._parentContainer.a4.charMaskMC._visible = false;
      this._reverseOpponentCardTravelPause = 0;
      this._pauseTime = 0;
      var _loc4_ = new MovieClipLoader();
      for(_loc2_ = 0; _loc2_ < this._avatarHolders.length; _loc2_++)
      {
         this._avatarHolders[_loc2_]._visible = false;
         _loc4_.loadClip("char.swf", this._avatarHolders[_loc2_]);
      }
   }
   function showCursor()
   {
      _root.pointer._visible = true;
   }
   function hideCursor()
   {
      _root.pointer._visible = false;
   }
   function checkForPilePresses()
   {
      if(this._parentContainer.closeButtonMC.buttonIconMC.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
      {
         this._parentContainer.closeButtonMC.buttonIconMC.gotoAndStop(3);
      }
      this._listenerMouseButtonPressed = true;
      if(this._playerPileTopCardBack.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
      {
         this._listenerPlayerPilePressed = true;
      }
      else if(this._targetPileTopCardBack.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
      {
         this._listenerTargetPilePressed = true;
      }
   }
   function mouseButtonReleased()
   {
      if(this._parentContainer.closeButtonMC.buttonIconMC.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
      {
         this._parentContainer.closeButtonMC.buttonIconMC.gotoAndStop(2);
         if(this._parentContainer.closeButtonMC._visible)
         {
            _root.camera.scene.playerAborted();
         }
      }
      else
      {
         this._parentContainer.closeButtonMC.buttonIconMC.gotoAndStop(1);
         this._listenerMouseButtonReleased = true;
      }
   }
   function clearAllListeners()
   {
      this._listenerPlayerPilePressed = this._listenerTargetPilePressed = this._listenerMouseButtonReleased = this._listenerMouseButtonPressed = false;
   }
   function gameLoop()
   {
      var _loc5_ = true;
      var _loc4_ = true;
      switch(this._gameState)
      {
         case code.slapJack.Launcher._STATE_LOADING_AVATARS:
            this._parentContainer.debugTF.text = this._avatarHolders[0].loadingFinished + ", " + this._avatarHolders[1].loadingFinished + ", " + this._avatarHolders[2].loadingFinished + ", " + this._avatarHolders[3].loadingFinished;
            if(this._avatarHolders[0].loadingFinished && this._avatarHolders[1].loadingFinished && this._avatarHolders[2].loadingFinished && this._avatarHolders[3].loadingFinished)
            {
               if(0 == this._pauseTime)
               {
                  this._avatarHolders[0].createBackPlayer();
                  this._avatarHolders[0].avatar.nextFrame();
                  this._avatarHolders[1].createNPC(150, 150, 0, 0, "specific", 0, "norm", 13806194, 4470824, "squint", 11, "wwCasinoPatron2", 1, "wwCasinoPatron2", "wwCasinoPatron2", "wwCasinoPatron2", 1, 1, "wwCasinoPatron2", 1);
                  this._avatarHolders[1].interaction = "none";
                  this._avatarHolders[1].avatar.nextFrame();
                  this._avatarHolders[2].createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 5196616, "casual", "wwGambler", 1, "wwGambler", "wwGambler", "wwGambler", "wwGambler", 1, 1, 1, "wwGambler");
                  this._avatarHolders[2].interaction = "none";
                  this._avatarHolders[2].avatar.nextFrame();
                  this._avatarHolders[3].createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 0, "squint", "wwBanditGirl", "snootyLady", "wwBanditGirl", 1, "wwBanditGirl", "wwBanditGirl", 1, 1, "wwBanditGirl", "wwBanditGirl");
                  this._avatarHolders[3].interaction = "none";
                  this._avatarHolders[3].avatar.nextFrame();
                  this._pauseTime++;
               }
               else
               {
                  this._pauseTime = 0;
                  this._parentContainer.loadingTableMC._visible = false;
                  for(_loc3_ = 0; _loc3_ < this._avatarHolders.length; _loc3_++)
                  {
                     this._avatarHolders[_loc3_]._visible = true;
                     this._avatarHolders[_loc3_].action("stand");
                     this._avatarStates[0] = "stand";
                  }
                  this._titleScreenTime = 0;
                  this._titleScreenStartingY = this._titleScreen._y;
                  this._gameState = code.slapJack.Launcher._STATE_ANIMATE_TITLE_SCREEN;
               }
            }
            break;
         case code.slapJack.Launcher._STATE_ANIMATE_TITLE_SCREEN:
            this.animateTitleScreen();
            break;
         case code.slapJack.Launcher._STATE_TITLE_SCREEN:
            _loc4_ = false;
            if(this._parentContainer.startButton.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
            {
               this._parentContainer.startButton.gotoAndStop(2);
               if(this._listenerMouseButtonPressed)
               {
                  this._transparencyBox._visible = false;
                  this._handCursors[0].gotoAndStop(code.slapJack.Launcher._HAND_CURSOR_SLAP_LABEL);
                  this._titleScreen._visible = this._parentContainer.startButton._visible = false;
                  this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
               }
            }
            else
            {
               this._parentContainer.startButton.gotoAndStop(1);
            }
            break;
         case code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE:
            _loc4_ = false;
            this.updateEarlySlappers();
            this.updateAvatars();
            if(this._listenerPlayerPilePressed)
            {
               this.startDraggingCard();
            }
            else if(!this._playCardTip._visible)
            {
               this.playerDidNotPlayCard();
            }
            break;
         case code.slapJack.Launcher._STATE_PLAYER_TURN_DRAGGING_CARD:
            _loc4_ = false;
            if(this._listenerMouseButtonReleased)
            {
               this.abortDraggingCard();
            }
            else
            {
               this.dragCard();
               this.checkForEarlySlapAction();
               this.updateEarlySlappers();
               this.updateAvatars();
            }
            break;
         case code.slapJack.Launcher._STATE_PLAYER_TURN_PLACING_CARD:
            this.movePlayerCardToTarget();
            this.updateEarlySlappers();
            this.updateAvatars();
            break;
         case code.slapJack.Launcher._STATE_PLAYER_TURN_RETURNING_CARD:
            this.movePlayerCardToPlayer();
            this.updateEarlySlappers();
            this.updateAvatars();
            break;
         case code.slapJack.Launcher._STATE_PLAYER_FAKED_OUT_OPPONENT_RETURN_CARD:
            this.movePlayerCardToPlayer();
            this.updateEarlySlappers();
            this.updateAvatars();
            break;
         case code.slapJack.Launcher._STATE_OPPONENT_WAITING:
            _loc4_ = false;
            if(this._autoPlayTip._visible)
            {
               if(this._pauseTime >= 3 * code.slapJack.Launcher._FRAME_RATE)
               {
                  this._pauseTime = 0;
                  this._autoPlayTip._visible = false;
               }
               else
               {
                  this._pauseTime++;
               }
            }
            else if(this._listenerTargetPilePressed)
            {
               this._penaltyMarker._visible = true;
               this._offendingPlayer = 0;
               this._avatarHolders[this._offendingPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS);
               this._avatarStates[this._offendingPlayer] = code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS;
               this._avatarHolders[this._currentPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS);
               this._avatarStates[this._currentPlayer] = code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS;
               this._cpuFooledPlayerTip._x = this._penaltyTipPlaceholders[this._currentPlayer - 1]._x;
               this._cpuFooledPlayerTip._y = this._penaltyTipPlaceholders[this._currentPlayer - 1]._y;
               this._cpuFooledPlayerTip.gotoAndStop(this._currentPlayer);
               this._cpuFooledPlayerTip._visible = true;
               this.penalizePlayer();
            }
            else
            {
               this.waitForNextPlayer();
            }
            break;
         case code.slapJack.Launcher._STATE_OPPONENT_PLAYING_CARD:
            _loc4_ = false;
            if(this._listenerTargetPilePressed)
            {
               this._penaltyMarker._visible = true;
               this._offendingPlayer = 0;
               this._avatarHolders[this._offendingPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS);
               this._avatarStates[this._offendingPlayer] = code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS;
               this._avatarHolders[this._currentPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS);
               this._avatarStates[this._currentPlayer] = code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS;
               this._cpuFooledPlayerTip._x = this._penaltyTipPlaceholders[this._currentPlayer - 1]._x;
               this._cpuFooledPlayerTip._y = this._penaltyTipPlaceholders[this._currentPlayer - 1]._y;
               this._cpuFooledPlayerTip.gotoAndStop(this._currentPlayer);
               this._cpuFooledPlayerTip._visible = true;
               this.abortOpponentPlayingCard();
            }
            else
            {
               this.moveOpponentCardToTarget();
               this.checkForEarlySlapAction();
               this.updateEarlySlappers();
               this.updateAvatars();
            }
            break;
         case code.slapJack.Launcher._STATE_OPPONENT_RETURNING_CARD:
            this.moveOpponentCardToHand();
            break;
         case code.slapJack.Launcher._STATE_OPPONENT_WAITING_TO_PENALIZE:
            this.waitToPenalize();
            break;
         case code.slapJack.Launcher._STATE_OPPONENT_FAKED_OUT_SOMEONE:
            this.moveOpponentCardToHand();
            break;
         case code.slapJack.Launcher._STATE_SLAP_RACE_OCCURING:
            if(!this._playerSlappedTargetPile)
            {
               _loc4_ = false;
            }
            else
            {
               _loc5_ = false;
            }
            if(this._listenerTargetPilePressed)
            {
               this.registerPlayerSlap();
            }
            if(-1 != this._slapGraphicPlayer)
            {
               this.runSlapGraphicAnimation();
            }
            this.runSlapRace();
            break;
         case code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_RESULTS:
            if(0 == this._slapWinner)
            {
               _loc5_ = false;
            }
            this.moveTargetPileToWinner();
            break;
         case code.slapJack.Launcher._STATE_SLAP_RACE_SHUFFLING:
            if(0 == this._slapWinner)
            {
               _loc5_ = false;
            }
            this.shuffleCards();
            break;
         case code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_PAUSE:
            if(0 == this._slapWinner)
            {
               _loc5_ = false;
            }
            this.waitToEndSlapResults();
            break;
         case code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE:
            _loc4_ = false;
            if(this._listenerTargetPilePressed && 0 != this._currentPlayer)
            {
               this._penaltyMarker._visible = true;
               this._offendingPlayer = 0;
               this._avatarHolders[this._offendingPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS);
               this._avatarStates[this._offendingPlayer] = code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS;
               this._avatarHolders[this._currentPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS);
               this._avatarStates[this._currentPlayer] = code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS;
               this._cpuFooledPlayerTip._x = this._penaltyTipPlaceholders[this._currentPlayer - 1]._x;
               this._cpuFooledPlayerTip._y = this._penaltyTipPlaceholders[this._currentPlayer - 1]._y;
               this._cpuFooledPlayerTip.gotoAndStop(this._currentPlayer);
               this._cpuFooledPlayerTip._visible = true;
               this.penalizePlayer();
            }
            else
            {
               this.waitToMoveToken();
            }
            break;
         case code.slapJack.Launcher._STATE_PENALTY_ENFORCING:
            this.moveCardBetweenPlayers();
            break;
         case code.slapJack.Launcher._STATE_PENALTY_SHUFFLING:
            this.shuffleCards();
            break;
         case code.slapJack.Launcher._STATE_GAME_OVER_REVEAL_RESULT:
            this.revealGameResult();
            break;
         case code.slapJack.Launcher._STATE_GAME_OVER_READY_TO_EXIT:
            _loc4_ = false;
            if(this._parentContainer.exitButton.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
            {
               this._parentContainer.exitButton.gotoAndStop(2);
               if(this._listenerMouseButtonPressed)
               {
                  this.exitGame();
               }
            }
            else
            {
               this._parentContainer.exitButton.gotoAndStop(1);
            }
            break;
      }
      this.updateMouseCursor(_loc5_, _loc4_);
      this.clearAllListeners();
      code.slapJack.Launcher._cardBorderTime += code.slapJack.Launcher._CARD_BORDER_PULSE_SPEED;
      if(code.slapJack.Launcher._cardBorderTime >= 3.141592653589793)
      {
         code.slapJack.Launcher._cardBorderTime = 0;
      }
      for(_loc3_ = 0; _loc3_ < code.slapJack.Launcher._cardBordersArePulsing.length; _loc3_++)
      {
         if(this._playersAlive[_loc3_])
         {
            if(code.slapJack.Launcher._cardBordersArePulsing[_loc3_])
            {
               code.slapJack.Launcher._cardBorders[_loc3_]._alpha = 100 * Math.abs(Math.cos(code.slapJack.Launcher._cardBorderTime));
            }
            else if(code.slapJack.Launcher._cardBorders[_loc3_]._alpha != 100)
            {
               code.slapJack.Launcher._cardBorders[_loc3_]._alpha = 100;
            }
         }
      }
      if(this._tokenAnimationTime >= 0)
      {
         _loc6_ = (this._tokenFullScale + 50) * Math.sin(this._tokenAnimationTime);
         if(_loc6_ < this._tokenFullScale && this._token._xscale > this._tokenFullScale)
         {
            this._token._xscale = this._token._yscale = this._tokenFullScale;
            this._tokenAnimationTime = -1;
         }
         else
         {
            this._token._xscale = this._token._yscale = _loc6_;
            this._tokenAnimationTime += 0.2617993877991494;
         }
      }
      if(!code.slapJack.Launcher._STATE_LOADING_AVATARS)
      {
         for(_loc3_ = 0; _loc3_ < this._avatarStates.length; _loc3_++)
         {
            if(this._avatarHolders[_loc3_].charState == null)
            {
               if(this._avatarStates[_loc3_] == code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS)
               {
                  if(this._avatarAnimationTimers[_loc3_] > 0)
                  {
                     this._avatarAnimationTimers[_loc3_]--;
                  }
                  else
                  {
                     this._avatarHolders[_loc3_].action(code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS);
                     this._avatarStates[_loc3_] = code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS;
                     this._avatarAnimationTimers[_loc3_] = code.slapJack.utils.RandomGenerator.randomInteger(2, 15);
                  }
               }
               else if(this._avatarStates[_loc3_] == code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS)
               {
                  if(this._avatarAnimationTimers[_loc3_] > 0)
                  {
                     this._avatarAnimationTimers[_loc3_]--;
                  }
                  else
                  {
                     this._avatarHolders[_loc3_].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS);
                     this._avatarStates[_loc3_] = code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS;
                     this._avatarAnimationTimers[_loc3_] = code.slapJack.utils.RandomGenerator.randomInteger(2, 15);
                  }
               }
            }
         }
      }
   }
   function updateMouseCursor(allowMouseMovement, dimMouseCursor)
   {
      if(this._parentContainer.closeButtonMC.buttonIconMC.hitTest(_root._x + _root._xmouse, _root._y + _root._ymouse, true))
      {
         if(this._handCursors[0]._visible && this._parentContainer.closeButtonMC._visible)
         {
            this._parentContainer.closeButtonMC.buttonIconMC.gotoAndStop(2);
            this._handCursors[0]._visible = false;
            _root.useArrow();
            _root.pointer._visible = true;
            return;
         }
      }
      else if(!this._handCursors[0]._visible)
      {
         this._parentContainer.closeButtonMC.buttonIconMC.gotoAndStop(1);
         _root.pointer._visible = false;
         this._handCursors[0]._visible = true;
      }
      if(dimMouseCursor && this._handCursors[0]._alpha != code.slapJack.Launcher._HAND_CURSOR_ALPHA_DIM)
      {
         this._handCursors[0]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_DIM;
      }
      else if(!dimMouseCursor && this._handCursors[0]._alpha != code.slapJack.Launcher._HAND_CURSOR_ALPHA_LIT)
      {
         this._handCursors[0]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_LIT;
      }
      if(!allowMouseMovement)
      {
         return;
      }
      this._handCursors[0]._x = this._parentContainer._xmouse;
      this._handCursors[0]._y = this._parentContainer._ymouse;
   }
   function updateCardTallies()
   {
      if(0 == this._cardPiles[0].getCardsLeft())
      {
         this._cardTallies[0].tallyTF.text = "No Cards";
      }
      else if(1 == this._cardPiles[0].getCardsLeft())
      {
         this._cardTallies[0].tallyTF.text = "1 Card";
      }
      else
      {
         this._cardTallies[0].tallyTF.text = this._cardPiles[0].getCardsLeft().toString() + " Cards";
      }
      if(0 == this._cardPiles[0].getCardsLeft())
      {
         this._playerPileTopCardBack._visible = false;
      }
      else if(1 == this._cardPiles[0].getCardsLeft())
      {
         this._playerPileTopCardBack._visible = true;
      }
      for(var _loc2_ = 1; _loc2_ < this._cardTallies.length; _loc2_++)
      {
         if(0 == this._cardPiles[_loc2_].getCardsLeft())
         {
            this._cardTallies[_loc2_].tallyTF.text = "No Cards";
         }
         else if(1 == this._cardPiles[_loc2_].getCardsLeft())
         {
            this._cardTallies[_loc2_].tallyTF.text = "1 Card";
         }
         else
         {
            this._cardTallies[_loc2_].tallyTF.text = this._cardPiles[_loc2_].getCardsLeft().toString() + " Cards";
         }
         if(0 == this._cardPiles[_loc2_].getCardsLeft())
         {
            this._cardTallies[_loc2_].cardIconMC._visible = false;
         }
         else if(1 == this._cardPiles[_loc2_].getCardsLeft())
         {
            this._cardTallies[_loc2_].cardIconMC._visible = true;
         }
      }
      if(0 == this._targetCardPile.getCardsLeft())
      {
         this._targetCardTally.tallyTF.text = "No Cards";
      }
      else if(1 == this._targetCardPile.getCardsLeft())
      {
         this._targetCardTally.tallyTF.text = "1 Card";
      }
      else
      {
         this._targetCardTally.tallyTF.text = this._targetCardPile.getCardsLeft().toString() + " Cards";
      }
      if(0 == this._targetCardPile.getCardsLeft())
      {
         this._targetPileTopCardBack._alpha = 0;
      }
      else if(1 == this._targetCardPile.getCardsLeft())
      {
         this._targetPileTopCardBack._alpha = 100;
      }
   }
   function updateCardBorderAnimationStatus()
   {
      for(var _loc2_ = 0; _loc2_ < code.slapJack.Launcher._cardBordersArePulsing.length; _loc2_++)
      {
         if(!code.slapJack.Launcher._cardBordersArePulsing[_loc2_] && this._playersAlive[_loc2_] && 0 == this._cardPiles[_loc2_].getCardsLeft())
         {
            code.slapJack.Launcher._cardBordersArePulsing[_loc2_] = true;
         }
         else if(code.slapJack.Launcher._cardBordersArePulsing[_loc2_] && !(this._playersAlive[_loc2_] && 0 == this._cardPiles[_loc2_].getCardsLeft()))
         {
            code.slapJack.Launcher._cardBordersArePulsing[_loc2_] = false;
         }
      }
   }
   function animateTitleScreen()
   {
      if(this._titleScreenTime < code.slapJack.Launcher._TITLE_SCREEN_ANIMATION_LENGTH)
      {
         if(this._titleScreenTime < 1.5707963267948966)
         {
            this._titleScreen._y = this._titleScreenStartingY + 530 * Math.sin(this._titleScreenTime);
            this._titleScreenTime += code.slapJack.Launcher._TITLE_SCREEN_ANIMATION_SLOW_INTERVAL;
         }
         else
         {
            this._titleScreen._y = this._titleScreenStartingY + 430 + 100 * Math.sin(this._titleScreenTime);
            this._titleScreenTime += code.slapJack.Launcher._TITLE_SCREEN_ANIMATION_FAST_INTERVAL;
         }
      }
      else
      {
         this._handCursors[0].gotoAndStop(code.slapJack.Launcher._HAND_CURSOR_GRAB_LABEL);
         this._parentContainer.startButton._x = this._titleScreen._x + 320;
         this._parentContainer.startButton._y = this._titleScreen._y + 484.4;
         this._parentContainer.closeButtonMC._visible = true;
         this._gameState = code.slapJack.Launcher._STATE_TITLE_SCREEN;
      }
   }
   function playerDidNotPlayCard()
   {
      if(this._pauseTime >= code.slapJack.Launcher._PLAY_CARD_TIP_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE)
      {
         this._playCardTip._visible = true;
      }
      else
      {
         this._pauseTime++;
      }
   }
   function playerDidNotSlapPile()
   {
      if(this._pauseTime >= code.slapJack.Launcher._SLAP_PILE_TIP_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE)
      {
         this._slapPileTip._visible = true;
      }
      else
      {
         this._pauseTime++;
      }
   }
   function waitToPenalize()
   {
      if(this._pauseTime >= code.slapJack.Launcher._PENALTY_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE)
      {
         this.penalizePlayer();
      }
      else
      {
         this._pauseTime++;
      }
   }
   function penalizePlayer()
   {
      if(-1 == this._offendingPlayer)
      {
         this._token._visible = false;
         return;
      }
      if(this._cardPiles[this._offendingPlayer].getCardsLeft() <= 0)
      {
         this._penaltyMarker._visible = false;
         this._playerFooledCpuTip._visible = this._cpuFooledPlayerTip._visible = this._cpuFooledCpuOffenderTip._visible = this._cpuFooledCpuRewardedTip._visible = false;
         this.hideHandCursors();
         this._playersAlive[this._offendingPlayer] = false;
         this.updateCardBorderAnimationStatus();
         this._cardTallies[this._offendingPlayer]._visible = false;
         code.slapJack.Launcher._cardBorders[this._offendingPlayer]._alpha = code.slapJack.Launcher._AVATAR_ALPHA_DIM;
         this._avatarHolders[this._offendingPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_GAME);
         this._avatarStates[this._offendingPlayer] = null;
         switch(this._offendingPlayer)
         {
            case 0:
               this._parentContainer.a1.charMaskMC._visible = true;
               break;
            case 1:
               this._parentContainer.a2.charMaskMC._visible = true;
               break;
            case 2:
               this._parentContainer.a3.charMaskMC._visible = true;
               break;
            case 3:
               this._parentContainer.a4.charMaskMC._visible = true;
               break;
         }
         _loc2_ = this.getOpponentsLeft();
         if(this._playersAlive[0])
         {
            if(_loc2_ > 0)
            {
               this._pauseTime = 0;
               if(code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_RESULTS == this._lastState)
               {
                  this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_PAUSE;
               }
               else if(code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE == this._lastState)
               {
                  this._gameState = code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE;
               }
               else if(0 == this._currentPlayer)
               {
                  this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
               }
               else
               {
                  if(this._cardPiles[this._currentPlayer].isTopCardJack())
                  {
                     this._fakeOutAttemptsLeft = code.slapJack.utils.RandomGenerator.randomInteger(0, code.slapJack.Launcher._MAX_CPU_FAKE_OUT_ATTEMPTS);
                  }
                  else
                  {
                     this._fakeOutAttemptsLeft = 0;
                  }
                  this.clearAvatars();
                  this._gameState = code.slapJack.Launcher._STATE_OPPONENT_WAITING;
               }
            }
            else
            {
               this.startGameOver(true, false);
            }
         }
         else if(_loc2_ > 1)
         {
            this.startGameOver(false, true);
         }
         else
         {
            this.startGameOver(false, false);
         }
         return;
      }
      this._currentCard = this._cardPiles[this._offendingPlayer].removeCard();
      this.updateCardTallies();
      this.updateCardBorderAnimationStatus();
      if(0 == this._offendingPlayer)
      {
         this._travelingCardStartingScale = this._playerPileTopCardBack._xscale;
      }
      else
      {
         this._travelingCardStartingScale = this._cardTallies[this._offendingPlayer].cardIconMC._width / this._targetPileTopCardBack._width * this._targetPileTopCardBack._xscale;
      }
      if(0 == this._currentPlayer)
      {
         this._travelingCardFinalScale = this._playerPileTopCardBack._xscale;
      }
      else
      {
         this._travelingCardFinalScale = this._cardTallies[this._currentPlayer].cardIconMC._width / this._targetPileTopCardBack._width * this._targetPileTopCardBack._xscale;
      }
      this._travelingCard._xscale = this._travelingCard._yscale = this._travelingCardStartingScale;
      this._travelingCard.gotoAndStop(code.slapJack.Launcher._CARD_BACK_LABEL_NEUTRAL);
      this.initializeTravelingCard(code.slapJack.Launcher._TRAVELING_CARD_SPEED_PLAYER_TO_PLAYER, this.getCardIconLocation(this._offendingPlayer), this.getCardIconLocation(this._currentPlayer));
      this._lastState = this._gameState;
      this._gameState = code.slapJack.Launcher._STATE_PENALTY_ENFORCING;
   }
   function moveCardBetweenPlayers()
   {
      if(this._travelingCardDistance > 0)
      {
         if(this._travelingCardSpeed > this._travelingCardDistance)
         {
            this._travelingCardSpeed = this._travelingCardDistance;
         }
         this._travelingCardDistance -= this._travelingCardSpeed;
         if(this._travelingCardFinalScale > this._travelingCardStartingScale)
         {
            this._travelingCard._xscale = this._travelingCard._yscale = this._travelingCardStartingScale + (this._travelingCardFinalScale - this._travelingCardStartingScale) * ((this._travelingCardStartingDistance - this._travelingCardDistance) / this._travelingCardStartingDistance);
         }
         else if(this._travelingCardFinalScale < this._travelingCardStartingScale)
         {
            this._travelingCard._xscale = this._travelingCard._yscale = this._travelingCardFinalScale + (this._travelingCardStartingScale - this._travelingCardFinalScale) * (1 - (this._travelingCardStartingDistance - this._travelingCardDistance) / this._travelingCardStartingDistance);
         }
         this._travelingCard._x = this.getCardIconLocation(this._currentPlayer).x + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.cos(this._travelingCardAngle);
         this._travelingCard._y = this.getCardIconLocation(this._currentPlayer).y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle);
      }
      else
      {
         this._travelingCard._visible = false;
         this._cardPiles[this._currentPlayer].addCard(this._currentCard);
         this.updateCardTallies();
         this.updateCardBorderAnimationStatus();
         this._penaltyMarker._visible = false;
         this._playerFooledCpuTip._visible = this._cpuFooledPlayerTip._visible = this._cpuFooledCpuOffenderTip._visible = this._cpuFooledCpuRewardedTip._visible = false;
         this.hideHandCursors();
         this._cardPiles[this._currentPlayer].shuffle();
         this.startShufflingCards(this._currentPlayer);
      }
   }
   function flipCard(actualTravelingCardLocationY, maximumScaleY)
   {
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      if(code.slapJack.Launcher._FORWARD_FLIP_MODE == this._flipMode)
      {
         this._flipTime += code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval;
      }
      else
      {
         this._flipTime -= code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval;
      }
      _loc3_ = this._flipTime / code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval;
      if(null == maximumScaleY)
      {
         maximumScaleY = this._cardOriginalScaleY;
      }
      _loc4_ = maximumScaleY * Math.abs(Math.cos(this._flipTime));
      if(code.slapJack.Launcher._FORWARD_FLIP_MODE == this._flipMode && !this._cardFlipped && _loc3_ >= 3.141592653589793 / code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval / 2)
      {
         this._cardFlipped = true;
         this._travelingCard.gotoAndStop("_" + this._currentCard.getLabelAbbreviation());
      }
      else if(code.slapJack.Launcher._BACKWARD_FLIP_MODE == this._flipMode && this._cardFlipped && _loc3_ <= 3.141592653589793 / code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval / 2)
      {
         this._cardFlipped = false;
         this._travelingCard.gotoAndStop(code.slapJack.Launcher._CARD_BACK_LABEL_NEUTRAL);
      }
      this._travelingCard._yscale = _loc4_;
      this._flipShiftY = 0.2 * this._cardOriginalHeight * Math.sin(this._flipTime);
      this._travelingCard._y = actualTravelingCardLocationY + this._flipShiftY;
      if(this._travelingCard._yscale >= maximumScaleY)
      {
         this._travelingCard._yscale = maximumScaleY;
         if(code.slapJack.Launcher._FORWARD_FLIP_MODE == this._flipMode)
         {
            this._flipTime = 3.141592653589793;
         }
         else
         {
            this._flipTime = 0;
         }
         this._flipMode = code.slapJack.Launcher._NO_FLIP_MODE;
         this._flipShiftY = 0;
      }
   }
   function startDraggingCard()
   {
      this._playCardTip._visible = false;
      this._travelingCard._xscale = this._playerPileTopCardBack._xscale;
      this._travelingCard._yscale = this._playerPileTopCardBack._yscale;
      this._travelingCardStartingScale = this._playerPileTopCardBack._xscale;
      this._travelingCardFinalScale = this._targetPileTopCardBack._xscale;
      this._cardOffset.x = this._parentContainer._xmouse - this._playerPileTopCardBack._x;
      this._cardOffset.y = this._parentContainer._ymouse - this._playerPileTopCardBack._y;
      this._cardFlipped = false;
      this._flipMode = code.slapJack.Launcher._NO_FLIP_MODE;
      this._flipTime = this._flipShiftY = 0;
      code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval = code.slapJack.Launcher._CARD_FLIP_ANIMATION_INTERVAL_FAST;
      this._travelingCard._x = this._playerPileTopCardBack._x;
      this._travelingCard._y = this._playerPileTopCardBack._y;
      this._travelingCardStartingDistance = this._playerPileTopCardBack._y - this._targetPileTopCardBack._y;
      this._cardOriginalScaleY = this._travelingCard._yscale;
      this._cardOriginalHeight = this._travelingCard._height;
      this._previousTravelingCardCoordinateY = this._parentContainer._ymouse - this._cardOffset.y;
      this._travelingCardDistance = this._travelingCardStartingDistance;
      this._travelingCard.gotoAndStop(code.slapJack.Launcher._CARD_BACK_LABEL_NEUTRAL);
      this._travelingCard._visible = true;
      this._currentCard = this._cardPiles[0].removeCard();
      this.updateCardTallies();
      this._handCursors[0].gotoAndStop(code.slapJack.Launcher._HAND_CURSOR_GRAB_LABEL);
      this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_DRAGGING_CARD;
   }
   function dragCard()
   {
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      _loc2_ = new flash.geom.Point(this._parentContainer._xmouse - this._cardOffset.x, this._parentContainer._ymouse - this._cardOffset.y);
      if(this._flipMode != code.slapJack.Launcher._FORWARD_FLIP_MODE && _loc2_.y <= code.slapJack.Launcher._CARD_FLIP_POSITION && this._previousTravelingCardCoordinateY > code.slapJack.Launcher._CARD_FLIP_POSITION)
      {
         this._flipMode = code.slapJack.Launcher._FORWARD_FLIP_MODE;
      }
      else if(this._flipMode != code.slapJack.Launcher._BACKWARD_FLIP_MODE && _loc2_.y > code.slapJack.Launcher._CARD_FLIP_POSITION && this._previousTravelingCardCoordinateY <= code.slapJack.Launcher._CARD_FLIP_POSITION)
      {
         this._flipMode = code.slapJack.Launcher._BACKWARD_FLIP_MODE;
      }
      this._previousTravelingCardCoordinateY = _loc2_.y;
      _loc4_ = Math.sqrt(Math.pow(this._travelingCard._x - this._targetPileTopCardBack._x, 2) + Math.pow(this._travelingCard._y - this._targetPileTopCardBack._y, 2));
      _loc3_ = this._travelingCardStartingScale + (this._travelingCardFinalScale - this._travelingCardStartingScale) * ((this._travelingCardStartingDistance - _loc4_) / this._travelingCardStartingDistance);
      this._travelingCard._x = _loc2_.x;
      this._travelingCard._xscale = _loc3_;
      if(this._flipMode != code.slapJack.Launcher._NO_FLIP_MODE)
      {
         this.flipCard(_loc2_.y, _loc3_);
      }
      else
      {
         this._travelingCard._y = _loc2_.y;
         this._travelingCard._yscale = _loc3_;
      }
      if(this.playerCardCompletelyInPlay())
      {
         this.abortDraggingCard();
      }
      else if(this.playerCardPartiallyInPlay())
      {
         this._playArea.gotoAndStop(code.slapJack.Launcher._PLAY_AREA_WARNING_ON_LABEL);
      }
      else
      {
         this._playArea.gotoAndStop(code.slapJack.Launcher._PLAY_AREA_WARNING_OFF_LABEL);
      }
   }
   function abortDraggingCard()
   {
      this._playArea.gotoAndStop(code.slapJack.Launcher._PLAY_AREA_WARNING_OFF_LABEL);
      this._handCursors[0].gotoAndStop(code.slapJack.Launcher._HAND_CURSOR_SLAP_LABEL);
      if(this.playerCardPartiallyInPlay())
      {
         if(!this.viewedAutoPlayHelp && this.playerCardCompletelyInPlay())
         {
            this._autoPlayTip._visible = this.viewedAutoPlayHelp = true;
         }
         this._travelingCardStartingScale = this._travelingCard._xscale;
         this.initializeTravelingCard(code.slapJack.Launcher._TRAVELING_CARD_SPEED_HAND_TO_TARGET, new flash.geom.Point(this._travelingCard._x, this._travelingCard._y - this._flipShiftY), new flash.geom.Point(this._targetPileTopCardBack._x, this._targetPileTopCardBack._y));
         if(!this._cardFlipped || this._flipMode != code.slapJack.Launcher._NO_FLIP_MODE)
         {
            this._flipMode = code.slapJack.Launcher._FORWARD_FLIP_MODE;
         }
         this._pauseTime = 0;
         this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_PLACING_CARD;
      }
      else
      {
         this._oldTravelingCardStartingDistance = this._travelingCardStartingDistance;
         this.initializeTravelingCard(code.slapJack.Launcher._TRAVELING_CARD_SPEED_HAND_TO_PLAYER, new flash.geom.Point(this._travelingCard._x, this._travelingCard._y - this._flipShiftY), new flash.geom.Point(this._playerPileTopCardBack._x, this._playerPileTopCardBack._y));
         if(this._cardFlipped || this._flipMode != code.slapJack.Launcher._NO_FLIP_MODE)
         {
            this._flipMode = code.slapJack.Launcher._BACKWARD_FLIP_MODE;
         }
         this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_RETURNING_CARD;
      }
   }
   function movePlayerCardToTarget()
   {
      if(this._travelingCardDistance > 0)
      {
         _loc3_ = undefined;
         _loc2_ = undefined;
         if(this._travelingCardSpeed > this._travelingCardDistance)
         {
            this._travelingCardDistance = 0;
         }
         else
         {
            this._travelingCardDistance -= this._travelingCardSpeed;
         }
         _loc3_ = Math.sqrt(Math.pow(this._travelingCard._x - this._targetPileTopCardBack._x, 2) + Math.pow(this._travelingCard._y - this._targetPileTopCardBack._y, 2));
         _loc2_ = this._travelingCardStartingScale + (this._travelingCardFinalScale - this._travelingCardStartingScale) * ((this._travelingCardStartingDistance - _loc3_) / this._travelingCardStartingDistance);
         this._travelingCard._x = this._targetPileTopCardBack._x + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.cos(this._travelingCardAngle);
         this._travelingCard._xscale = _loc2_;
         if(code.slapJack.Launcher._FORWARD_FLIP_MODE == this._flipMode)
         {
            this.flipCard(this._targetPileTopCardBack._y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle), _loc2_);
         }
         else
         {
            this._travelingCard._y = this._targetPileTopCardBack._y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle);
            this._travelingCard._yscale = _loc2_;
         }
      }
      else if(code.slapJack.Launcher._FORWARD_FLIP_MODE == this._flipMode)
      {
         this.flipCard(this._targetPileTopCardBack._y);
      }
      else
      {
         this._targetCardPile.addCard(this._currentCard);
         this._targetPileTopCardBack.gotoAndStop("_" + this._currentCard.getLabelAbbreviation());
         this.updateCardTallies();
         this.updateCardBorderAnimationStatus();
         this._travelingCard._visible = false;
         this.newCardPlayed();
      }
   }
   function movePlayerCardToPlayer()
   {
      if(this._travelingCardDistance > 0)
      {
         _loc3_ = undefined;
         _loc2_ = undefined;
         if(this._travelingCardSpeed > this._travelingCardDistance)
         {
            this._travelingCardDistance = 0;
         }
         else
         {
            this._travelingCardDistance -= this._travelingCardSpeed;
         }
         _loc3_ = Math.sqrt(Math.pow(this._travelingCard._x - this._targetPileTopCardBack._x, 2) + Math.pow(this._travelingCard._y - this._targetPileTopCardBack._y, 2));
         _loc2_ = this._travelingCardFinalScale + (this._travelingCardStartingScale - this._travelingCardFinalScale) * (1 - (this._oldTravelingCardStartingDistance - _loc3_) / this._oldTravelingCardStartingDistance);
         this._travelingCard._x = this._playerPileTopCardBack._x + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.cos(this._travelingCardAngle);
         this._travelingCard._xscale = _loc2_;
         if(code.slapJack.Launcher._BACKWARD_FLIP_MODE == this._flipMode)
         {
            this.flipCard(this._playerPileTopCardBack._y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle), _loc2_);
         }
         else
         {
            this._travelingCard._y = this._playerPileTopCardBack._y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle);
            this._travelingCard._yscale = _loc2_;
         }
      }
      else if(code.slapJack.Launcher._BACKWARD_FLIP_MODE == this._flipMode)
      {
         this.flipCard(this._playerPileTopCardBack._y);
      }
      else
      {
         this._travelingCard._visible = false;
         this._cardPiles[0].addCard(this._currentCard);
         this.updateCardTallies();
         if(code.slapJack.Launcher._STATE_PLAYER_FAKED_OUT_OPPONENT_RETURN_CARD == this._gameState)
         {
            this._penaltyMarker._visible = true;
            this.penalizePlayer();
         }
         else
         {
            this._pauseTime = 0;
            this.clearAvatars();
            this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
         }
      }
   }
   function moveOpponentCardToTarget()
   {
      if(this._travelingCardDistance > 0)
      {
         _loc2_ = undefined;
         if(this._reverseOpponentCardTravelingAmount > 1)
         {
            this._reverseOpponentCardTravelingAmount--;
            this._travelingCardDistance += this._reverseOpponentCardTravelingSpeed;
         }
         else if(1 == this._reverseOpponentCardTravelingAmount)
         {
            if(this._reverseOpponentCardTravelPause <= 0)
            {
               this._reverseOpponentCardTravelingAmount--;
            }
            else
            {
               this._reverseOpponentCardTravelPause--;
            }
         }
         else if(this._travelingCardSpeed > this._travelingCardDistance)
         {
            this._travelingCardDistance = 0;
         }
         else
         {
            this._travelingCardDistance -= this._travelingCardSpeed;
         }
         if(!this._cardFlipped && code.slapJack.Launcher._NO_FLIP_MODE == this._flipMode && this._travelingCardDistance < (1 - code.slapJack.Launcher._FLIP_OPPONENT_CARD_PATH_PERCENTAGE) * this._travelingCardStartingDistance)
         {
            this._flipMode = code.slapJack.Launcher._FORWARD_FLIP_MODE;
         }
         _loc2_ = this._travelingCardStartingScale + (this._travelingCardFinalScale - this._travelingCardStartingScale) * ((this._travelingCardStartingDistance - this._travelingCardDistance) / this._travelingCardStartingDistance);
         this._travelingCard._x = this._targetPileTopCardBack._x + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.cos(this._travelingCardAngle);
         this._travelingCard._xscale = _loc2_;
         if(code.slapJack.Launcher._NO_FLIP_MODE == this._flipMode)
         {
            this._travelingCard._y = this._targetPileTopCardBack._y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle);
            this._travelingCard._yscale = _loc2_;
         }
         else
         {
            this.flipCard(this._targetPileTopCardBack._y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle), _loc2_);
         }
      }
      else
      {
         this._targetCardPile.addCard(this._currentCard);
         this._targetPileTopCardBack.gotoAndStop("_" + this._currentCard.getLabelAbbreviation());
         this.updateCardTallies();
         this.updateCardBorderAnimationStatus();
         this._travelingCard._visible = false;
         this._travelingCard._xscale = this._travelingCard._yscale = 100;
         this.newCardPlayed();
      }
   }
   function moveOpponentCardToHand()
   {
      if(this._travelingCardDistance > 0)
      {
         _loc2_ = undefined;
         if(this._travelingCardSpeed > this._travelingCardDistance)
         {
            this._travelingCardDistance = 0;
         }
         else
         {
            this._travelingCardDistance -= this._travelingCardSpeed;
         }
         if(this._cardFlipped || this._flipMode != code.slapJack.Launcher._NO_FLIP_MODE)
         {
            this._flipMode = code.slapJack.Launcher._BACKWARD_FLIP_MODE;
         }
         _loc2_ = this._travelingCardFinalScale + (this._travelingCardStartingScale - this._travelingCardFinalScale) * (1 - (this._travelingCardStartingDistance - this._travelingCardDistance) / this._travelingCardStartingDistance);
         this._travelingCard._x = this.getCardIconLocation(this._currentPlayer).x + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.cos(this._travelingCardAngle);
         this._travelingCard._xscale = _loc2_;
         if(code.slapJack.Launcher._NO_FLIP_MODE == this._flipMode)
         {
            this._travelingCard._y = this.getCardIconLocation(this._currentPlayer).y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle);
            this._travelingCard._yscale = _loc2_;
         }
         else
         {
            this.flipCard(this.getCardIconLocation(this._currentPlayer).y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle), _loc2_);
         }
      }
      else
      {
         this._travelingCard._visible = false;
         this._travelingCard._xscale = this._travelingCard._yscale = 100;
         this._cardPiles[this._currentPlayer].addCard(this._currentCard);
         this.updateCardTallies();
         this._pauseTime = 0;
         this._gameState = code.slapJack.Launcher._STATE_OPPONENT_WAITING_TO_PENALIZE;
      }
   }
   function abortOpponentPlayingCard()
   {
      var _loc2_ = this._travelingCardStartingDistance;
      var _loc3_ = this._travelingCardStartingScale;
      this._travelingCardStartingScale = this._travelingCardFinalScale;
      this._travelingCardFinalScale = _loc3_;
      this.initializeTravelingCard(code.slapJack.Launcher._TRAVELING_CARD_SPEED_HAND_TO_OPPONENT, new flash.geom.Point(this._travelingCard._x, this._travelingCard._y), this.getCardIconLocation(this._currentPlayer));
      this._travelingCardStartingDistance = _loc2_;
      this._gameState = code.slapJack.Launcher._STATE_OPPONENT_RETURNING_CARD;
   }
   function newCardPlayed()
   {
      this.randomlySortBaseSlapSpeeds();
      this.resetFakeOutChances();
      this.resetAvatars();
      if(this._currentCard.isJack())
      {
         this.startSlapRace();
      }
      else if(0 == this._currentPlayer && this.opponentsLackCards())
      {
         this._pauseTime = 0;
         this.clearAvatars();
         this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
      }
      else
      {
         this.queueTokenMove();
      }
   }
   function opponentsLackCards()
   {
      for(var _loc2_ = 1; _loc2_ < this._cardPiles.length; _loc2_++)
      {
         if(this._cardPiles[_loc2_].getCardsLeft() > 0)
         {
            return false;
         }
      }
      return true;
   }
   function moveTargetPileToWinner()
   {
      if(this._travelingCardDistance > 0)
      {
         _loc4_ = undefined;
         if(this._travelingCardSpeed > this._travelingCardDistance)
         {
            this._travelingCardDistance = 0;
         }
         else
         {
            this._travelingCardDistance -= this._travelingCardSpeed;
         }
         if(this._cardFlipped && code.slapJack.Launcher._NO_FLIP_MODE == this._flipMode && this._travelingCardDistance < (1 - code.slapJack.Launcher._FLIP_WINNER_RETURN_CARD_PATH_PERCENTAGE) * this._travelingCardStartingDistance)
         {
            this._flipMode = code.slapJack.Launcher._BACKWARD_FLIP_MODE;
         }
         _loc4_ = this._travelingCardFinalScale + (this._travelingCardStartingScale - this._travelingCardFinalScale) * (1 - (this._travelingCardStartingDistance - this._travelingCardDistance) / this._travelingCardStartingDistance);
         this._travelingCard._x = this.getCardIconLocation(this._slapWinner).x + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.cos(this._travelingCardAngle);
         this._travelingCard._xscale = _loc4_;
         if(code.slapJack.Launcher._NO_FLIP_MODE == this._flipMode)
         {
            this._travelingCard._y = this.getCardIconLocation(this._slapWinner).y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle);
            this._travelingCard._yscale = _loc4_;
         }
         else
         {
            this.flipCard(this.getCardIconLocation(this._slapWinner).y + this._travelingCardDistance * Math.sin(1.5707963267948966 * (this._travelingCardDistance / this._travelingCardStartingDistance)) * Math.sin(this._travelingCardAngle), _loc4_);
         }
      }
      else
      {
         this._travelingCard._visible = false;
         this._travelingCard._xscale = this._travelingCard._yscale = this._targetPileTopCardBack._xscale;
         this._cardPiles[this._slapWinner].addCard(this._currentCard);
         this.updateCardTallies();
         this.updateCardBorderAnimationStatus();
         if(this._targetCardPile.getCardsLeft() > 0)
         {
            this.setupNextCardMoveFromTargetToSlapWinner();
         }
         else
         {
            _loc3_ = 4;
            for(_loc2_ = 0; _loc2_ < code.slapJack.Launcher._NUMBER_OF_PLAYERS; _loc2_++)
            {
               if(0 == this._cardPiles[_loc2_].getCardsLeft())
               {
                  _loc3_--;
               }
            }
            if(this._playersAlive[0] && _loc3_ > 1)
            {
               this._cardPiles[this._slapWinner].shuffle();
               this._lastState = this._gameState;
               this.startShufflingCards(this._slapWinner);
            }
            else
            {
               this._pauseTime = 0;
               this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_PAUSE;
            }
         }
      }
   }
   function initializeMovingTargetPileToWinner()
   {
      for(var _loc2_ = 0; _loc2_ < this._avatarHolders.length; _loc2_++)
      {
         if(this._playersAlive[_loc2_])
         {
            if(_loc2_ == this._slapWinner)
            {
               this._avatarHolders[_loc2_].action(code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS);
               this._avatarStates[_loc2_] = code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS;
            }
            else
            {
               this._avatarHolders[_loc2_].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS);
               this._avatarStates[_loc2_] = code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS;
            }
         }
      }
      this._travelingCard._xscale = this._travelingCard._yscale = this._targetPileTopCardBack._xscale;
      code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval = code.slapJack.Launcher._CARD_FLIP_ANIMATION_INTERVAL_FAST;
      this.setupNextCardMoveFromTargetToSlapWinner();
      this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_RESULTS;
   }
   function setupNextCardMoveFromTargetToSlapWinner()
   {
      this._currentCard = this._targetCardPile.removeCard();
      this._travelingCard.gotoAndStop("_" + this._currentCard.getLabelAbbreviation());
      this._travelingCard._x = this._targetPileTopCardBack._x;
      this._travelingCard._y = this._targetPileTopCardBack._y;
      this._travelingCard._visible = true;
      this.updateCardTallies();
      if(this._targetCardPile.getCardsLeft() > 0)
      {
         this._targetPileTopCardBack.gotoAndStop("_" + this._targetCardPile.getTopCardLabelAbbreviation());
      }
      this._travelingCardStartingScale = this._targetPileTopCardBack._xscale;
      if(0 == this._slapWinner)
      {
         this._travelingCardFinalScale = this._playerPileTopCardBack._xscale;
      }
      else
      {
         this._travelingCardFinalScale = this._cardTallies[this._slapWinner].cardIconMC._width / this._targetPileTopCardBack._width * this._targetPileTopCardBack._xscale;
      }
      this.initializeTravelingCard(code.slapJack.Launcher._TRAVELING_CARD_SPEED_TARGET_TO_PLAYER, new flash.geom.Point(this._targetPileTopCardBack._x, this._targetPileTopCardBack._y), this.getCardIconLocation(this._slapWinner));
      this._cardFlipped = true;
   }
   function waitForNextPlayer()
   {
      if(this._pauseTime >= code.slapJack.Launcher._TURN_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE)
      {
         this._cardFlipped = false;
         this._flipMode = code.slapJack.Launcher._NO_FLIP_MODE;
         this._flipTime = this._flipShiftY = 0;
         code.slapJack.Launcher._currentPlayerCardFlipAnimationInterval = code.slapJack.Launcher._CARD_FLIP_ANIMATION_INTERVAL_SLOW;
         this._currentCard = this._cardPiles[this._currentPlayer].removeCard();
         this.updateCardTallies();
         this._travelingCard.gotoAndStop(code.slapJack.Launcher._CARD_BACK_LABEL_NEUTRAL);
         this._travelingCardFinalScale = this._targetPileTopCardBack._xscale;
         this._travelingCard._xscale = this._travelingCard._yscale = this._travelingCardStartingScale = this._cardTallies[this._currentPlayer].cardIconMC._width / this._targetPileTopCardBack._width * this._travelingCardFinalScale;
         this.initializeTravelingCard(code.slapJack.Launcher._TRAVELING_CARD_SPEED_OPPONENT_TO_TARGET, this.getCardIconLocation(this._currentPlayer), new flash.geom.Point(this._targetPileTopCardBack._x, this._targetPileTopCardBack._y));
         this._gameState = code.slapJack.Launcher._STATE_OPPONENT_PLAYING_CARD;
      }
      else
      {
         this._pauseTime++;
      }
   }
   function initializeTravelingCard(newSpeed, startPoint, endPoint)
   {
      this._travelingCardSpeed = newSpeed;
      this._travelingCardStartingDistance = this._travelingCardDistance = Math.sqrt(Math.pow(startPoint.x - endPoint.x, 2) + Math.pow(startPoint.y - endPoint.y, 2));
      this._travelingCardAngle = Math.atan2(startPoint.y - endPoint.y, startPoint.x - endPoint.x);
      this._travelingCard._x = startPoint.x;
      this._travelingCard._y = startPoint.y;
      this._cardOriginalHeight = this._travelingCard._height;
      this._travelingCard._visible = true;
   }
   function startShufflingCards(playerToShuffle)
   {
      this._autoPlayTip._visible = false;
      this._shufflePlayer = playerToShuffle;
      if(1 == this._cardTallies[this._shufflePlayer].getCardsLength())
      {
         this._pauseTime = 0;
         if(code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_RESULTS == this._lastState)
         {
            this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_PAUSE;
         }
         else if(code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE == this._lastState)
         {
            this._gameState = code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE;
         }
         else if(0 == this._currentPlayer)
         {
            this.clearAvatars();
            this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
         }
         else
         {
            if(this._cardPiles[this._currentPlayer].isTopCardJack())
            {
               this._fakeOutAttemptsLeft = code.slapJack.utils.RandomGenerator.randomInteger(0, code.slapJack.Launcher._MAX_CPU_FAKE_OUT_ATTEMPTS);
            }
            else
            {
               this._fakeOutAttemptsLeft = 0;
            }
            this.clearAvatars();
            this._gameState = code.slapJack.Launcher._STATE_OPPONENT_WAITING;
         }
      }
      this._cardOriginalPosition = this._travelingCard._x = this.getCardIconLocation(playerToShuffle).x;
      this._travelingCard._y = this.getCardIconLocation(playerToShuffle).y;
      if(0 == this._shufflePlayer)
      {
         this._travelingCard._xscale = this._travelingCard._yscale = this._playerPileTopCardBack._xscale;
      }
      else
      {
         this._travelingCard._xscale = this._travelingCard._yscale = this._cardTallies[this._shufflePlayer].cardIconMC._width / this._targetPileTopCardBack._width * this._targetPileTopCardBack._xscale;
      }
      if(0 == this._shufflePlayer || 2 == this._shufflePlayer)
      {
         this._maxShuffleShift = this._MAX_SHUFFLE_SHIFT_FACTOR * this._travelingCard._height;
      }
      else
      {
         this._maxShuffleShift = this._MAX_SHUFFLE_SHIFT_FACTOR * this._travelingCard._width;
      }
      this._lastShuffleShifts[0] = 0;
      this._lastShuffleShifts[1] = 0;
      this._shuffleIterationsRemaining = code.slapJack.Launcher._SHUFFLE_ITERATIONS;
      this._shuffleTime = 0;
      this._travelingCard._visible = true;
      this._pauseTime = 0;
      if(code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_RESULTS == this._lastState)
      {
         this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_SHUFFLING;
      }
      else
      {
         this._gameState = code.slapJack.Launcher._STATE_PENALTY_SHUFFLING;
      }
   }
   function shuffleCards()
   {
      if(this._pauseTime > 0)
      {
         this._pauseTime--;
      }
      else if(this._shuffleIterationsRemaining > 0)
      {
         _loc2_ = this._maxShuffleShift * Math.sin(this._shuffleTime);
         if(3 == this._shufflePlayer)
         {
            this._travelingCard._x = this._cardOriginalPosition - _loc2_;
         }
         else
         {
            this._travelingCard._x = this._cardOriginalPosition + _loc2_;
         }
         if(this._lastShuffleShifts[1] < this._lastShuffleShifts[0] && _loc2_ < this._lastShuffleShifts[0])
         {
            if(0 == this._shufflePlayer)
            {
               this._playerPileTopCardBack.swapDepths(this._travelingCard);
            }
            else
            {
               this._cardTallies[this._shufflePlayer].swapDepths(this._travelingCard);
            }
         }
         this._lastShuffleShifts[1] = this._lastShuffleShifts[0];
         this._lastShuffleShifts[0] = _loc2_;
         this._shuffleTime += this._SHUFFLE_SPEED;
         if(this._shuffleTime >= 3.141592653589793)
         {
            this._shuffleTime = 0;
            this._shuffleIterationsRemaining--;
            this._travelingCard._x = this._cardOriginalPosition;
            this._travelingCard._visible = false;
            if(0 == this._shufflePlayer)
            {
               this._playerPileTopCardBack.swapDepths(this._travelingCard);
            }
            else
            {
               this._cardTallies[this._shufflePlayer].swapDepths(this._travelingCard);
            }
            this._travelingCard._visible = true;
            this._pauseTime = code.slapJack.Launcher._SHUFFLE_SHIFT_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE;
         }
      }
      else
      {
         this._travelingCard._visible = false;
         this._pauseTime = 0;
         if(code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_RESULTS == this._lastState)
         {
            this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_FINAL_PAUSE;
         }
         else if(code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE == this._lastState)
         {
            this._gameState = code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE;
         }
         else if(0 == this._currentPlayer)
         {
            this.clearAvatars();
            this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
         }
         else
         {
            if(this._cardPiles[this._currentPlayer].isTopCardJack())
            {
               this._fakeOutAttemptsLeft = code.slapJack.utils.RandomGenerator.randomInteger(0, code.slapJack.Launcher._MAX_CPU_FAKE_OUT_ATTEMPTS);
            }
            else
            {
               this._fakeOutAttemptsLeft = 0;
            }
            this.clearAvatars();
            this._gameState = code.slapJack.Launcher._STATE_OPPONENT_WAITING;
         }
      }
   }
   function queueTokenMove()
   {
      this._pauseTime = 0;
      this._gameState = code.slapJack.Launcher._STATE_TOKEN_WAITING_TO_MOVE;
   }
   function waitToMoveToken()
   {
      if(this._pauseTime >= code.slapJack.Launcher._PRE_TOKEN_MOVE_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE)
      {
         this.moveToken();
      }
      else
      {
         this._pauseTime++;
      }
   }
   function moveToken()
   {
      var _loc2_ = this._currentPlayer;
      do
      {
         this._currentPlayer++;
         if(code.slapJack.Launcher._NUMBER_OF_PLAYERS == this._currentPlayer)
         {
            this._currentPlayer = 0;
         }
      }
      while(0 == this._cardPiles[this._currentPlayer].getCardsLeft());
      this._token._visible = false;
      this._token._x = this._tokenPlaceholders[this._currentPlayer]._x;
      this._token._y = this._tokenPlaceholders[this._currentPlayer]._y;
      this._token._xscale = this._token._yscale = 0;
      this._token._visible = true;
      this._tokenAnimationTime = 0;
      this._pauseTime = 0;
      if(0 == this._currentPlayer)
      {
         this.clearAvatars();
         this._gameState = code.slapJack.Launcher._STATE_PLAYER_TURN_INACTIVE;
      }
      else
      {
         if(this._cardPiles[this._currentPlayer].isTopCardJack())
         {
            this._fakeOutAttemptsLeft = code.slapJack.utils.RandomGenerator.randomInteger(0, code.slapJack.Launcher._MAX_CPU_FAKE_OUT_ATTEMPTS);
         }
         else
         {
            this._fakeOutAttemptsLeft = 0;
         }
         this.clearAvatars();
         this._gameState = code.slapJack.Launcher._STATE_OPPONENT_WAITING;
      }
   }
   function startSlapRace()
   {
      var _loc2_ = undefined;
      for(_loc2_ = 1; _loc2_ < this._slapDistances.length; _loc2_++)
      {
         if(!this._slappingEarly[_loc2_])
         {
            this._slapDistances[_loc2_] = code.slapJack.Launcher._SLAP_STARTING_TRAVEL_DISTANCE;
         }
      }
      for(_loc2_ = 1; _loc2_ < this._slapSpeeds.length; _loc2_++)
      {
         if(!this._slappingEarly[_loc2_])
         {
            this._slapSpeeds[_loc2_] = code.slapJack.Launcher._BASE_SLAP_SPEEDS[code.slapJack.Launcher._slapSpeedsBaseIndeces[_loc2_ - 1]];
         }
      }
      for(_loc2_ = 1; _loc2_ < this._handCursors.length; _loc2_++)
      {
         this.setHandCursorPosition(_loc2_);
         this._handCursors[_loc2_]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_LIT;
         this._handCursors[_loc2_]._visible = true;
      }
      this.resetSlappingEarlyStatuses();
      this._slapWinner = -1;
      this._playerSlappedTargetPile = false;
      this._pauseTime = 0;
      this._gameState = code.slapJack.Launcher._STATE_SLAP_RACE_OCCURING;
   }
   function runSlapRace()
   {
      var _loc3_ = true;
      for(var _loc2_ = 1; _loc2_ < this._handCursors.length; _loc2_++)
      {
         if(this._playersAlive[_loc2_])
         {
            if(this._slapDistances[_loc2_] > 0)
            {
               if(this._slapSpeeds[_loc2_] > this._slapDistances[_loc2_])
               {
                  this._slapDistances[_loc2_] = 0;
               }
               else
               {
                  this._slapDistances[_loc2_] -= this._slapSpeeds[_loc2_];
               }
               this.setHandCursorPosition(_loc2_);
               if(0 == this._slapDistances[_loc2_])
               {
                  this._handCursors[_loc2_]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_DIM;
               }
               _loc3_ = false;
            }
            else if(-1 == this._slapWinner)
            {
               this._slapWinner = _loc2_;
               this.startSlapGraphicAnimation(this._slapWinner);
            }
         }
      }
      if(_loc3_ && -1 == this._slapGraphicPlayer)
      {
         if(this._playerSlappedTargetPile)
         {
            this._slapPileTip._visible = false;
            this.showOnlyHandCursor(this._slapWinner);
            this.initializeMovingTargetPileToWinner();
         }
         else
         {
            this.playerDidNotSlapPile();
         }
      }
   }
   function registerPlayerSlap()
   {
      this._playerSlappedTargetPile = true;
      this._handCursors[0]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_DIM;
      if(-1 == this._slapWinner)
      {
         this._slapWinner = 0;
         this.startSlapGraphicAnimation(this._slapWinner);
      }
   }
   function checkForEarlySlapAction()
   {
      if(!this._currentCard.isJack())
      {
         return;
      }
      var _loc3_ = undefined;
      if(0 == this._currentPlayer)
      {
         _loc3_ = Math.sqrt(Math.pow(this._travelingCard._x - this._targetPileTopCardBack._x, 2) + Math.pow(this._travelingCard._y - this._targetPileTopCardBack._y, 2));
         if(_loc3_ < code.slapJack.Launcher._PLAYER_FAKEOUT_DISTANCE && this._travelingCardDistance >= code.slapJack.Launcher._PLAYER_FAKEOUT_DISTANCE)
         {
            for(_loc2_ = 1; _loc2_ < this._slappingEarly.length; _loc2_++)
            {
               if(this._playersAlive[_loc2_] && this._avatarTimes[_loc2_] <= 0 && !this._slappingEarly[_loc2_])
               {
                  this.attemptFakeOut(_loc2_);
               }
            }
         }
         this._travelingCardDistance = _loc3_;
      }
      else if(this._fakeOutAttemptsLeft > 0)
      {
         if(this._travelingCardDistance < code.slapJack.Launcher._OPPONENT_FAKEOUT_DISTANCE)
         {
            this._fakeOutAttemptsLeft--;
            for(_loc2_ = 1; _loc2_ < this._slappingEarly.length; _loc2_++)
            {
               if(_loc2_ != this._currentPlayer && this._playersAlive[_loc2_] && this._avatarTimes[_loc2_] <= 0 && !this._slappingEarly[_loc2_])
               {
                  this.attemptFakeOut(_loc2_);
                  this._reverseOpponentCardTravelingAmount = code.slapJack.utils.RandomGenerator.randomInteger(5, code.slapJack.Launcher._REVERSE_OPPONENT_CARD_TRAVELING_AMOUNT) + 1;
                  this._reverseOpponentCardTravelingSpeed = code.slapJack.utils.RandomGenerator.randomInteger(5, code.slapJack.Launcher._TRAVELING_CARD_SPEED_OPPONENT_TO_TARGET);
                  this._reverseOpponentCardTravelPause = code.slapJack.utils.RandomGenerator.randomInteger(5, 10);
               }
            }
         }
      }
   }
   function attemptFakeOut(possibleFool)
   {
      if(Math.random() < this._attentionChances[possibleFool])
      {
         this._avatarTimes[possibleFool] = code.slapJack.Launcher._FRAME_RATE * code.slapJack.Launcher._AVATAR_BRIEF_EXCITEMENT_LENGTH;
         if(Math.random() < this._fakeOutChances[possibleFool])
         {
            this._slappingEarly[possibleFool] = true;
            this._slapDistances[possibleFool] = code.slapJack.Launcher._SLAP_STARTING_TRAVEL_DISTANCE;
            this._slapSpeeds[possibleFool] = code.slapJack.Launcher._BASE_SLAP_SPEEDS[code.slapJack.Launcher._slapSpeedsBaseIndeces[possibleFool - 1]];
            this.setHandCursorPosition(possibleFool);
            this._handCursors[possibleFool]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_LIT;
            this._handCursors[possibleFool]._visible = true;
         }
      }
      if(0 == this._currentPlayer)
      {
         this._attentionChances[possibleFool] -= code.slapJack.Launcher._PLAYER_ATTENTION_CHANCE_DECREMENT;
      }
      else
      {
         this._attentionChances[possibleFool] -= code.slapJack.Launcher._OPPONENT_ATTENTION_CHANCE_DECREMENT;
      }
   }
   function updateEarlySlappers()
   {
      for(var _loc2_ = 1; _loc2_ < this._slappingEarly.length; _loc2_++)
      {
         if(this._slappingEarly[_loc2_])
         {
            if(this._slapDistances[_loc2_] > 0)
            {
               if(this._slapSpeeds[_loc2_] > this._slapDistances[_loc2_])
               {
                  this._slapDistances[_loc2_] = 0;
               }
               else
               {
                  this._slapDistances[_loc2_] -= this._slapSpeeds[_loc2_];
               }
               this.setHandCursorPosition(_loc2_);
               if(0 == this._slapDistances[_loc2_])
               {
                  this._handCursors[_loc2_]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_DIM;
               }
            }
            else
            {
               this.showOnlyHandCursor(_loc2_);
               this.resetSlappingEarlyStatuses();
               this.clearAvatars(_loc2_);
               this.resetFakeOutChances();
               this._offendingPlayer = _loc2_;
               this.clearAvatars();
               this._avatarHolders[this._offendingPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS);
               this._avatarStates[this._offendingPlayer] = code.slapJack.Launcher._AVATAR_ACTION_LOSE_CARDS;
               this._avatarHolders[this._currentPlayer].action(code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS);
               this._avatarStates[this._currentPlayer] = code.slapJack.Launcher._AVATAR_ACTION_GET_CARDS;
               this._playArea.gotoAndStop(code.slapJack.Launcher._PLAY_AREA_WARNING_OFF_LABEL);
               this._handCursors[0].gotoAndStop(code.slapJack.Launcher._HAND_CURSOR_SLAP_LABEL);
               if(0 == this._currentPlayer)
               {
                  this._gameState = code.slapJack.Launcher._STATE_PLAYER_FAKED_OUT_OPPONENT_RETURN_CARD;
               }
               else
               {
                  this.abortOpponentPlayingCard();
                  this._gameState = code.slapJack.Launcher._STATE_OPPONENT_FAKED_OUT_SOMEONE;
               }
               if(0 == this._currentPlayer)
               {
                  this._playerFooledCpuTip._x = this._penaltyTipPlaceholders[this._offendingPlayer - 1]._x;
                  this._playerFooledCpuTip._y = this._penaltyTipPlaceholders[this._offendingPlayer - 1]._y;
                  this._playerFooledCpuTip.gotoAndStop(this._offendingPlayer);
                  this._playerFooledCpuTip._visible = true;
               }
               else
               {
                  this._cpuFooledCpuOffenderTip._x = this._penaltyTipPlaceholders[this._offendingPlayer - 1]._x;
                  this._cpuFooledCpuOffenderTip._y = this._penaltyTipPlaceholders[this._offendingPlayer - 1]._y;
                  this._cpuFooledCpuOffenderTip.gotoAndStop(this._offendingPlayer);
                  this._cpuFooledCpuRewardedTip._x = this._penaltyTipPlaceholders[this._currentPlayer - 1]._x;
                  this._cpuFooledCpuRewardedTip._y = this._penaltyTipPlaceholders[this._currentPlayer - 1]._y;
                  this._cpuFooledCpuRewardedTip.gotoAndStop(this._currentPlayer);
                  this._cpuFooledCpuOffenderTip._visible = this._cpuFooledCpuRewardedTip._visible = true;
               }
               return;
            }
         }
      }
   }
   function updateAvatars()
   {
      for(var _loc2_ = 1; _loc2_ < this._avatarHolders.length; _loc2_++)
      {
         if(!this._slappingEarly[_loc2_] && this._avatarTimes[_loc2_] > 0)
         {
            this._avatarTimes[_loc2_]--;
         }
      }
   }
   function clearAvatars(exceptionAvatar)
   {
      for(var _loc2_ = 0; _loc2_ < this._avatarHolders.length; _loc2_++)
      {
         if(_loc2_ != exceptionAvatar && this._playersAlive[_loc2_])
         {
            if(this._cardPiles[_loc2_].getCardsLeft() > 0)
            {
               if(this._avatarStates[_loc2_] != "stand")
               {
                  this._avatarStates[_loc2_] = "stand";
                  this._avatarHolders[_loc2_].action("stand");
               }
            }
            else if(this._avatarStates[_loc2_] != code.slapJack.Launcher._AVATAR_ACTION_NO_CARDS)
            {
               this._avatarStates[_loc2_] = code.slapJack.Launcher._AVATAR_ACTION_NO_CARDS;
               this._avatarHolders[_loc2_].action(code.slapJack.Launcher._AVATAR_ACTION_NO_CARDS);
            }
         }
      }
   }
   function startSlapGraphicAnimation(playerWhoSlapped)
   {
      this._slapGraphicPlayer = playerWhoSlapped;
      this._slapGraphicTime = 1.5707963267948966;
      this._slapGraphics[this._slapGraphicPlayer]._x = this._targetPileTopCardBack._x;
      this._slapGraphics[this._slapGraphicPlayer]._y = this._targetPileTopCardBack._y;
      this._slapGraphicStartingScale = this._slapGraphics[this._slapGraphicPlayer]._xscale;
      this._slapGraphics[this._slapGraphicPlayer]._xscale = this._slapGraphics[this._slapGraphicPlayer]._yscale = 0;
      this._slapGraphics[this._slapGraphicPlayer]._visible = true;
   }
   function runSlapGraphicAnimation()
   {
      var _loc2_ = undefined;
      if(this._slapGraphicTime < 1.0471975511965976)
      {
         _loc2_ = this._slapGraphicTime / 1.0471975511965976 * 1.5707963267948966;
      }
      else if(this._slapGraphicTime > 2.0943951023931953)
      {
         _loc2_ = 1.5707963267948966 + (this._slapGraphicTime - 2.0943951023931953) / 1.0471975511965976 * 1.5707963267948966;
      }
      else
      {
         _loc2_ = 1.5707963267948966;
      }
      this._slapGraphics[this._slapGraphicPlayer]._xscale = this._slapGraphics[this._slapGraphicPlayer]._yscale = code.slapJack.Launcher._SLAP_GRAPHIC_MAX_SCALE_FACTOR * Math.sin(_loc2_) * this._slapGraphicStartingScale;
      this._slapGraphicTime += code.slapJack.Launcher._SLAP_GRAPHIC_ANIMATION_INTERVAL;
      if(this._slapGraphicTime >= 3.141592653589793)
      {
         this._slapGraphics[this._slapGraphicPlayer]._visible = false;
         this._slapGraphics[this._slapGraphicPlayer]._xscale = this._slapGraphics[this._slapGraphicPlayer]._yscale = this._slapGraphicStartingScale;
         this._slapGraphicPlayer = -1;
      }
   }
   function resetFakeOutChances()
   {
      var _loc2_ = undefined;
      for(_loc2_ = 0; _loc2_ < this._attentionChances.length; _loc2_++)
      {
         this._attentionChances[_loc2_] = code.slapJack.Launcher._STARTING_ATTENTION_CHANCE;
      }
      for(_loc2_ = 0; _loc2_ < this._fakeOutChances.length; _loc2_++)
      {
         this._fakeOutChances[_loc2_] = code.slapJack.Launcher._STARTING_FAKE_OUT_CHANCE;
      }
   }
   function waitToEndSlapResults()
   {
      var _loc3_ = undefined;
      if(this._pauseTime >= code.slapJack.Launcher._AFTER_SLAP_RESULTS_PAUSE_LENGTH * code.slapJack.Launcher._FRAME_RATE)
      {
         this._handCursors[0]._alpha = code.slapJack.Launcher._HAND_CURSOR_ALPHA_DIM;
         if(0 != this._slapWinner)
         {
            this._handCursors[this._slapWinner]._visible = false;
            this._handCursors[0]._visible = true;
         }
         for(_loc2_ = 0; _loc2_ < this._cardPiles.length; _loc2_++)
         {
            if(this._playersAlive[_loc2_] && 0 == this._cardPiles[_loc2_].getCardsLeft())
            {
               this._playersAlive[_loc2_] = false;
               this._avatarHolders[_loc2_].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_GAME);
               this._avatarStates[_loc2_] = null;
               switch(_loc2_)
               {
                  case 0:
                     this._parentContainer.a1.charMaskMC._visible = true;
                     break;
                  case 1:
                     this._parentContainer.a2.charMaskMC._visible = true;
                     break;
                  case 2:
                     this._parentContainer.a3.charMaskMC._visible = true;
                     break;
                  case 3:
                     this._parentContainer.a4.charMaskMC._visible = true;
                     break;
               }
               this.updateCardBorderAnimationStatus();
               this._cardTallies[_loc2_]._visible = false;
               code.slapJack.Launcher._cardBorders[_loc2_]._alpha = code.slapJack.Launcher._AVATAR_ALPHA_DIM;
            }
         }
         _loc3_ = this.getOpponentsLeft();
         if(this._playersAlive[0])
         {
            if(_loc3_ > 0)
            {
               this.moveToken();
            }
            else
            {
               this.startGameOver(true, false);
            }
         }
         else if(_loc3_ > 1)
         {
            this.startGameOver(false, true);
         }
         else
         {
            this.startGameOver(false, false);
         }
      }
      else
      {
         this._pauseTime++;
      }
   }
   function startGameOver(playerWon, gameFinishedEarly)
   {
      this._playerWon = playerWon;
      this._gameFinishedEarly = gameFinishedEarly;
      if(this._playerWon)
      {
         this._avatarHolders[0].action(code.slapJack.Launcher._AVATAR_ACTION_WIN_GAME);
         this._avatarStates[0] = this._avatarStates[1] = this._avatarStates[2] = this._avatarStates[3] = null;
         this._gameOverMessage = this._winMessage;
      }
      else
      {
         this.clearAvatars();
         this._avatarHolders[0].action(code.slapJack.Launcher._AVATAR_ACTION_LOSE_GAME);
         this._avatarStates[0] = null;
         if(!gameFinishedEarly)
         {
            if(this._cardPiles[1].getCardsLeft() > 0)
            {
               this._avatarHolders[1].action(code.slapJack.Launcher._AVATAR_ACTION_WIN_GAME);
            }
            else if(this._cardPiles[2].getCardsLeft() > 0)
            {
               this._avatarHolders[2].action(code.slapJack.Launcher._AVATAR_ACTION_WIN_GAME);
            }
            else
            {
               this._avatarHolders[3].action(code.slapJack.Launcher._AVATAR_ACTION_WIN_GAME);
            }
         }
         this._avatarStates[0] = this._avatarStates[1] = this._avatarStates[2] = this._avatarStates[3] = null;
         this._gameOverMessage = this._loseMessage;
      }
      this._transparencyBox._alpha = 0;
      this._transparencyBox._visible = true;
      code.slapJack.Launcher._gameOverMessageStartingY = this._gameOverMessage._y;
      this._gameOverMessageTime = 0;
      this._gameState = code.slapJack.Launcher._STATE_GAME_OVER_REVEAL_RESULT;
   }
   function revealGameResult()
   {
      if(this._gameOverMessageTime < code.slapJack.Launcher._GAME_OVER_MESSAGE_ANIMATION_LENGTH)
      {
         if(this._gameOverMessageTime <= 1.5707963267948966)
         {
            this._transparencyBox._alpha = 25 * Math.sin(this._gameOverMessageTime);
         }
         else
         {
            this._transparencyBox._alpha = 25;
         }
         if(this._gameOverMessageTime < 1.5707963267948966)
         {
            this._gameOverMessage._y = code.slapJack.Launcher._gameOverMessageStartingY + 330 * Math.sin(this._gameOverMessageTime);
            this._gameOverMessageTime += code.slapJack.Launcher._GAME_OVER_MESSAGE_ANIMATION_FAST_INTERVAL;
         }
         else
         {
            this._gameOverMessage._y = code.slapJack.Launcher._gameOverMessageStartingY + 280 + 50 * Math.sin(this._gameOverMessageTime);
            this._gameOverMessageTime += code.slapJack.Launcher._GAME_OVER_MESSAGE_ANIMATION_SLOW_INTERVAL;
         }
      }
      else
      {
         if(this._gameOverMessage == this._winMessage)
         {
            this._parentContainer.exitButton._x = this._gameOverMessage._x + 320;
            this._parentContainer.exitButton._y = this._gameOverMessage._y + 275.5;
         }
         else if(this._gameOverMessage == this._loseMessage)
         {
            this._parentContainer.exitButton._x = this._gameOverMessage._x + 320.5;
            this._parentContainer.exitButton._y = this._gameOverMessage._y + 287.7;
         }
         this._handCursors[0].gotoAndStop(code.slapJack.Launcher._HAND_CURSOR_GRAB_LABEL);
         this._gameOverMessageTime = 0;
         this._gameState = code.slapJack.Launcher._STATE_GAME_OVER_READY_TO_EXIT;
      }
   }
   function exitGame()
   {
      this._gameState = code.slapJack.Launcher._STATE_GAME_OVER_EXITING;
      if(this._playerWon)
      {
         _root.camera.scene.playerWon();
      }
      else if(this._gameFinishedEarly)
      {
         _root.camera.scene.playerLostBig();
      }
      else
      {
         _root.camera.scene.playerLostBarely();
      }
   }
   function setHandCursorPosition(cursorIndex)
   {
      this._handCursors[cursorIndex]._x = code.slapJack.Launcher._SLAP_FINISH_LOCATION.x + this._slapDistances[cursorIndex] * Math.cos(code.slapJack.Launcher._SLAP_TRAVEL_ANGLES[cursorIndex]);
      this._handCursors[cursorIndex]._y = code.slapJack.Launcher._SLAP_FINISH_LOCATION.y + this._slapDistances[cursorIndex] * Math.sin(code.slapJack.Launcher._SLAP_TRAVEL_ANGLES[cursorIndex]);
   }
   function hideHandCursors()
   {
      for(var _loc2_ = 1; _loc2_ < code.slapJack.Launcher._NUMBER_OF_PLAYERS; _loc2_++)
      {
         this._handCursors[_loc2_]._visible = false;
      }
   }
   function showOnlyHandCursor(handCursorToShow)
   {
      for(var _loc2_ = 1; _loc2_ < code.slapJack.Launcher._NUMBER_OF_PLAYERS; _loc2_++)
      {
         if(handCursorToShow == _loc2_)
         {
            this._handCursors[_loc2_]._visible = true;
         }
         else
         {
            this._handCursors[_loc2_]._visible = false;
         }
      }
   }
   function playerCardPartiallyInPlay()
   {
      return this.topLeftTravelingCardCornerInPlay() || this.topRightTravelingCardCornerInPlay() || this.bottomLeftTravelingCardCornerInPlay() || this.bottomRightTravelingCardCornerInPlay();
   }
   function playerCardCompletelyInPlay()
   {
      return this.topLeftTravelingCardCornerInPlay() && this.topRightTravelingCardCornerInPlay() && this.bottomLeftTravelingCardCornerInPlay() && this.bottomRightTravelingCardCornerInPlay();
   }
   function topLeftTravelingCardCornerInPlay()
   {
      return this.pointInPlay(new flash.geom.Point(this._travelingCard._x - 0.5 * this._travelingCard._width, this._travelingCard._y - 0.5 * this._travelingCard._height));
   }
   function topRightTravelingCardCornerInPlay()
   {
      return this.pointInPlay(new flash.geom.Point(this._travelingCard._x + 0.5 * this._travelingCard._width, this._travelingCard._y - 0.5 * this._travelingCard._height));
   }
   function bottomLeftTravelingCardCornerInPlay()
   {
      return this.pointInPlay(new flash.geom.Point(this._travelingCard._x - 0.5 * this._travelingCard._width, this._travelingCard._y + 0.5 * this._travelingCard._height));
   }
   function bottomRightTravelingCardCornerInPlay()
   {
      return this.pointInPlay(new flash.geom.Point(this._travelingCard._x + 0.5 * this._travelingCard._width, this._travelingCard._y + 0.5 * this._travelingCard._height));
   }
   function pointInPlay(testPoint)
   {
      return this.coordinateBelowTopPlayAreaBorder(testPoint.y) && this.coordinateAboveBottomPlayAreaBorder(testPoint.y) && this.coordinateRightOfLeftPlayAreaBorder(testPoint.x) && this.coordinateLeftOfRightPlayAreaBorder(testPoint.x);
   }
   function coordinateBelowTopPlayAreaBorder(yCoordinate)
   {
      return yCoordinate <= this._playArea._y + 0.5 * this._playArea._height;
   }
   function coordinateAboveBottomPlayAreaBorder(yCoordinate)
   {
      return yCoordinate <= this._playArea._y + 0.5 * this._playArea._height;
   }
   function coordinateRightOfLeftPlayAreaBorder(xCoordinate)
   {
      return xCoordinate >= this._playArea._x - 0.5 * this._playArea._width;
   }
   function coordinateLeftOfRightPlayAreaBorder(xCoordinate)
   {
      return xCoordinate <= this._playArea._x + 0.5 * this._playArea._width;
   }
   function getCardIconLocation(playerNumber)
   {
      if(0 == playerNumber)
      {
         return new flash.geom.Point(this._playerPileTopCardBack._x, this._playerPileTopCardBack._y);
      }
      return new flash.geom.Point(this._cardTallies[playerNumber]._x + this._cardTallies[playerNumber].cardIconMC._x, this._cardTallies[playerNumber]._y + this._cardTallies[playerNumber].cardIconMC._y);
   }
   function getOpponentsLeft()
   {
      var _loc3_ = code.slapJack.Launcher._NUMBER_OF_PLAYERS - 1;
      for(var _loc2_ = 1; _loc2_ < this._playersAlive.length; _loc2_++)
      {
         if(!this._playersAlive[_loc2_])
         {
            _loc3_--;
         }
      }
      return _loc3_;
   }
   function isPlayerSlappingEarly()
   {
      for(var _loc2_ = 1; _loc2_ < this._slappingEarly.length; _loc2_++)
      {
         if(this._slappingEarly[_loc2_])
         {
            return true;
         }
      }
      return false;
   }
   function resetSlappingEarlyStatuses()
   {
      for(var _loc2_ = 0; _loc2_ < this._slappingEarly.length; _loc2_++)
      {
         this._slappingEarly[_loc2_] = false;
      }
   }
   function randomlySortBaseSlapSpeeds()
   {
      var _loc1_ = undefined;
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      for(var _loc3_ = 0; _loc3_ < 25; _loc3_++)
      {
         _loc1_ = code.slapJack.utils.RandomGenerator.randomInteger(0, code.slapJack.Launcher._slapSpeedsBaseIndeces.length - 1);
         _loc2_ = code.slapJack.utils.RandomGenerator.randomInteger(0, code.slapJack.Launcher._slapSpeedsBaseIndeces.length - 1);
         if(_loc1_ != _loc2_)
         {
            _loc4_ = code.slapJack.Launcher._slapSpeedsBaseIndeces[_loc1_];
            code.slapJack.Launcher._slapSpeedsBaseIndeces[_loc1_] = code.slapJack.Launcher._slapSpeedsBaseIndeces[_loc2_];
            code.slapJack.Launcher._slapSpeedsBaseIndeces[_loc2_] = _loc4_;
         }
      }
   }
   function resetAvatars()
   {
      var _loc2_ = undefined;
      for(_loc2_ = 0; _loc2_ < this._avatarTimes.length; _loc2_++)
      {
         this._avatarTimes[_loc2_] = 0;
      }
   }
}
