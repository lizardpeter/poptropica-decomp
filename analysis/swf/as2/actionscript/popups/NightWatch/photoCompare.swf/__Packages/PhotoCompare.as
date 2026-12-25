class PhotoCompare
{
   var _active;
   var _asset;
   var _diffsFound;
   var _numClicks;
   var _photoNum;
   var _photoStartX;
   var _promptText;
   var numDiffs = 5;
   var _totalClicks = 10;
   function PhotoCompare(pTarget)
   {
      super(pTarget);
      mx.events.EventDispatcher.initialize(this._asset);
      this._asset = pTarget;
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.checkLoaded);
      this._promptText = ["dummy","Study the photo.","Click the differences."];
   }
   function dispatchEvent()
   {
   }
   function addEventListener()
   {
   }
   function removeEventListener()
   {
   }
   function checkLoaded()
   {
      if(this._asset._framesloaded >= this._asset._totalframes)
      {
         delete this._asset.onEnterFrame;
         this._asset.play();
      }
   }
   function clearBtnInteractions(mc)
   {
      delete mc.onRollOver;
      delete mc.onRollOut;
      delete mc.onPress;
   }
   function initInstructions()
   {
      this.setBtnInteractions(this._asset.mcInstructions.btnStart);
      this._asset.mcInstructions.btnStart.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBtnStartRelease,this._asset.mcInstructions.btnStart);
      this._asset.mcInstructions._visible = true;
   }
   function initGame()
   {
      this._photoStartX = this._asset.mcPhoto1._x;
      this._asset.mcPhoto2._x = this._photoStartX + 640;
      this._diffsFound = [];
      var _loc3_ = 0;
      var _loc4_;
      while(_loc3_ < this.numDiffs)
      {
         _loc4_ = this._asset.mcPhoto2["diff_" + _loc3_];
         _loc4_.onPress = com.poptropica.util.EventDelegate.create(this,this.onDiffPress,_loc4_);
         _loc4_.mcCheck._visible = false;
         _loc4_.num = _loc3_;
         this._diffsFound[_loc3_] = 0;
         _loc3_ = _loc3_ + 1;
      }
      this._asset.mcScore._visible = false;
      this._asset.mcCover.onRollOver = _root.useArrow();
      this._asset.mcCover.onPress = com.poptropica.util.EventDelegate.create(this,this.onCoverPress);
      this.setBtnInteractions(this._asset.btnFlip);
      this._asset.btnFlip.onRelease = com.poptropica.util.EventDelegate.create(this,this.onFlipBtnRelease,this._asset.btnFlip);
      this._numClicks = this._totalClicks;
      this.setBtnInteractions(this._asset.btnBack);
      this._asset.btnBack.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBackRelease,this._asset.btnBack);
      this._asset.btnBack._visible = false;
      this.updateTextFields();
      this._photoNum = 1;
      this.updatePromptTxt();
      this._active = true;
   }
   function onFlipBtnRelease(mc)
   {
      if(this._active)
      {
         this._asset.btnFlip._visible = false;
         this._asset.btnBack._visible = true;
         this.transitionToPhoto(2);
      }
   }
   function onBackRelease()
   {
      if(this._active)
      {
         this._asset.btnFlip._visible = true;
         this._asset.btnBack._visible = false;
         this.transitionToPhoto(1);
      }
   }
   function transitionToPhoto(num)
   {
      var _loc2_;
      var _loc3_;
      if(num == 1)
      {
         _loc2_ = this._photoStartX + 640;
         _loc3_ = com.greensock.easing.Sine.easeIn;
      }
      else
      {
         _loc2_ = this._photoStartX;
         _loc3_ = com.greensock.easing.Sine.easeOut;
      }
      com.greensock.TweenMax.to(this._asset.mcPhoto2,1,{_x:_loc2_,ease:_loc3_,onComplete:this.transitionPhotoComplete,onCompleteParams:[],onCompleteScope:this});
      this._photoNum = num;
   }
   function transitionPhotoComplete()
   {
      this._asset.mcScore._visible = true;
      this.updatePromptTxt();
   }
   function updatePromptTxt()
   {
      this._asset.tfPrompt.text = this._promptText[this._photoNum];
   }
   function onBtnStartRelease(mc)
   {
      this._asset.mcInstructions._visible = false;
      this._asset.gotoAndPlay("play");
   }
   function onDiffPress(mc)
   {
      if(this._active && this._diffsFound[mc.num] == 0)
      {
         this._diffsFound[mc.num] = 1;
         mc.mcCheck._visible = true;
         this.updateTextFields();
         if(this.getNumFound() == this.numDiffs)
         {
            this._active = false;
            this._asset.gotoAndPlay("win");
         }
         this.updateTextFields();
         this._asset.mcScore.mcFound._xscale = this._asset.mcScore.mcFound._yscale = 140;
         com.greensock.TweenMax.to(this._asset.mcScore.mcFound,0.5,{_xscale:100,_yscale:100});
      }
   }
   function onCoverPress()
   {
      if(this._photoNum == 2)
      {
         this._numClicks--;
         this._asset.mcScore.mcClicks._xscale = this._asset.mcScore.mcClicks._yscale = 140;
         com.greensock.TweenMax.to(this._asset.mcScore.mcClicks,0.5,{_xscale:100,_yscale:100});
         this.updateTextFields();
         if(this._numClicks == 0)
         {
            this._active = false;
            this._asset.gotoAndPlay("lose");
         }
      }
   }
   function initWin()
   {
      this.setBtnInteractions(this._asset.mcWin.btnOk);
      this._asset.mcWin.btnOk.onRelease = com.poptropica.util.EventDelegate.create(this,this.onWinOkRelease);
   }
   function initLose()
   {
      this.setBtnInteractions(this._asset.mcLose.btnRetry);
      this._asset.mcLose.btnRetry.onRelease = com.poptropica.util.EventDelegate.create(this,this.onLoseRetryRelease);
      this.setBtnInteractions(this._asset.mcLose.btnQuit);
      this._asset.mcLose.btnQuit.onRelease = com.poptropica.util.EventDelegate.create(this,this.onLoseQuitRelease);
   }
   function onWinOkRelease()
   {
      _root.camera.scene.completePhotoCompare();
   }
   function onLoseRetryRelease()
   {
      this._asset.mcScore._visible = false;
      this._asset.gotoAndPlay("init");
   }
   function onLoseQuitRelease()
   {
      _root.camera.scene.char.loadScene("NightWatchMain",4350,1425);
   }
   function getNumFound()
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.numDiffs)
      {
         if(this._diffsFound[_loc2_] == 1)
         {
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
   function updateTextFields()
   {
      this._asset.mcScore.mcFound.tfFound.text = String(this.getNumFound()) + "/" + this.numDiffs;
      this._asset.mcScore.mcClicks.tfClicks.text = String(this._numClicks);
      if(this._numClicks > 0 && this._numClicks < 4)
      {
         this._asset.mcScore.mcClicks.mcRed._alpha = (4 - this._numClicks) / 3 * 100;
      }
      else
      {
         this._asset.mcScore.mcClicks.mcRed._alpha = 0;
      }
   }
   function setBtnInteractions(mc)
   {
      mc.onRollOver = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOver,mc);
      mc.onRollOut = com.poptropica.util.EventDelegate.create(this,this.onBtnRollOut,mc);
      mc.onPress = com.poptropica.util.EventDelegate.create(this,this.onBtnPress,mc);
   }
   function onBtnRollOver(mc)
   {
      mc.gotoAndStop(2);
   }
   function onBtnRollOut(mc)
   {
      mc.gotoAndStop(1);
   }
   function onBtnPress(mc)
   {
      mc.gotoAndStop(3);
   }
}
