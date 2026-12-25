class QuestionClip extends MovieClip
{
   var correctIndex;
   var fldPrompt;
   var onEnterFrame;
   var onPress;
   var onRollOver;
   var question;
   var responseClips;
   var responseCount;
   var user;
   static var MIN_BOX_HEIGHT = 49;
   function QuestionClip()
   {
      super();
      this._visible = false;
   }
   function init(client)
   {
      function doClick()
      {
         client.doBuzz(_root.camera.scene.char,this);
      }
      this.user = client;
      var _loc4_ = 0;
      var _loc3_ = this["response" + _loc4_];
      this.responseClips = [];
      while(_loc3_ != null)
      {
         this.responseClips[_loc4_] = _loc3_;
         _loc3_.onRollOver = _root.useArrow;
         _loc3_.onRelease = doClick;
         _loc3_.fld.autoSize = true;
         _loc4_ = _loc4_ + 1;
         _loc3_ = this["response" + _loc4_];
      }
   }
   function setQuestion(q)
   {
      this.question = q;
      this.fldPrompt.text = q.getPrompt();
      var _loc5_ = this.question.getResponses();
      this.responseCount = _loc5_.length;
      var _loc4_;
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.responseCount)
      {
         _loc4_ = this.responseClips[_loc2_];
         _loc3_ = _loc5_[_loc2_];
         if(_loc3_.isAnswer)
         {
            this.correctIndex = _loc2_;
         }
         this.setResponse(_loc4_,_loc3_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function setResponse(clip, r)
   {
      clip.response = r;
      var _loc1_ = clip.fld;
      _loc1_.text = r.getString();
      if(_loc1_._y + _loc1_._height > clip.box._y + MIN_BOX_HEIGHT)
      {
         clip.box._height = _loc1_._y - clip.box._y + _loc1_._height + 8;
      }
      else
      {
         clip.box._height = MIN_BOX_HEIGHT;
      }
   }
   function setFinalQuestion(q)
   {
      this.question = q;
      this.fldPrompt.text = q.getPrompt();
      var _loc5_ = this.question.getFinalResponses();
      this.responseCount = _loc5_.length;
      var _loc4_;
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.responseCount)
      {
         _loc4_ = this.responseClips[_loc2_];
         _loc3_ = _loc5_[_loc2_];
         if(_loc3_.isAnswer)
         {
            this.correctIndex = _loc2_;
         }
         this.setResponse(_loc4_,_loc3_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getCorrectClip()
   {
      return this.responseClips[this.correctIndex];
   }
   function getWrongClip()
   {
      var _loc2_ = this.responseCount;
      var _loc3_ = (this.correctIndex + 1 + Math.floor(Math.random() * (_loc2_ - 1))) % _loc2_;
      return this.responseClips[_loc3_];
   }
   function getPoints()
   {
      return this.question.difficulty * 100;
   }
   function doEnable()
   {
      delete this.onRollOver;
      delete this.onPress;
   }
   function doDisable()
   {
      this.onPress = this.onRollOver = this.empty;
   }
   function doShow()
   {
      this._alpha = 0;
      this._visible = true;
      this.onEnterFrame = this.doIn;
   }
   function doHide()
   {
      this._visible = false;
   }
   function fadeOut()
   {
      this.onEnterFrame = this.doFade;
   }
   function doIn()
   {
      this._alpha += 6;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
         this.user.startQuestion();
      }
   }
   function doFade()
   {
      this._alpha -= 4;
      if(this._alpha <= 4)
      {
         this._visible = false;
         delete this.onEnterFrame;
      }
   }
   function empty()
   {
   }
}
