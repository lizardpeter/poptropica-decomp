class TwistedWizard
{
   var mPaused = false;
   var mCheatsEnabled = false;
   var DIALOG_ASSET_CHEAT = "cheatDialog";
   var mStateTime = [30000, 40000, 30000];
   var mRemainingWaves = 3;
   var mGameOver = false;
   var mImpossibleMode = true;
   var DIALOG_ASSET = "dialog";
   var DIALOG_ASSET_WIN = "dialogWin";
   var DIALOG_ASSET_LOSE = "dialogLose";
   var DIALOG_ASSET_START = "dialogStart";
   var DIALOG_ASSET_INSTRUCTIONS = "dialogInstructions";
   var TIMER_ASSET = "timer";
   var FRAME_ASSET = "frame";
   var REMAINING_BLOCKS_ASSET = "remainingBlocks";
   function TwistedWizard(scope) /*: 5 4 */
   {
      this.mScope = scope;
      this.mMapContainer = this.mScope.createEmptyMovieClip("mapContainer", this.mScope.getNextHighestDepth());
      this.mUIContainer = this.mScope.createEmptyMovieClip("uiContainer", this.mScope.getNextHighestDepth());
      this.mFrameContainer = this.mScope.createEmptyMovieClip("frameContainer", this.mScope.getNextHighestDepth());
      this.mFrameContainer.attachMovie(this.FRAME_ASSET, "frame", this.mFrameContainer.getNextHighestDepth());
      this.mTimerClip = this.mUIContainer.attachMovie(this.TIMER_ASSET, this.TIMER_ASSET, this.mUIContainer.getNextHighestDepth(), {_x: 20, _y: 25});
      this.mBlocksRemainingClip = this.mUIContainer.attachMovie(this.REMAINING_BLOCKS_ASSET, this.REMAINING_BLOCKS_ASSET, this.mUIContainer.getNextHighestDepth(), {_x: 520, _y: 25});
      this.mBlocksRemainingClip._alpha = this.mTimerClip._alpha = 80;
      this.mMap = new Map(this.mMapContainer, 0, 0, 32, 24, 20);
      this.mMap.setImpossibleMode(this.mImpossibleMode);
      this.mMap.addEventListener("WaveComplete", Delegate.create(this, this.waveCompleteEvent));
      this.mMap.addEventListener("NoEnclosures", Delegate.create(this, this.noEnclosuresEvent));
      this.mMap.addEventListener("PlacedBlock", Delegate.create(this, this.placedBlockEvent));
      this.mMapContainer.onPress = Delegate.create(this, this.mapPressed);
      this.mMapContainer.onMouseMove = Delegate.create(this, this.mouseMove);
      this.mKeyListener = new Object();
      this.mKeyListener.onKeyUp = Delegate.create(this, this.keyReleaseEvent);
      Key.addListener(this.mKeyListener);
      this.mDialogText = new Array();
      this.mDialogText[Map.STATE_BUILD] = "Build Walls!";
      this.mDialogText[Map.STATE_FIGHT] = "Defend your castle!";
      this.mDialogText[Map.STATE_REPAIR] = "Repair your walls!";
      this.mDialogText[Map.STATE_GAMEOVER] = undefined;
      this.mDialogText[Map.STATE_GAMEWIN] = undefined;
      this.showDialog(undefined, undefined, false, this.DIALOG_ASSET_START);
      mx.events.EventDispatcher.initialize(this);
   }
   function setImpossibleMode(makeImpossible)
   {
      this.mImpossibleMode = makeImpossible;
      if(this.mMap)
      {
         this.mMap.setImpossibleMode(this.mImpossibleMode);
      }
   }
   function enableCheats()
   {
      this.mCheatsEnabled = true;
   }
   function setEasyMode()
   {
      this.mMap.setImpossibleMode(false);
      this.mImpossibleMode = false;
   }
   function doStart() /*: 3 */
   {
      this.mScope.onEnterFrame = Delegate.create(this, this.update);
      this.waveCompleteEvent({state: this.mMap.nextState()});
   }
   function doQuit(win) /*: 4 3 */
   {
      if(win)
      {
         this.dispatchEvent({type: "Win"});
      }
      else
      {
         this.dispatchEvent({type: "Lose"});
      }
   }
   function doReplay() /*: 3 */
   {
      this.mRemainingWaves = 3;
      this.mGameOver = false;
      this.mMap.reset();
      this.mDialog.removeMovieClip();
      this.waveCompleteEvent({state: this.mMap.nextState()});
   }
   function showDialog(label, subLabel, doFade, asset, state) /*: 15 5 6 13 3 14 */
   {
      if(asset == undefined)
      {
         asset = this.DIALOG_ASSET;
      }
      if(this.mDialog != null)
      {
         caurina.transitions.Tweener.removeTweens(this.mDialog);
         this.mDialog.removeMovieClip();
      }
      this.mDialog = this.mUIContainer.attachMovie(asset, asset, this.mUIContainer.getNextHighestDepth(), {_x: com.poptropica.models.PopModelConst._gameplayWidth * 0.5, _y: com.poptropica.models.PopModelConst._gameplayHeight * 0.5});
      if(label)
      {
         this.mDialog.label.text = label;
      }
      if(subLabel)
      {
         this.mDialog.subLabel.text = subLabel;
      }
      switch(asset)
      {
         case this.DIALOG_ASSET_LOSE:
            this.mDialog.startButton.onRelease = Delegate.create(this, this.doReplay);
            this.mDialog.quitButton.onRelease = Delegate.create(this, this.doQuit, false);
            break;
         case this.DIALOG_ASSET_WIN:
            this.mDialog.quitButton.onRelease = Delegate.create(this, this.doQuit, true);
            break;
         case this.DIALOG_ASSET_START:
            this.mDialog.startButton.onRelease = Delegate.create(this, this.showDialog, undefined, undefined, false, this.DIALOG_ASSET_INSTRUCTIONS);
            this.mDialog.cheatButton.onRelease = Delegate.create(this, this.showCheatDialog);
            break;
         case this.DIALOG_ASSET_INSTRUCTIONS:
            this.mDialog.startButton.onRelease = Delegate.create(this, this.doStart);
            break;
      }
      if(asset == this.DIALOG_ASSET)
      {
         this.mDialog._alpha = 0;
         this.mDialog._xscale = 0;
         this.mDialog._yscale = 0;
         caurina.transitions.Tweener.addTween(this.mDialog, {time: 0.5, transition: "linear", _alpha: 100, _xscale: 100, _yscale: 100});
      }
      if(doFade)
      {
         _global.setTimeout(Delegate.create(this, this.hideDialog, state), 2000);
      }
   }
   function showCheatDialog() /*: 4 */
   {
      var clip = this.mUIContainer.attachMovie(this.DIALOG_ASSET_CHEAT, this.DIALOG_ASSET_CHEAT, this.mUIContainer.getNextHighestDepth(), {_x: com.poptropica.models.PopModelConst._gameplayWidth * 0.5, _y: com.poptropica.models.PopModelConst._gameplayHeight * 0.5});
      if(!this.mCheatsEnabled)
      {
         clip.label.text = "YOU NEED TO ENABLE CHEATS BEFORE YOU CAN SET EASY MODE!";
      }
      else
      {
         clip.label.text = "EASY MODE SET!";
         this.mImpossibleMode = false;
         this.mMap.setImpossibleMode(false);
      }
      clip.startButton.onRelease = function()
      {
         clip.removeMovieClip();
      };
   }
   function hideDialog(state) /*: 9 6 */
   {
      caurina.transitions.Tweener.addTween(this.mDialog, {time: 1, transition: "linear", _alpha: 0, _xscale: 0, _yscale: 0, onComplete: Delegate.create(this, this.removeDialogClip)});
      this.mPaused = false;
      this.mTimer = new GameTimer(this.mUIContainer, this.mTimerClip, this.mTimerClip.label, 1000, this.mStateTime[this.mMap.getState()], 0, true);
      if(state == Map.STATE_BUILD || state == Map.STATE_REPAIR)
      {
         this.mBlocksRemainingClip._visible = true;
      }
      this.mTimer.addEventListener("TimesUp", Delegate.create(this, this.timesUpEvent));
      this.mMap.initState(this.mMapContainer._xmouse, this.mMapContainer._ymouse);
      this.mTimer.startTimer();
   }
   function update()
   {
      if(!this.mPaused)
      {
         this.mMap.update();
      }
   }
   function placedBlockEvent(event)
   {
      this.mBlocksRemainingClip.label.text = event.remaining;
   }
   function noEnclosuresEvent(event)
   {
      if(event.noBlocks && !this.mGameOver)
      {
         this.mGameOver = true;
         this.showDialog(undefined, undefined, false, this.DIALOG_ASSET_LOSE);
      }
   }
   function waveCompleteEvent(event) /*: 9 5 */
   {
      if(this.mGameOver)
      {
         return;
      }
      this.mTimer.stopTimer();
      this.mPaused = true;
      this.mTimerClip.label.text = "";
      this.mBlocksRemainingClip.label.text = "";
      this.mBlocksRemainingClip._visible = false;
      var _loc6_ = this.mDialogText[event.state];
      var _loc4_ = undefined;
      var _loc2_ = true;
      var _loc3_ = this.DIALOG_ASSET;
      switch(event.state)
      {
         case Map.STATE_BUILD:
         case Map.STATE_REPAIR:
            this.mBlocksRemainingClip.label.text = Map.MAX_BLOCKS;
            if(this.mRemainingWaves == 1)
            {
               _loc4_ = "Final Wave!";
            }
            else
            {
               _loc4_ = this.mRemainingWaves + " waves left!";
            }
            this.mRemainingWaves--;
            break;
         case Map.STATE_FIGHT:
            break;
         case Map.STATE_GAMEWIN:
            _loc2_ = false;
            if(this.mRemainingWaves > 0)
            {
               this.waveCompleteEvent({state: this.mMap.nextState()});
               return;
            }
            else
            {
            }
            _loc3_ = this.DIALOG_ASSET_WIN;
            break;
         case Map.STATE_GAMEOVER:
            this.mGameOver = true;
            _loc2_ = false;
            if(this.mImpossibleMode)
            {
               this.dispatchEvent({type: "Lose"});
            }
            _loc3_ = this.DIALOG_ASSET_LOSE;
            break;
      }
      this.showDialog(this.mDialogText[event.state], _loc4_, _loc2_, _loc3_, event.state);
   }
   function timesUpEvent() /*: 3 */
   {
      this.waveCompleteEvent({state: this.mMap.nextState()});
   }
   function removeDialogClip()
   {
      this.mDialog.removeMovieClip();
      this.mDialog = null;
   }
   function mapPressed()
   {
      if(!this.mPaused)
      {
         this.mMap.mapPressed(this.mMapContainer._xmouse, this.mMapContainer._ymouse);
      }
   }
   function mouseMove()
   {
      if(!this.mPaused)
      {
         this.mMap.mouseMove(this.mMapContainer._xmouse, this.mMapContainer._ymouse);
      }
   }
   function keyReleaseEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
            this.mMap.spacePress();
         }
      }
   }
}
