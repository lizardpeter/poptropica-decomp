class com.poptropica.views.dailypop.DailyPopChallengesView extends com.poptropica.mvc.AbstractView
{
   var _controller;
   var _currentQuizCollection;
   var _currentQuizCollectionType;
   var _mc_avatar;
   var _mc_bg;
   var _mc_content;
   var _model;
   var _quizSelector;
   var _quizViewer;
   var _isChallengeOfTheDayMode = true;
   var _isAvatarLoaded = true;
   var _isQuizTypesLoaded = false;
   var _isChalangesOfTheDayVOLoaded = false;
   var _isChalangesResultsLoaded = false;
   function DailyPopChallengesView(m, c, target, depth)
   {
      super(m,c);
      com.poptropica.util.Debug.trace("DailyPopChallengesView::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.make(target,depth);
      m.addObserver(this);
      com.poptropica.controllers.PopController(c).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_LOADING);
      com.poptropica.controllers.PopController(c).initDailyPopChallengesQuizTypesData();
   }
   function update(o, pInfoObj)
   {
      com.poptropica.util.Debug.trace("DailyPopChallengesView::update() pInfoObj._type=" + pInfoObj._type,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc2_;
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_CHALLENGES_QUIZE_TYPES_LOADED:
            this.onQuizTypesloaded();
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_CHALLENGES_OF_THE_DAY_LOADED:
            this.onChallengeOfTheDayVOLoaded();
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_CHALLENGES_QUIZES_WITH_RESULTS_LOADED:
            this.onQuizesDataLoaded();
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_USER_CHALLENGES_RESULTS_LOADED:
            this.onUserChallengesResultLoaded();
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.USER_ITEMS_RATING_SET:
            _loc2_ = com.poptropica.models.vo.rating.RatingItemVO(com.poptropica.models.vo.rating.RatingVO(pInfoObj._data).arrayOfRatings[0]);
            if(_loc2_.id == this._quizViewer.getCurrentQuizId())
            {
               this._quizViewer.setRating(_loc2_.rating);
            }
         default:
            return;
      }
   }
   function onUserChallengesResultLoaded()
   {
      this._isChalangesResultsLoaded = true;
      this.initChallangeOfTheDay();
   }
   function onQuizesDataLoaded()
   {
      this.setDataToQuizViewer();
   }
   function onChallengeOfTheDayVOLoaded()
   {
      this._isChalangesOfTheDayVOLoaded = true;
      this._currentQuizCollectionType = com.poptropica.models.PopModel(this._model).getChallengesVO().challengeOfTheDay.chTypeID;
      com.poptropica.controllers.PopController.getInstance().initUserChallengesResult(com.poptropica.models.PopModel(this._model).getChallengesVO().challengeOfTheDay.id);
   }
   function onQuizTypesloaded()
   {
      this._isQuizTypesLoaded = true;
      com.poptropica.controllers.PopController(this._controller).initDailyPopChallengesOfTheDayData();
   }
   function initChallangeOfTheDay()
   {
      var _loc2_ = com.poptropica.models.PopModel(this._model).getChallengesVO().challengeOfTheDay;
      this.getQuizes(10,0,_loc2_.chTypeID,_loc2_.chQuizID);
      this.initQuizSelector();
      this.checkSectionInit();
   }
   function setDataToQuizViewer()
   {
      this._currentQuizCollection = com.poptropica.models.PopModel(this._model).getChallengesVO().quizesCollectionHolder.getQuizeCollectionByType(this._currentQuizCollectionType);
      this._quizViewer.setQuizesCollection(this._currentQuizCollection,this._isChallengeOfTheDayMode);
      this._isChallengeOfTheDayMode = false;
   }
   function getQuizes(pQuantity, pOffset, pType, pChallengeQuizId)
   {
      com.poptropica.controllers.PopController(this._controller).initDailyPopChallengesGetQuizes(pQuantity,pOffset,pType,pChallengeQuizId);
   }
   function initQuizSelector()
   {
      this._quizSelector.addEventListener(com.poptropica.views.dailypop.challenges.events.ChallengesEvent.QUIZ_SELECTED,com.poptropica.util.EventDelegate.create(this,this.onQuizSelected));
      this._quizSelector.setData(com.poptropica.models.PopModel(this._model).getChallengesVO().quizeTypesCollection);
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("DailyPopChallengesView::clear()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._model.removeObserver(this);
      this._quizSelector.clear();
      this._quizViewer.clear();
      for(var _loc2_ in this)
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
   function make(pTarget, pDepth)
   {
      com.poptropica.util.Debug.trace("DailyPopChallengesView::make()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._mc_content = pTarget.attachMovie("LibDailyPopChallengesMC","challenges",pTarget.getNextHighestDepth());
      this._mc_bg = this._mc_content.mcBg;
      this._mc_bg.onPress = function()
      {
      };
      this._mc_bg.useHandCursor = false;
      this._quizSelector = new com.poptropica.views.dailypop.challenges.QuizesSelector();
      this._quizSelector.setQuizSelectorMC(this._mc_content.mcQuizSelector);
      this._quizViewer = new com.poptropica.views.dailypop.challenges.QuizesViewer(this);
      this._quizViewer.setQuizViewerMC(this._mc_content.mcQuizViewer);
      this._mc_avatar = this._mc_content.avatar_mc;
   }
   function initAvatar()
   {
      var _loc2_ = new com.poptropica.util.loaders.SwfLoader();
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT,com.poptropica.util.EventDelegate.create(this,this.onAvatarLoaded));
      _loc2_.load("char.swf",this._mc_avatar);
   }
   function onAvatarLoaded()
   {
      this._mc_avatar._visible = false;
      this._mc_avatar.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.onAvatarInited);
   }
   function onAvatarInited()
   {
      if(this._mc_avatar.loadingFinished)
      {
         delete this._mc_avatar.onEnterFrame;
         this._mc_avatar._xscale = -100;
         this._mc_avatar._visible = true;
         this._mc_avatar.createBackPlayer();
         this._mc_avatar.avatar.nextFrame();
         this._isAvatarLoaded = true;
         this.checkSectionInit();
      }
   }
   function onQuizSelected(pEvent)
   {
      this._currentQuizCollectionType = pEvent.typeID;
      var _loc2_ = 10;
      var _loc3_ = 0;
      var _loc4_;
      this.getQuizes(_loc2_,_loc3_,this._currentQuizCollectionType,undefined);
   }
   function checkSectionInit()
   {
      com.poptropica.util.Debug.trace("DailyPopChallengesView::checkSectionInit()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      if(this._isAvatarLoaded && this._isChalangesOfTheDayVOLoaded && this._isQuizTypesLoaded && this._isChalangesResultsLoaded)
      {
         com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
      }
   }
}
