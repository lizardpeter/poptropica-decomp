class Hud
{
   var _highScore = 0;
   var _damage = null;
   var _popupBack = null;
   var _titleSequenceCounter = 0;
   var _attractMode = false;
   var _replayMode = false;
   var mDataDisplay = null;
   var mMiniMapDisplayed = true;
   var mDark = false;
   var _popupDepth = 2;
   var _transitionDepth = 10;
   var _popupBackDepth = 1;
   var POPUP_DEFAULT = 0;
   var POPUP_INTRO = 1;
   var POPUP_GAMEOVER = 2;
   var POPUP_WIN = 3;
   var POPUP_EXITMAP = 4;
   function Hud(baseScope, scope, clip, map) /*: 6 4 5 3 2 */
   {
      this.mBaseScope = baseScope;
      this.mScope = scope;
      this.mClip = clip;
      this.mMap = map;
      this.mClip.say._visible = false;
      this.SPEECH_BUBBLE_INIT_X = this.mClip.say._x;
      this.SPEECH_BUBBLE_INIT_Y = this.mClip.say._y;
      mx.events.EventDispatcher.initialize(this);
   }
   function setHealth(value)
   {
      this.mClip.health.text = "SHIELD : " + value;
   }
   function setScore(value)
   {
      this.mClip.score.text = "SCORE : " + value;
   }
   function setHighScore(score)
   {
      trace("shooter set highscore : " + score);
      if(score > this._highScore && !utils.Utils.isNull(score))
      {
         this._highScore = score;
      }
   }
   function setMultiplier(value)
   {
      var _loc2_ = false;
      if(!utils.Utils.isNull(this.mClip.multiplier.multiplierText.text))
      {
         utils.ImageUtils.customBounceTransition(this.mClip.multiplier, 125, 0.5, 100);
      }
      this.mClip.multiplier.multiplierText.text = "MULTIPLIER : " + value;
   }
   function setWave(value) /*: 10 2 */
   {
      this.mClip.wave.text = "WAVE : " + value;
      this.mPopupClip = this.mClip.attachMovie("waveStart", "waveStart", this._popupDepth);
      this.mPopupClip.text.label.text = "PREPARE FOR WAVE " + value + "!";
      this.mPopupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip, {delay: 0.5, time: 0.5, transition: "linear", _alpha: 100});
      caurina.transitions.Tweener.addTween(this.mPopupClip, {delay: 2.5, time: 0.5, transition: "linear", _alpha: 0, onComplete: Delegate.create(this, this.clearPopup)});
      caurina.transitions.Tweener.addTween(this.mPopupClip.text, {time: 4, transition: "linear", _xscale: 120, _yscale: 120});
   }
   function showDamageBar(show)
   {
      if(show == undefined)
      {
         show = true;
      }
      if(show)
      {
         if(this._damage == null)
         {
            this._damage = new ProgressBar(this.mClip, "scenes/islandBoardwalk/assets/damageBar.swf");
            this._damage.__set__x(320);
            this._damage.__set__y(40);
         }
         this._damage.__set__total(1);
         this._damage.__set__active(true);
         this._damage.show();
      }
      else
      {
         this._damage.hide();
      }
   }
   function setDamage(damage)
   {
      this._damage.__set__total(damage);
   }
   function showBossWarning() /*: 7 */
   {
      this.mPopupClip = this.mClip.attachMovie("bossWarning", "bossWarning", this._popupDepth);
      this.mPopupClip.label.text = "Warning!!!\nLarge Enemy Approaching!!!";
      this.mPopupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip, {delay: 0.5, time: 0.5, transition: "linear", _alpha: 100});
      caurina.transitions.Tweener.addTween(this.mPopupClip, {delay: 4, time: 0.5, transition: "linear", _alpha: 0, onComplete: Delegate.create(this, this.clearPopup)});
   }
   function win() /*: 10 */
   {
      this._replayMode = true;
      this.mPopupClip = this.mClip.attachMovie("win", "win", this._popupDepth);
      this.mPopupClip.logo._xscale = 25;
      this.mPopupClip.logo._yscale = 25;
      this.mPopupClip.logo._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip.logo, {delay: 0.25, time: 1.5, transition: "easeInSine", _y: 153, _alpha: 100, _xscale: 200, _yscale: 200});
      this.mPopupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip, {time: 0.5, transition: "linear", _alpha: 100});
      _global.setTimeout(Delegate.create(this, this.startAttract), 5000);
      this._titleSequenceCounter = 1;
   }
   function lose() /*: 7 */
   {
      this._replayMode = true;
      this.mPopupClip = this.mClip.attachMovie("lose", "lose", this._popupDepth);
      this.mPopupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip, {delay: 0.5, time: 0.5, transition: "linear", _alpha: 100});
      _global.setTimeout(Delegate.create(this, this.startAttract), 3000);
      this._titleSequenceCounter = 1;
   }
   function startAttract()
   {
      this._attractMode = true;
      this.cycleAttract();
   }
   function transition(callback)
   {
      this._transitionClip = this.mClip.attachMovie("transition", "transition", this._transitionDepth);
      _global.setTimeout(Delegate.create(this, callback), 250);
   }
   function introComplete() /*: 3 */
   {
      this.clearPopup();
      this.dispatchEvent({type: "StartPressed"});
   }
   function removeTransition()
   {
      this._transitionClip.removeMovieClip();
   }
   function showPopup(asset, phase) /*: 10 3 6 */
   {
      if(this._popupBack == null)
      {
         this._popupBack = this.mClip.attachMovie("popupBack", "popupBack", this._popupBackDepth);
      }
      if(phase == 0)
      {
         caurina.transitions.Tweener.addTween(this.mPopupClip, {transition: "linear", time: 0.5, _alpha: 0, onComplete: Delegate.create(this, this.showPopup, asset, 1)});
         return;
      }
      else
      {
         this.mPopupClip.removeMovieClip();
         this.mPopupClip = this.mClip.attachMovie(asset, "popup", this._popupDepth);
         if(phase == 1)
         {
            this.mPopupClip._alpha = 0;
            caurina.transitions.Tweener.addTween(this.mPopupClip, {transition: "linear", time: 0.5, _alpha: 100});
            caurina.transitions.Tweener.addTween(this._transitionClip, {delay: 0.5, transition: "linear", time: 0.5, _alpha: 0, onComplete: Delegate.create(this, this.removeTransition)});
         }
      }
      this.mPopupClip.start.onRelease = Delegate.create(this, this.startButtonPressed);
      this.mPopupClip.exit.onRelease = Delegate.create(this, this.exitButtonPressed);
      this.addRollOver(this.mPopupClip.start);
      this.addRollOver(this.mPopupClip.exit);
      if(asset == "highScores")
      {
         this.setHighScores();
      }
      if(asset == "intro")
      {
         _global.setTimeout(Delegate.create(this, this.introComplete), 8000);
      }
   }
   function cycleAttract()
   {
      if(this._attractMode)
      {
         if(this._titleSequenceCounter == 0)
         {
            this.showPopup("title");
            this._titleSequenceCounter++;
         }
         else if(this._titleSequenceCounter == 1)
         {
            this.transition(Delegate.create(this, this.showPopup, "highScores", 0));
            this._titleSequenceCounter++;
         }
         else
         {
            this.transition(Delegate.create(this, this.showPopup, "title", 0));
            this._titleSequenceCounter = 1;
         }
         _global.setTimeout(Delegate.create(this, this.cycleAttract), 5000);
      }
   }
   function setHighScores() /*: 7 */
   {
      var _loc2_ = [10000000, 800000, 99676, 91234, 89767, 76766, 64646, 43333, 32121, 11234];
      var _loc4_ = ["ZAXXON", "INVADERZ", "SONIC", "CHRIS", "BILLY", "MITCH", "ABE", "NEMESIS", "IKARUGA", "GRADIUS"];
      if(!utils.Utils.isNull(this._highScore) && this._highScore != 0)
      {
         _loc2_[2] = this._highScore;
         _loc2_.sort(Array.NUMERIC);
         utils.ArrayUtils.reverse(_loc2_);
      }
      this.mPopupClip.clickToExit._visible = false;
      for(var _loc3_ = 0; _loc3_ < _loc2_.length; _loc3_++)
      {
         if(_loc2_[_loc3_] == this._highScore)
         {
            _loc5_ = SharedObject.getLocal("Char", "/");
            _loc4_[_loc3_] = String(_loc5_.data.firstName).toUpperCase() + " " + String(_loc5_.data.lastName).toUpperCase();
            if(_loc3_ == 1)
            {
               this.dispatchEvent({type: "CorrectHighScore"});
            }
         }
         else if(_loc2_[_loc3_] == 10000000)
         {
            _loc4_[_loc3_] = "GREG HEFFLEY";
         }
         else if(_loc2_[_loc3_] == 800000)
         {
            _loc4_[_loc3_] = "IS AN IDIOT";
         }
      }
      this.mPopupClip.scores.text = "";
      this.mPopupClip.names.text = "";
      for(_loc3_ = 0; _loc3_ < _loc2_.length; _loc3_++)
      {
         this.mPopupClip.names.text += _loc4_[_loc3_] + "\n";
         this.mPopupClip.scores.text += _loc2_[_loc3_] + "\n";
      }
      if(this._replayMode)
      {
         this.mPopupClip.start._visible = false;
         this.mPopupClip.clickToExit._visible = true;
         this.mPopupClip.onRelease = Delegate.create(this, this.exitButtonPressed);
         this._attractMode = false;
      }
   }
   function addRollOver(clip)
   {
      clip.onRollOver = Delegate.create(this, this.setPointer, "click");
      clip.onRollOut = Delegate.create(this, this.setPointer, "target");
   }
   function replayButtonPressed() /*: 3 */
   {
      this.dispatchEvent({type: "ReplayPressed"});
   }
   function startButtonPressed() /*: 3 */
   {
      this._attractMode = false;
      if(this._replayMode)
      {
         this.replayButtonPressed();
      }
      else
      {
         this.dispatchEvent({type: "TokenSpent"});
         this.transition(Delegate.create(this, this.showPopup, "intro", 0));
      }
   }
   function exitButtonPressed() /*: 3 */
   {
      this.dispatchEvent({type: "ExitPressed"});
   }
   function getClip()
   {
      return this.mClip;
   }
   function clearPopup()
   {
      this._popupBack.removeMovieClip();
      this._popupBack = null;
      this.mPopupClip.removeMovieClip();
   }
   function startTimer(totalTime)
   {
      this.mTimer = new GameTimer(this.mScope, this.mTimerClip, this.mTimerText, 1000, totalTime, 0, true);
      this.mTimer.addEventListener("TimesUp", Delegate.create(this, this.timesUpEvent));
      this.mTimer.startTimer();
   }
   function stopTimer(hide)
   {
      this.mTimer.stopTimer();
      if(hide)
      {
         this.mTimerClip._visible = false;
         this.mTimerText._visible = false;
      }
   }
   function setTimerAssets(clip, text)
   {
      this.mTimerClip = clip;
      this.mTimerText = text;
   }
   function setInterface(clip)
   {
      this.mInterfaceClip = clip;
   }
   function showSpeechBubble(speech, completeFunction, offset) /*: 11 5 10 2 */
   {
      if(offset == undefined)
      {
         offset = new flash.geom.Point(0, 0);
      }
      this.mClip.say.upperLine._visible = false;
      this.mClip.say._visible = true;
      this.mClip.say.label.autoSize = "center";
      this.mClip.say.label.text = speech;
      this.mClip.say.bubble._width = this.mClip.say.label.textWidth + 20;
      if(offset.x > this.mClip.say.bubble._width * 0.5)
      {
         offset.x = this.mClip.say.bubble._width * 0.5;
      }
      if(offset.y < this.mClip.say.bubble._height * 0.5)
      {
         offset.y = this.mClip.say.bubble._height * 0.5;
      }
      this.mClip.say._x = this.SPEECH_BUBBLE_INIT_X - offset.x;
      this.mClip.say._y = this.SPEECH_BUBBLE_INIT_Y - offset.y;
      this.mClip.say._xscale = this.mClip.say._yscale = 0;
      caurina.transitions.Tweener.addTween(this.mClip.say, {_xscale: 100, _yscale: 100, time: 0.35});
      var _loc3_ = 0.1 * speech.length;
      if(completeFunction)
      {
         caurina.transitions.Tweener.addTween(this.mClip.say, {delay: _loc3_, _xscale: 0, _yscale: 0, time: 0.25, onComplete: completeFunction});
      }
      else
      {
         caurina.transitions.Tweener.addTween(this.mClip.say, {delay: _loc3_, _xscale: 0, _yscale: 0, time: 0.25});
      }
   }
   function doMessage(message, pauseGame, popupState)
   {
      if(popupState != undefined)
      {
         this.mPopupState = popupState;
      }
      else
      {
         this.mPopupState = this.POPUP_DEFAULT;
      }
      this.showMessageBox(message);
      if(pauseGame)
      {
         this.mMap.pauseGame(true);
      }
      this.setPointer("click");
   }
   function showMessageBox(label) /*: 7 0 */
   {
      this.setPointer("click");
      this.mPopupClip = this.mScope.attachMovie("popupClip", "popupClip", this.mScope.getNextHighestDepth(), {_x: Stage.width * 0.5, _y: Stage.height * 0.5});
      this.mPopupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mPopupClip, {_alpha: 100, time: 0.25, transition: "linear"});
      this.mPopupClip.label.text = "label";
      this.mPopupState = this.POPUP_EXITMAP;
      this.mPopupClip.okButton.onRelease = Delegate.create(this, this.msgDone);
      this.mPopupClip.button1._visible = false;
      this.mPopupClip.button2._visible = false;
      this.mPopupClip.labelTxt1._visible = false;
      this.mPopupClip.labelTxt2._visible = false;
   }
   function msgDone()
   {
      this.clearPopup();
      switch(this.mPopupState)
      {
         case this.POPUP_WIN:
            break;
         case this.POPUP_INTRO:
            break;
         case this.POPUP_GAMEOVER:
            break;
         case this.POPUP_EXITMAP:
            break;
      }
   }
   function initPointer(clip)
   {
      this.mPointer = clip;
   }
   function setPointer(pointerType, label)
   {
      this.mBaseScope.takeClick._visible = false;
      switch(pointerType)
      {
         case "entrance":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = "DOCK";
            break;
         case "examine":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = "EXAMINE";
            break;
         case "exit":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = "EXIT";
            break;
         case "elementName":
            this.mPointer.gotoAndStop("exit3D");
            this.mPointer.labelFld.text = label.toUpperCase();
            break;
         case "click":
            this.mPointer.gotoAndStop("click");
            break;
         case "target":
            this.mPointer.gotoAndStop("target");
            break;
         case "busy":
            this.mBaseScope.takeClick._visible = true;
            break;
         default:
            this.mPointer.gotoAndStop(pointerType);
      }
   }
   function updatePlayerMapPosition(position, sceneWidth, sceneHeight) /*: 5 2 4 3 */
   {
      this.mMiniMap.player._x = position.x * (this.mMiniMap.map._width / sceneWidth);
      this.mMiniMap.player._y = position.y * (this.mMiniMap.map._height / sceneHeight);
   }
   function setMiniMapButton(clip)
   {
      this.showMiniMap(!this.mMiniMapDisplayed);
      clip.gotoAndStop("off");
      var _loc2_ = function()
      {
         if(!caurina.transitions.Tweener.isTweening(this.mMiniMap))
         {
            this.showMiniMap(!this.mMiniMapDisplayed);
            if(this.mMiniMapDisplayed)
            {
               clip.gotoAndStop("on");
            }
            else
            {
               clip.gotoAndStop("off");
            }
         }
      };
      var _loc3_ = function()
      {
         this.setPointer("click");
      };
      clip.onRelease = Delegate.create(this, _loc2_);
      clip.onRollOver = Delegate.create(this, _loc3_);
   }
   function setMiniMap(clip)
   {
      this.mMiniMap = clip;
   }
   function showMiniMap(showNow) /*: 9 2 */
   {
      if(this.mMiniMapDisplayed != showNow)
      {
         _loc3_ = 20;
         _loc4_ = 100;
         if(showNow == undefined)
         {
            showNow = true;
         }
         if(!showNow)
         {
            _loc3_ = -100;
            _loc4_ = 0;
         }
         caurina.transitions.Tweener.addTween(this.mMiniMap, {_alpha: _loc4_, _y: _loc3_, time: 0.25, transition: "linear"});
         this.mMiniMapDisplayed = showNow;
      }
   }
   function timesUpEvent(event) /*: 3 0 */
   {
      this.dispatchEvent({type: "TimesUp"});
   }
}
