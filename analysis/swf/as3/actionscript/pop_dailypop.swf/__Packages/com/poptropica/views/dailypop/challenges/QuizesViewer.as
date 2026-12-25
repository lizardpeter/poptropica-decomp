class com.poptropica.views.dailypop.challenges.QuizesViewer
{
   var _IsChallengeOfTheDayMode;
   var _challenge;
   var _currentIndex;
   var _mcNextBtn;
   var _mcPreviousBtn;
   var _mc_Rating;
   var _mc_challenge;
   var _mc_quizContainer;
   var _mc_quizViewer;
   var _parentView;
   var _quizesCollectionVO;
   var _ratingComponent;
   var _offset = 0;
   function QuizesViewer(parentView)
   {
      mx.events.EventDispatcher.initialize(this);
      this._parentView = parentView;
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
   function clear()
   {
      com.poptropica.util.Debug.trace("QuizesViewer::clear()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.clearPrevQuize();
      for(var _loc2_ in this._mc_quizViewer)
      {
         if(typeof this._mc_quizViewer[_loc2_] == "movieclip")
         {
            MovieClip(this._mc_quizViewer[_loc2_]).removeMovieClip();
         }
         else
         {
            delete this._mc_quizViewer[_loc2_];
         }
      }
      for(_loc2_ in this)
      {
         if(typeof this[_loc2_] == "movieclip")
         {
            MovieClip(this[_loc2_]).removeMovieClip();
         }
         else
         {
            delete this[_loc2_];
         }
      }
      false;
   }
   function setQuizViewerMC(pQuizViewerMC)
   {
      this._mc_quizViewer = pQuizViewerMC;
      var _loc2_ = MovieClip(this._mc_quizViewer.mcEmptyContainer);
      this._mc_quizContainer = _loc2_.createEmptyMovieClip("mcQuizContainer",1);
      this._mc_Rating = MovieClip(this._mc_quizViewer.rating_mc);
      this.initButtons();
   }
   function setQuizesCollection(pQuizesCollectionVO, pIsChallengeOfTheDayMode)
   {
      com.poptropica.util.Debug.trace("QuizesViewer::setQuizesCollection.length->" + pQuizesCollectionVO.arrayOfQuizes.length,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.clearPrevQuize();
      this._IsChallengeOfTheDayMode = pIsChallengeOfTheDayMode;
      this._quizesCollectionVO = pQuizesCollectionVO;
      this.currentIndex = 0;
      this.createReating();
      if(pIsChallengeOfTheDayMode)
      {
         this.initChallengeOfTheDay();
      }
      else if(this._challenge)
      {
         this.claerChallengeOfTheDay();
      }
   }
   function clearPrevQuize()
   {
      this._mc_quizContainer.unloadMovie();
      if(this._ratingComponent)
      {
         this._ratingComponent.destroy();
      }
   }
   function initButtons()
   {
      this._mcPreviousBtn = this._mc_quizViewer.mcPreviousBtn;
      this._mcNextBtn = this._mc_quizViewer.mcNextBtn;
      this._mcNextBtn._visible = false;
      this._mcPreviousBtn._visible = false;
      this._mcPreviousBtn.onRelease = com.poptropica.util.EventDelegate.create(this,this.onPreviousBtnClick);
      this._mcNextBtn.onRelease = com.poptropica.util.EventDelegate.create(this,this.onNextBtnClick);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._mcNextBtn,2);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._mcPreviousBtn,2);
   }
   function onNextBtnClick()
   {
      ++this.currentIndex;
   }
   function onPreviousBtnClick()
   {
      --this.currentIndex;
   }
   function initChallengeOfTheDay()
   {
      this._mc_challenge = this._mc_quizViewer.attachMovie("mcChallenge","mcChallengeOfTheDay",this._mc_quizViewer.getNextHighestDepth());
      this._challenge = new com.poptropica.views.dailypop.challenges.ChallengeOfTheDayScreen();
      this._challenge.addEventListener(com.poptropica.views.dailypop.challenges.events.ChallengesEvent.CHALLENGES_GO,com.poptropica.util.EventDelegate.create(this,this.onGoClick));
      this._challenge.setChallengeMC(this._mc_challenge);
      this._challenge.chQuizTitle = com.poptropica.models.PopModel.getInstance().getChallengesVO().challengeOfTheDay.chQuizName;
   }
   function loadQuizEngine(pEngineUrl)
   {
      var _loc2_ = new com.poptropica.util.loaders.SwfLoader();
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT,com.poptropica.util.EventDelegate.create(this,this.onQuizInited));
      _loc2_.load(pEngineUrl,this._mc_quizContainer);
   }
   function onGoClick(pEvent)
   {
      this.claerChallengeOfTheDay();
   }
   function claerChallengeOfTheDay()
   {
      this._challenge.clear();
      this._mc_challenge.removeMovieClip();
      delete this._challenge;
   }
   function getEngineUrl()
   {
      return com.poptropica.models.PopModel.getInstance().getChallengesVO().quizeTypesCollection.getQuizeTypeById(this._quizesCollectionVO.typeID).enginePath;
   }
   function onQuizInited()
   {
      this._mc_quizContainer.setListener(this);
      this.startQuiz();
   }
   function getQuizesTotalCount()
   {
      return com.poptropica.models.PopModel.getInstance().getChallengesVO().quizeTypesCollection.getQuizeTypeById(this._quizesCollectionVO.typeID).totalCount;
   }
   function startQuiz()
   {
      var _loc5_ = this._quizesCollectionVO.getQuizVoByIndex(this.currentIndex);
      var _loc3_;
      var _loc4_;
      var _loc6_;
      var _loc2_;
      if(this._IsChallengeOfTheDayMode)
      {
         _loc3_ = com.poptropica.models.PopModel.getInstance().getChallengesVO().challengeOfTheDay.id;
         _loc4_ = com.poptropica.models.PopModel.getInstance().getChallengesVO().challengeOfTheDayResult.getUserChallengeResultByChallengeId(_loc3_);
         _loc6_ = com.poptropica.models.PopModel.getInstance().getChallengesVO().quizeTypesCollection.getQuizeTypeById(this._quizesCollectionVO.typeID).name.split(" ").join("");
         com.poptropica.controllers.PopController.getInstance().track(com.poptropica.models.PopModel.getInstance().getCampaignName(),com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME,com.poptropica.events.trackEvents.DailypopEvent.CHALLENGES_OF_DAY_STARTED,_loc6_);
         this._mc_quizContainer.setResults("","",_loc4_);
      }
      else
      {
         _loc2_ = this._quizesCollectionVO.getQuizResultVoById(this.getCurrentQuizId());
         if(_loc2_.id)
         {
            this._mc_quizContainer.setResults(_loc2_.quizScore,_loc2_.time,_loc2_.quizResult);
         }
      }
      this._mc_quizContainer.init(_loc5_.xmlPath,this._IsChallengeOfTheDayMode);
   }
   function getCurrentQuizId()
   {
      return this._quizesCollectionVO.getQuizVoByIndex(this.currentIndex).id;
   }
   function onQuizResult(score, winLoss, quizTime)
   {
      var _loc3_;
      if(this._IsChallengeOfTheDayMode)
      {
         com.poptropica.controllers.PopController.getInstance().track(com.poptropica.models.PopModel.getInstance().getCampaignName(),com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME,com.poptropica.events.trackEvents.DailypopEvent.CHALLENGES_OF_DAY_FINISHED);
         _loc3_ = com.poptropica.models.PopModel.getInstance().getChallengesVO().challengeOfTheDay.id;
         com.poptropica.controllers.PopController.getInstance().sendUserChallengeResult(_loc3_);
         this._IsChallengeOfTheDayMode = false;
      }
      var _loc6_;
      var _loc2_ = this._quizesCollectionVO.getQuizResultVoById(this.getCurrentQuizId());
      if(score > _loc2_.quizScore || winLoss == 1 && _loc2_.quizResult != 1)
      {
         _loc2_ = new com.poptropica.models.vo.dailyPopVO.challenges.QuizeResultVO(this.getCurrentQuizId(),score,winLoss,quizTime);
         this._quizesCollectionVO.reSaveQuizResult(_loc2_);
         com.poptropica.controllers.PopController.getInstance().sendQuizResult(this.getCurrentQuizId(),String(score),String(winLoss),quizTime,_loc6_);
      }
   }
   function onQuizStart()
   {
      trace("QuizesViewer ->>>> onQuizStart");
      this._mcNextBtn._visible = false;
      this._mcPreviousBtn._visible = false;
   }
   function onQuizFinished()
   {
      trace("QuizesViewer ->>>> onQuizFinished");
      this.showHideNavigationButtons();
   }
   function enableRating(pActive, pIsVisible)
   {
      trace("enableRating -> pActive=" + pActive + "; pIsVisible=" + pIsVisible);
      this._ratingComponent.isActive = pActive;
      this._mc_Rating._visible = pIsVisible;
   }
   function onClickRewiew()
   {
   }
   function onClickAnother()
   {
      ++this.currentIndex;
   }
   function onClickRateIt()
   {
   }
   function get currentIndex()
   {
      return this._currentIndex;
   }
   function set currentIndex(value)
   {
      if(value >= this.getQuizesTotalCount())
      {
         value = 0;
      }
      if(value < 0)
      {
         this._mcPreviousBtn._visible = false;
         return;
      }
      var _loc4_;
      var _loc5_;
      if(value > this._quizesCollectionVO.arrayOfQuizes.length - 1)
      {
         _loc4_ = 10;
         this._offset = value;
         com.poptropica.controllers.PopController.getInstance().initDailyPopChallengesGetQuizes(_loc4_,this._offset,this._quizesCollectionVO.typeID,undefined);
         return;
      }
      if(value != 0)
      {
         this._IsChallengeOfTheDayMode = false;
      }
      if(this._offset > 0)
      {
         value = this._offset;
      }
      this.showHideNavigationButtons(value);
      this._offset = 0;
      this._currentIndex = value;
      this.loadQuizEngine(this.getEngineUrl());
      var _loc3_ = this._quizesCollectionVO.getQuizVoByIndex(this._currentIndex).id;
      this._ratingComponent.currentRating = 0;
      this.getUserRating([_loc3_]);
      trace("currentIndex=" + this.currentIndex + "; TOTAL COUNT = " + this.getQuizesTotalCount());
   }
   function showHideNavigationButtons(pQuizIndex)
   {
      if(pQuizIndex == this.getQuizesTotalCount() - 1)
      {
         this._mcNextBtn._visible = false;
      }
      if(pQuizIndex < this.getQuizesTotalCount() - 1)
      {
         this._mcNextBtn._visible = true;
      }
      if(pQuizIndex == 0)
      {
         this._mcPreviousBtn._visible = false;
      }
      if(pQuizIndex > 0)
      {
         this._mcPreviousBtn._visible = true;
      }
   }
   function setRating(pRating)
   {
      this._ratingComponent.currentRating = pRating;
      this._mc_Rating._visible = true;
   }
   function createReating()
   {
      var _loc2_ = MovieClip(this._mc_Rating.rating_mc);
      if(_loc2_)
      {
         _loc2_.removeMovieClip();
      }
      var _loc3_ = this._mc_Rating.createEmptyMovieClip("rating_mc",this._mc_Rating.getNextHighestDepth());
      this._ratingComponent = new com.poptropica.views.rating.Rating(_loc3_);
      this._ratingComponent.isAggregate = true;
      this._ratingComponent.isActive = false;
      this._ratingComponent.addEventListener(com.poptropica.events.RatingEvent.USER_RATE_ITEM,com.poptropica.util.EventDelegate.create(this,this.onUserRateItem));
   }
   function onUserRateItem(pEvent)
   {
      var _loc2_ = this._quizesCollectionVO.getQuizVoByIndex(this._currentIndex).id;
      this.rateItem(_loc2_,pEvent.rating);
   }
   function rateItem(pItemId, pRate)
   {
      var _loc3_ = new com.poptropica.models.vo.rating.RatingItemVO(pItemId,pRate);
      com.poptropica.controllers.PopController.getInstance().userRateItem(pItemId,pRate);
   }
   function getUserRating(pArrayOfIDs)
   {
      com.poptropica.controllers.PopController.getInstance().initAgrigateItemsRatingData(pArrayOfIDs);
   }
}
