class com.poptropica.views.dailypop.DailyPopGameDetails extends com.poptropica.mvc.AbstractView
{
   var _back_btn_mc;
   var _bg_mc;
   var _content_mc;
   var _controller;
   var _gameContainer;
   var _gameContainerMask;
   var _gameDetailsVO;
   var _gameVO;
   var _model;
   var _previousScore;
   var _ratingComponent;
   var _rating_mc;
   var _swfLoader;
   var _tfYourHightScore;
   var _topScoreMonth;
   var _topScoreToday;
   var _topScoreWeek;
   var _top_score_month_mc;
   var _top_score_today_mc;
   var _top_score_week_mc;
   static var DISPLAY_AREA_WIDTH = 550;
   static var DISPLAY_AREA_HEIGHT = 400;
   var _isGameIneted = false;
   var _isTopScoreElementsInited = false;
   var _countOfTopScoreElementsInited = 0;
   function DailyPopGameDetails(m, c, target, depth)
   {
      super(m,c);
      com.poptropica.util.Debug.trace("DailyPopGameDetails::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.make(target,depth);
      m.addObserver(this);
      com.poptropica.controllers.PopController(c).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_LOADING);
   }
   function update(o, pInfoObj)
   {
      com.poptropica.util.Debug.trace("DailyPopComicsHomeView::update()->" + pInfoObj._type,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc3_;
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_GAMES_DETAILS_ASSETS_LOADED:
            this.setGameDetailsData(com.poptropica.models.vo.dailyPopVO.GameDetailsVO(pInfoObj._data));
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.USER_ITEMS_RATING_SET:
            _loc3_ = com.poptropica.models.vo.rating.RatingItemVO(com.poptropica.models.vo.rating.RatingVO(pInfoObj._data).arrayOfRatings[0]);
            if(_loc3_.id == this._gameVO.id)
            {
               this._ratingComponent.currentRating = _loc3_.rating;
            }
         default:
            return;
      }
   }
   function setGameDetailsData(pGameDetailsVO)
   {
      this._gameDetailsVO = pGameDetailsVO;
      var _loc9_ = new com.poptropica.models.vo.dailyPopVO.HighscoreVO(0,undefined,undefined);
      var _loc5_ = new com.poptropica.models.vo.dailyPopVO.HighscoreVO(10,"Black Widow","0,16506823,0,13152927,54,squint,blackWidow2,SS,4,blackWidow2,blackWidow2,blackWidow,1,1,1,1,blackWidow2,none".split(","));
      var _loc7_ = new com.poptropica.models.vo.dailyPopVO.HighscoreVO(15,"Binary Bard","1,16768982,15893790,13415083,71,squint,cyberJester,cyberJester,4,cyberJester,cyberJester,1,1,1,cyberJester,1,1,none".split(","));
      var _loc4_ = new com.poptropica.models.vo.dailyPopVO.HighscoreVO(20,"Captain Crawfish","1,16506827,5257770,13152930,63,squint,captCrawfish,captCrawfish,4,captCrawfish,captCrawfish,captCrawfish,captCrawfish,1,captCrawfish,captCrawfish,1,none".split(","));
      var _loc8_ = !(!this._gameDetailsVO.today.highscore || this._gameDetailsVO.today.highscore == 0) ? this._gameDetailsVO.today : _loc5_;
      var _loc10_ = !(!this._gameDetailsVO.week.highscore || this._gameDetailsVO.week.highscore == 0) ? this._gameDetailsVO.week : _loc7_;
      var _loc6_ = !(!this._gameDetailsVO.month.highscore || this._gameDetailsVO.month.highscore == 0) ? this._gameDetailsVO.month : _loc4_;
      this._tfYourHightScore.text = String(this._gameDetailsVO.personal.highscore ? this._gameDetailsVO.personal.highscore : _loc9_.highscore);
      this._previousScore = Number(this._tfYourHightScore.text);
      this._topScoreToday.setTopScoreVO(_loc8_,"day",com.poptropica.util.EventDelegate.create(this,this.onTopScoreElementIneted));
      this._topScoreWeek.setTopScoreVO(_loc10_,"week",com.poptropica.util.EventDelegate.create(this,this.onTopScoreElementIneted));
      this._topScoreMonth.setTopScoreVO(_loc6_,"month",com.poptropica.util.EventDelegate.create(this,this.onTopScoreElementIneted));
      if(this._gameContainer)
      {
         this._gameContainer.removeMovieClip();
      }
      this._gameContainer = this._content_mc.attachMovie("mcGameContainer","game_container",this._content_mc.getNextHighestDepth());
      this._gameContainer._x = -5000;
      this._gameContainer._y = -5000;
      this._gameContainer._visible = false;
      if(this._gameContainerMask)
      {
         this._gameContainerMask.removeMovieClip();
      }
      this._gameContainerMask = this._content_mc.createEmptyMovieClip("game_container_mask",this._content_mc.getNextHighestDepth());
      this._gameContainerMask._x = 220;
      this._gameContainerMask._y = 110;
      var _loc3_ = !this._gameVO.width ? 550 : this._gameVO.width;
      var _loc2_ = !this._gameVO.height ? 400 : this._gameVO.height;
      this._gameContainerMask.beginFill(16711680,0);
      this._gameContainerMask.moveTo(0,0);
      this._gameContainerMask.lineTo(_loc3_,0);
      this._gameContainerMask.lineTo(_loc3_,_loc2_);
      this._gameContainerMask.lineTo(0,_loc2_);
      this._gameContainerMask.lineTo(0,0);
      this._gameContainerMask.endFill();
      this._swfLoader = new com.poptropica.util.loaders.SwfLoader();
      this._swfLoader.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT,com.poptropica.util.EventDelegate.create(this,this.onGameInited));
      this._swfLoader.load(this._gameVO.swfPath,this._gameContainer);
   }
   function onTopScoreElementIneted()
   {
      this._countOfTopScoreElementsInited++;
      if(this._countOfTopScoreElementsInited == 3)
      {
         this.isTopScoreElementsInited = true;
      }
   }
   function onGameInited()
   {
      if(String(this._gameVO.partner).toUpperCase() == "POPCAP")
      {
         this._gameContainer.zone_api = "true";
         this._gameContainer.GameLaunch = com.poptropica.util.EventDelegate.create(this,this.onGameLaunch);
         this._gameContainer.BroadcastGameScore = com.poptropica.util.EventDelegate.create(this,this.onBroadcastGameScore);
         this._gameContainer.SubmitFinal = com.poptropica.util.EventDelegate.create(this,this.onSubmitFinal);
         this._gameContainer.RoundIntermission = com.poptropica.util.EventDelegate.create(this,this.onRoundIntermission);
         this._gameContainer._lockroot = true;
         this._gameContainer.gotoAndStop("menu");
      }
      if(String(this._gameVO.partner).toUpperCase() == "ARMOR")
      {
         this._gameContainer._lockroot = true;
      }
      if(String(this._gameVO.partner).toUpperCase() == "MINICLIP")
      {
         this._gameContainer._lockroot = true;
         this._gameContainer.SubmitFinal = com.poptropica.util.EventDelegate.create(this,this.onSubmitFinal);
      }
      this._gameContainer._x = 220;
      this._gameContainer._y = 110;
      this._gameContainer.setMask(this._gameContainerMask);
      this._gameContainer._visible = true;
      this.isGameIneted = true;
      this.fitTheSize();
      this.trackGameViewed();
   }
   function fitTheSize()
   {
      var _loc3_ = this._gameContainer._width;
      var _loc2_ = this._gameContainer._height;
      var _loc5_ = this._gameContainer.getWidth();
      var _loc4_ = this._gameContainer.getHeight();
      if(this._gameContainer._height > DISPLAY_AREA_HEIGHT && _loc4_ > DISPLAY_AREA_HEIGHT)
      {
         this._gameContainer._height = DISPLAY_AREA_HEIGHT * _loc2_ / _loc4_;
         this._gameContainer._width = this._gameContainer._height * _loc3_ / _loc2_;
      }
      if(this._gameContainer._width > DISPLAY_AREA_WIDTH && _loc5_ > DISPLAY_AREA_WIDTH)
      {
         this._gameContainer._width = DISPLAY_AREA_WIDTH * _loc3_ / _loc5_;
         this._gameContainer._height = this._gameContainer._width * _loc2_ / _loc3_;
      }
      this._gameContainerMask._width = _loc5_ * this._gameContainer._xscale / 100;
      this._gameContainerMask._height = _loc4_ * this._gameContainer._yscale / 100;
   }
   function onRoundIntermission()
   {
      this.sendGameResultToServer(this._gameContainer.mmscore);
   }
   function onSubmitFinal()
   {
      this.sendGameResultToServer(this._gameContainer.mmscore);
      this._gameContainer.gotoAndStop("menu");
   }
   function sendGameResultToServer(pScore, pLevel, pWin, pLoss, pGameTime, pPersonalHighScore, pCategory)
   {
      if(Number(pScore) == 0 || Number(pScore) == this._previousScore)
      {
         return undefined;
      }
      this._previousScore = Number(pScore);
      var _loc6_ = this._gameDetailsVO.personal.highscore < pScore;
      if(pScore > this._gameDetailsVO.today.highscore)
      {
         pCategory = "daily_highscore";
      }
      if(pScore > this._gameDetailsVO.week.highscore)
      {
         pCategory = "weekly_highscore";
      }
      if(pScore > this._gameDetailsVO.month.highscore)
      {
         pCategory = "monthly_highscore";
      }
      var _loc4_ = this._gameVO.id;
      var _loc5_ = new com.poptropica.models.proxy.dailyPop.SubmitGameProxy();
      _loc5_.sendData(com.poptropica.util.EventDelegate.create(this,this.onResultSubmited),_loc4_,pScore,pLevel,pWin,pLoss,pGameTime,_loc6_,pCategory);
   }
   function onResultSubmited(pData)
   {
   }
   function onBroadcastGameScore()
   {
   }
   function onGameLaunch()
   {
      this._gameContainer.gotoAndStop("game");
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("DailyPopGameDetails::clear()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.sendGameResultToServer(!this._gameContainer.mmscore ? 0 : this._gameContainer.mmscore);
      this._ratingComponent.destroy();
      this._rating_mc.removeMovieClip();
      this._model.removeObserver(this);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._back_btn_mc);
      this._gameContainer.unloadMovie();
      this._gameContainer.removeMovieClip();
      this._gameContainerMask.removeMovieClip();
      delete this._swfLoader;
      delete this._gameDetailsVO;
      delete this._gameVO;
      this._content_mc.removeMovieClip();
   }
   function setGameVO(pGameVO)
   {
      this._gameVO = pGameVO;
      this.getUserRating([this._gameVO.id]);
      com.poptropica.controllers.PopController(this._controller).initDailyPopGameDetailsPageData(pGameVO.id);
   }
   function setPageData(pData)
   {
   }
   function make(pTarget, pDepth)
   {
      com.poptropica.util.Debug.trace("DailyPopGameDetails::make()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._content_mc = pTarget.attachMovie("LibDailyPopGamesMC","game_details",pTarget.getNextHighestDepth());
      this._back_btn_mc = this._content_mc.mcBackBtn;
      this._bg_mc = this._content_mc.mcBg;
      this._top_score_today_mc = this._content_mc.mcTopScoreToday;
      this._top_score_week_mc = this._content_mc.mcTopScoreWeek;
      this._top_score_month_mc = this._content_mc.mcTopScoreMonth;
      this._tfYourHightScore = TextField(this._content_mc.tfYourHighScore);
      this._topScoreToday = new com.poptropica.views.dailypop.elements.TopScoreElement();
      this._topScoreWeek = new com.poptropica.views.dailypop.elements.TopScoreElement();
      this._topScoreMonth = new com.poptropica.views.dailypop.elements.TopScoreElement();
      this._topScoreToday.setTopScoreMC(this._top_score_today_mc);
      this._topScoreWeek.setTopScoreMC(this._top_score_week_mc);
      this._topScoreMonth.setTopScoreMC(this._top_score_month_mc);
      this._back_btn_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBackBtnPress);
      this._bg_mc.onPress = function()
      {
      };
      this._bg_mc.useHandCursor = false;
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._back_btn_mc,2);
      this.createReating();
   }
   function createReating()
   {
      if(this._rating_mc)
      {
         this._rating_mc.removeMovieClip();
      }
      this._rating_mc = this._content_mc.createEmptyMovieClip("rating_mc",this._content_mc.getNextHighestDepth());
      this._rating_mc._x = 635;
      this._rating_mc._y = 50;
      this._ratingComponent = new com.poptropica.views.rating.Rating(this._rating_mc);
      this._ratingComponent.isAggregate = true;
      this._ratingComponent.addEventListener(com.poptropica.events.RatingEvent.USER_RATE_ITEM,com.poptropica.util.EventDelegate.create(this,this.onUserRateGame));
   }
   function onUserRateGame(pEvent)
   {
      this.rateItem(this._gameVO.id,pEvent.rating);
   }
   function rateItem(pItemId, pRate)
   {
      var _loc4_ = new com.poptropica.models.vo.rating.RatingItemVO(pItemId,pRate);
      com.poptropica.controllers.PopController(this._controller).userRateItem(pItemId,pRate);
   }
   function getUserRating(pArrayOfIDs)
   {
      com.poptropica.controllers.PopController(this._controller).initAgrigateItemsRatingData(pArrayOfIDs);
   }
   function onBackBtnPress()
   {
      this.clear();
      this.trackGameIndexViewed();
   }
   function trackGameIndexViewed()
   {
      var _loc3_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc1_ = com.poptropica.events.trackEvents.DailypopEvent.GAME_INDEX_VIEWED;
      com.poptropica.controllers.PopController.getInstance().track(_loc3_,_loc2_,_loc1_);
   }
   function trackGameViewed()
   {
      var _loc5_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc3_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.GAME_VIEWED;
      var _loc4_ = this._gameVO.name;
      com.poptropica.controllers.PopController.getInstance().track(_loc5_,_loc3_,_loc2_,_loc4_);
   }
   function get isGameIneted()
   {
      return this._isGameIneted;
   }
   function set isGameIneted(value)
   {
      this._isGameIneted = value;
      if(value && this.isTopScoreElementsInited)
      {
         com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
      }
   }
   function get isTopScoreElementsInited()
   {
      return this._isTopScoreElementsInited;
   }
   function set isTopScoreElementsInited(value)
   {
      if(value && this.isGameIneted)
      {
         com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
      }
      this._isTopScoreElementsInited = value;
   }
}
