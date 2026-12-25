class MasterMind
{
   static var MAX_GUESSES = 10;
   static var CODE_LENGTH = 4;
   function MasterMind(curScene)
   {
      this.scene = curScene;
      this.char = curScene.char;
      this.guard = this.scene.char1;
      GuessButton.Game = this;
      GuessButton.Char = this.char;
      this.panControl = this.scene.panControl;
      this.panControl.callObj = this;
      var _loc2_ = this.scene.attachMovie("WindowClip", "mmWindow", this.scene.getNextHighestDepth());
      MasterMind.NUM_VALUES = _loc2_.vectorArt._totalframes;
      this.initBitmaps(_loc2_);
      this.initWindows();
      _loc2_.removeMovieClip();
   }
   function startGame() /*: 4 */
   {
      this.guessNum = 0;
      this.guessResult = {rightPlace: 0, wrongPlace: 0};
      this.rowWindows = new Array(MasterMind.CODE_LENGTH);
      this.GenerateCode();
      this.enableCurRow();
   }
   function enableCurRow()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < MasterMind.CODE_LENGTH; _loc2_++)
      {
         _loc3_ = this.scene["window" + this.guessNum + "_" + _loc2_];
         this.setMouseEvents(_loc3_);
         this.rowWindows[_loc2_] = _loc3_;
      }
      this.guessBtn = this.scene["btnGuess" + this.guessNum];
      this.guessBtn.doEnable();
   }
   function reachWindow(w)
   {
      w.curBitmap = (w.curBitmap + 1) % MasterMind.NUM_VALUES;
      w.bitmapClip.attachBitmap(this.bitmaps[w.curBitmap], 1);
      w.colorArrow.targetX = (w.curBitmap - 1.5) * 27;
   }
   function tryGuess()
   {
      this.disableCurRow();
      this.getGuessResult();
      if(this.guessResult.rightPlace == MasterMind.CODE_LENGTH)
      {
         this.panControl.waitPan(this.guard, this.scene, this.doWinText);
      }
      else
      {
         this.panControl.waitPan(this.guard, this.scene, this.sayGuessResult);
      }
   }
   function disableCurRow()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < MasterMind.CODE_LENGTH; _loc2_++)
      {
         _loc3_ = this.rowWindows[_loc2_];
         this.deleteMouseEvents(_loc3_);
      }
      this.guessBtn.doDisable();
   }
   function getGuessResult()
   {
      var _loc6_ = 0;
      var _loc5_ = 0;
      var _loc4_ = [0, 0, 0, 0];
      var _loc3_ = 0;
      while(_loc3_ < MasterMind.CODE_LENGTH)
      {
         this.rowWindows[_loc3_].light.gotoAndStop(3);
         if(this.rowWindows[_loc3_].curBitmap == this.correctCode[_loc3_])
         {
            _loc6_++;
            _loc4_[_loc3_] = 1;
            this.rowWindows[_loc3_].light.gotoAndStop(2);
         }
         else
         {
            _loc2_ = 0;
            for(; _loc2_ < MasterMind.CODE_LENGTH; _loc2_++)
            {
               if(_loc2_ == _loc3_ || _loc4_[_loc2_] == 1)
               {
                  continue;
                  continue;
               }
               if(this.rowWindows[_loc2_].curBitmap == this.correctCode[_loc2_])
               {
                  continue;
                  continue;
               }
               if(this.rowWindows[_loc3_].curBitmap == this.correctCode[_loc2_])
               {
                  _loc5_++;
                  _loc4_[_loc2_] = 1;
               }
            }
         }
         _loc3_++;
      }
      this.guessResult.rightPlace = _loc6_;
      this.guessResult.wrongPlace = _loc5_;
   }
   function sayGuessResult()
   {
      var me = this;
      this.guard.sayFunction = function()
      {
         me.endGuess();
      };
      var _loc3_ = undefined;
      if(this.guessResult.rightPlace == 1)
      {
         _loc3_ = this.guessResult.rightPlace + " window is correct.";
      }
      else
      {
         _loc3_ = this.guessResult.rightPlace + " windows are correct.";
      }
      _root.manualSay(this.guard, _loc3_);
   }
   function endGuess()
   {
      this.scene.panChar = this.char;
      this.guessNum++;
      if(this.guessNum == MasterMind.MAX_GUESSES)
      {
         this.doReset();
      }
      this.enableCurRow();
   }
   function doReset()
   {
      var _loc2_ = undefined;
      for(var _loc4_ = 0; _loc4_ < MasterMind.MAX_GUESSES; _loc4_++)
      {
         this.scene["btnGuess" + _loc4_].doReset();
         for(_loc3_ = 0; _loc3_ < MasterMind.CODE_LENGTH; _loc3_++)
         {
            _loc2_ = this.scene["window" + _loc4_ + "_" + _loc3_];
            _loc2_.bitmapClip.attachBitmap(this.bitmaps[0], 1);
            _loc2_.curBitmap = 0;
            _loc2_.light.gotoAndStop(1);
            this.deleteMouseEvents(_loc2_);
         }
      }
      this.guessNum = 0;
   }
   function GenerateCode()
   {
      this.correctCode = new Array(MasterMind.CODE_LENGTH);
      for(var _loc2_ = 0; _loc2_ < MasterMind.CODE_LENGTH; _loc2_++)
      {
         this.correctCode[_loc2_] = Math.floor(Math.random() * MasterMind.NUM_VALUES);
      }
   }
   function initBitmaps(w)
   {
      var _loc4_ = undefined;
      var _loc3_ = w.vectorArt;
      this.bitmaps = new Array(MasterMind.NUM_VALUES);
      for(var _loc2_ = 0; _loc2_ < MasterMind.NUM_VALUES; _loc2_++)
      {
         _loc3_.gotoAndStop(_loc2_ + 1);
         _loc4_ = new flash.display.BitmapData(_loc3_._width, _loc3_._height, false, 0);
         _loc4_.draw(_loc3_);
         this.bitmaps[_loc2_] = _loc4_;
      }
   }
   function initWindows()
   {
      function doReach()
      {
         me.reachWindow(this);
      }
      function doClick()
      {
         me.char.clickClipTarget(this);
      }
      var me = this;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      for(var _loc6_ = 0; _loc6_ <= MasterMind.MAX_GUESSES; _loc6_++)
      {
         for(_loc4_ = 0; _loc4_ < MasterMind.CODE_LENGTH; _loc4_++)
         {
            _loc2_ = this.scene["window" + _loc6_ + "_" + _loc4_];
            _loc2_.id = _loc4_;
            _loc2_.targetFunction = doReach;
            _loc2_.me = me;
            _loc3_ = _loc2_.vectorArt;
            _loc5_ = _loc2_.createEmptyMovieClip("bitmapClip", 1);
            _loc5_._x = _loc3_._x;
            _loc5_._y = _loc3_._y;
            _loc5_.swapDepths(_loc3_);
            _loc5_.attachBitmap(this.bitmaps[0], 1);
            _loc2_.curBitmap = 0;
            _loc3_._visible = false;
            _loc3_.removeMovieClip();
         }
      }
   }
   function setMouseEvents(wClip)
   {
      var me = this;
      wClip.hit.onRollOver = _root.useArrow;
      wClip.hit.onRelease = function()
      {
         me.char.clickClipTarget(this._parent);
      };
   }
   function deleteMouseEvents(wClip)
   {
      delete wClip.hit.onRollOver;
      delete wClip.hit.onRelease;
   }
   function doWinText()
   {
      var me = this;
      this.guard.sayFunction = function()
      {
         me.doWin();
      };
      _root.takeClick._visible = true;
      _root.manualSay(this.guard, "That's the correct code! Now\nI'll signal the helicopter.");
   }
   function doWin()
   {
      delete this.guard.sayFunction;
      this.panControl.callObj = null;
      for(var _loc2_ = 0; _loc2_ < MasterMind.CODE_LENGTH; _loc2_++)
      {
         this.scene["finalLight" + _loc2_].vectorArt.gotoAndStop(this.correctCode[_loc2_] + 1);
      }
      this.scene.doMasterMindWin();
   }
}
