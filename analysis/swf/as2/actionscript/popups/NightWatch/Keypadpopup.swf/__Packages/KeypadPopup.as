class KeypadPopup
{
   var _asset;
   var _btnAccept;
   var _btnReset;
   var _numAttempts;
   var _tfNumAttempts;
   var _tfPassword;
   var _tfResult;
   var _wordClips;
   var _wordList;
   var keyListener;
   var PASSWORD = "FROST";
   var MAX_ATTEMPTS = 5;
   function KeypadPopup(pTarget)
   {
      super(pTarget);
      this._asset = pTarget;
      this._tfPassword = this._asset.tfPassword;
      this._tfResult = this._asset.tfResult;
      this._tfNumAttempts = this._asset.tfNumAttempts;
      this.keyListener = {};
      this.keyListener.onKeyDown = Delegate.create(this,this.keyPressed);
      Key.addListener(this.keyListener);
      this._btnAccept = this._asset.btnAccept;
      this._btnAccept.onRollOver = _root.useArrow;
      this._btnAccept.onRelease = Delegate.create(this,this.btnAcceptOnRelease);
      this._btnReset = this._asset.btnReset;
      this._btnReset.onRollOver = _root.useArrow;
      this._btnReset.onRelease = Delegate.create(this,this.btnResetOnRelease);
      trace("_btnReset:" + this._btnReset);
      this._wordList = "BEAST,BLAST,BLESS,CREST,FEAST,FORTH,FILTH,FROST,FROTH,GROUP,HOUSE,KINGS,LEARN,LOUSE,MOUTH,NORTH,PORCH,ROACH,THORN,WORST,WRATH".split(",");
      this._wordClips = [];
      var _loc5_ = 0;
      var _loc4_;
      while(_loc5_ < this._wordList.length)
      {
         _loc4_ = this._asset.wordContainer.attachMovie("iphoneWord","iphoneWord" + this._asset.wordContainer.getNextHighestDepth(),this._asset.wordContainer.getNextHighestDepth());
         _loc4_._x = -5 + _loc5_ % 3 * 60;
         _loc4_._y = 26 + Math.floor(_loc5_ / 3) * 32;
         _loc4_.num = _loc5_;
         this._wordClips.push(_loc4_);
         _loc4_.score._visible = false;
         _loc4_.btn.onRelease = Delegate.create(this,this.onWordBtnRelease,_loc4_);
         _loc4_.btn.onRollOver = _root.useArrow;
         _loc4_._visible = false;
         _loc5_ = _loc5_ + 1;
      }
   }
   function scrambleWords()
   {
      var _loc2_;
      var _loc4_ = this._wordList.concat();
      var _loc6_;
      var _loc5_;
      var _loc3_ = 0;
      while(_loc3_ < this._wordClips.length)
      {
         _loc5_ = Math.floor(Math.random() * _loc4_.length);
         _loc2_ = this._wordClips[_loc3_];
         _loc2_.word = _loc4_[_loc5_];
         _loc2_.mcTf.tf.text = _loc2_.word;
         _loc4_.splice(_loc5_,1);
         _loc2_._visible = true;
         _loc3_ = _loc3_ + 1;
      }
   }
   function onPasswordTextClick()
   {
      trace("text field click");
      this._tfPassword.text = "";
   }
   function onWordBtnRelease(word)
   {
      this._tfPassword.text = word.mcTf.tf.text;
      word.btn._visible = false;
      com.greensock.TweenMax.delayedCall(0.1,this.onDelayAfterWordClickComplete,null,this);
   }
   function onDelayAfterWordClickComplete()
   {
      Selection.setFocus(undefined);
      this.checkPassword();
   }
   function clearScores()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._wordClips.length)
      {
         this._wordClips[_loc2_].score._visible = false;
         this._wordClips[_loc2_].gotoAndStop(1);
         this._wordClips[_loc2_].btn._visible = true;
         _loc2_ = _loc2_ + 1;
      }
   }
   function startGame()
   {
      this.scrambleWords();
      trace("startGame:" + this.startGame);
      this._numAttempts = 0;
      this.updateNumAttempts();
      this._btnReset._visible = false;
      this._btnAccept._visible = true;
      this._tfResult.text = "";
      this._tfPassword._visible = true;
      this._tfPassword.text = "";
      this._tfPassword.onSetFocus = Delegate.create(this,this.onPasswordTextClick);
      this.clearScores();
      var _loc2_ = new TextFormat();
      _loc2_.letterSpacing = 7.5;
      this._tfPassword.setNewTextFormat(_loc2_);
   }
   function keyPressed()
   {
      var _loc2_ = Key.getCode();
      var _loc0_;
      if((_loc0_ = _loc2_) === 13)
      {
         this.checkPassword();
         this._tfPassword.text = "";
      }
   }
   function btnAcceptOnRelease()
   {
      this.checkPassword();
   }
   function btnResetOnRelease()
   {
      trace("btnResetOnRelease:" + this._btnReset);
      this.reset();
   }
   function reset()
   {
      gotoAndStop("play");
      play();
   }
   function checkPassword()
   {
      this._numAttempts = this._numAttempts + 1;
      var _loc4_ = 0;
      var _loc3_ = 0;
      while(_loc3_ < this._tfPassword.text.length)
      {
         if(this._tfPassword.text.charAt(_loc3_).toUpperCase() == this.PASSWORD.charAt(_loc3_))
         {
            _loc4_ = _loc4_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      this._tfResult.text = this._tfPassword.text + ":" + String(_loc4_) + "/5 CORRECT";
      _loc3_ = 0;
      while(_loc3_ < this._wordClips.length)
      {
         if(this._wordClips[_loc3_].word == this._tfPassword.text.toUpperCase())
         {
            this._wordClips[_loc3_].score._visible = true;
            this._wordClips[_loc3_].score.tf.text = _loc4_;
            this._wordClips[_loc3_].gotoAndStop(2);
            this._wordClips[_loc3_].score._xscale = this._wordClips[_loc3_].score._yscale = 10;
            com.greensock.TweenMax.to(this._wordClips[_loc3_].score,0.8,{_xscale:100,_yscale:100,ease:com.greensock.easing.Elastic.easeOut});
         }
         _loc3_ = _loc3_ + 1;
      }
      this.updateNumAttempts();
      if(_loc4_ == this.PASSWORD.length)
      {
         this._asset.gotoAndStop("win");
         _root.camera.scene.gScene.openSegwayCloset();
      }
      else if(this._numAttempts == this.MAX_ATTEMPTS)
      {
         this._asset.gotoAndStop("lose");
         this._btnAccept._visible = false;
         this._btnReset._visible = true;
         this._tfPassword._visible = false;
      }
   }
   function updateNumAttempts()
   {
      var _loc2_ = this.MAX_ATTEMPTS - this._numAttempts;
      this._tfNumAttempts.text = String(_loc2_) + (_loc2_ != 1 ? " tries" : " try") + " remaining";
   }
}
