class com.poptropica.views.dailypop.challenges.QuizesSelector
{
   static var SPACING = 13;
   static var THUMB_HEIGHT = 103;
   function QuizesSelector()
   {
      mx.events.EventDispatcher.initialize(this);
   }
   function dispatchEvent(pEvent)
   {
   }
   function addEventListener(pEventType, pHandler)
   {
   }
   function removeEventListener(pEventType, pHandler)
   {
   }
   function setQuizSelectorMC(pQuizSelectorMC)
   {
      this._quizSelector_mc = pQuizSelectorMC;
      this._upBtn_mc = this._quizSelector_mc.mcUpBtn;
      this._upBtn_mc._visible = false;
      this._downBtn_mc = this._quizSelector_mc.mcDownBtn;
      this._downBtn_mc._visible = false;
      this._mask_mc = this._quizSelector_mc.mcMask;
      this._container_mc = this._quizSelector_mc.createEmptyMovieClip("mcContainer", this._quizSelector_mc.getNextHighestDepth());
      this._container_mc._x = this._mask_mc._x;
      this._container_mc._y = this._mask_mc._y;
      this._container_mc.setMask(this._mask_mc);
   }
   function setData(pQuizeTypesCollection)
   {
      this._quizeTypesCollection = pQuizeTypesCollection;
      this.createQuizesThumbs();
      this.checkForNavigationArrows();
   }
   function clear()
   {
      for(var _loc2_ = 0; _loc2_ < this._quizes_ar.length; _loc2_++)
      {
         _loc3_ = this._quizes_ar[_loc2_];
         _loc3_.clear();
      }
      for(var _loc4_ in this)
      {
         if(typeof this[_loc4_] == "movieclip")
         {
            <MovieClip>(this[_loc4_]).removeMovieClip();
         }
         else
         {
            delete this[_loc4_];
         }
      }
   }
   function createQuizesThumbs()
   {
      this._quizes_ar = new Array();
      for(var _loc2_ = 0; _loc2_ < this._quizeTypesCollection.__get__arrayOfQuizTypes().length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeTypeVO>(this._quizeTypesCollection.__get__arrayOfQuizTypes()[_loc2_]);
         _loc4_ = this._container_mc.attachMovie("mcQuizTypeItem", "mcQuiz" + _loc2_, this._container_mc.getNextHighestDepth());
         _loc4_._y = (com.poptropica.views.dailypop.challenges.QuizesSelector.THUMB_HEIGHT + com.poptropica.views.dailypop.challenges.QuizesSelector.SPACING) * _loc2_;
         _loc5_ = new com.poptropica.views.dailypop.challenges.QuizItem(_loc4_, _loc3_.__get__id(), _loc3_.__get__name(), _loc3_.__get__thumbnailPath());
         _loc5_.__set__isActive(true);
         this._quizes_ar.push(_loc5_);
      }
      com.poptropica.views.dailypop.challenges.QuizItem.__set__ON_ITEM_CLICK_CBF(this.onQuizSelected);
      com.poptropica.views.dailypop.challenges.QuizItem.__set__CALLER(this);
   }
   function onQuizSelected(qtId)
   {
      var _loc2_ = new com.poptropica.views.dailypop.challenges.events.ChallengesEvent(com.poptropica.views.dailypop.challenges.events.ChallengesEvent.QUIZ_SELECTED);
      _loc2_.typeID = qtId;
      this.dispatchEvent(_loc2_);
   }
   function checkForNavigationArrows()
   {
      if(this._container_mc._y >= this._mask_mc._y)
      {
         this._upBtn_mc._visible = false;
      }
      else
      {
         this._upBtn_mc._visible = true;
      }
      if(this._container_mc._y + this._mask_mc._height <= this._mask_mc._y + this._mask_mc._height + 10)
      {
         this._downBtn_mc._visible = false;
      }
      else
      {
         this._downBtn_mc._visible = true;
      }
   }
}
