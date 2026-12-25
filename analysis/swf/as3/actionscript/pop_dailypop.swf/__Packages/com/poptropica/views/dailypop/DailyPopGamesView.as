class com.poptropica.views.dailypop.DailyPopGamesView extends com.poptropica.mvc.AbstractView
{
   var _arrayOfSlots;
   var _backgraund_mc;
   var _banerVO;
   var _banner_mc;
   var _content_mc;
   var _controller;
   var _gameDetailsView;
   var _game_delails_mc;
   var _model;
   var _nextBtn_mc;
   var _pageVO;
   var _previousBtn_mc;
   var _slotHolder_mc;
   var _slot_mask_mc;
   var _currentComicPageIndex = 0;
   var _maxComicPageIndex = 0;
   function DailyPopGamesView(m, c, target, depth)
   {
      super(m,c);
      com.poptropica.util.Debug.trace("DailyPopGamesView::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.make(target,depth);
      m.addObserver(this);
      var _loc3_ = 2;
      com.poptropica.controllers.PopController(c).initDailyPopGameIndexPageData(_loc3_);
   }
   function update(o, pInfoObj)
   {
      com.poptropica.util.Debug.trace("DailyPopGamesView::update()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc0_;
      if((_loc0_ = pInfoObj._type) === com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_GAMES_INDEX_PAGE_ASSETS_LOADED)
      {
         this.setPageDataData(com.poptropica.models.vo.dailyPopVO.GameIndexPageVO(pInfoObj._data));
      }
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("DailyPopGamesView::clear()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._nextBtn_mc);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._previousBtn_mc);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._banner_mc);
      this._model.removeObserver(this);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._arrayOfSlots.length)
      {
         _loc3_ = this._arrayOfSlots[_loc2_];
         _loc3_.clear();
         _loc2_ = _loc2_ + 1;
      }
      delete this._banner_mc.onRelease;
      this._banner_mc.unloadMovie();
      this._gameDetailsView.clear();
      for(var _loc4_ in this)
      {
         if(typeof this[_loc4_] == "movieclip")
         {
            MovieClip(this[_loc4_]).removeMovieClip();
         }
         else
         {
            delete this[_loc4_];
         }
      }
   }
   function make(pTarget, pDepth)
   {
      com.poptropica.util.Debug.trace("DailyPopGamesView::make()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._content_mc = pTarget.createEmptyMovieClip("dailypop_comics_mc",pDepth);
      this._backgraund_mc = this._content_mc.attachMovie("LibDailyPopComicsMC","backgraund_mc",this._content_mc.getNextHighestDepth());
      this._slotHolder_mc = this._backgraund_mc.createEmptyMovieClip("slot_holred_mc",this._backgraund_mc.getNextHighestDepth());
      this._slot_mask_mc = this._backgraund_mc.mcSlotsMask;
      this._banner_mc = this._backgraund_mc.mcBanner;
      this._previousBtn_mc = this._backgraund_mc.mcPreviousBtn;
      this._nextBtn_mc = this._backgraund_mc.mcNextBtn;
      this._slot_mask_mc.swapDepths(this._backgraund_mc.getNextHighestDepth());
      this._previousBtn_mc._visible = false;
      this._nextBtn_mc._visible = false;
      this._previousBtn_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.btnClick,-1);
      this._nextBtn_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.btnClick,1);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._previousBtn_mc,2);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._nextBtn_mc,2);
      this.trackGameIndexViewed();
   }
   function setPageDataData(pData)
   {
      this._pageVO = pData;
      this.createSlots(this._pageVO.arrayOfGamesVO);
      this.getBannerData();
   }
   function getBannerData()
   {
      var _loc2_ = new com.poptropica.controllers.commands.GetAdCommand();
      _loc2_.addEventListener(com.poptropica.controllers.events.CommandEvent.COMMAND_COMPLETE,com.poptropica.util.EventDelegate.create(this,this.onBanerData));
      _loc2_.type = "Games Index";
      _loc2_.override_offmain = 1;
      _loc2_.exec();
   }
   function onBanerData(pEvent)
   {
      this._banerVO = com.poptropica.models.vo.AdvertisementVO(pEvent._data);
      this.loadBannerContent(this._banerVO.campaign_file1);
   }
   function loadBannerContent(pUrl)
   {
      var _loc2_ = new com.poptropica.util.loaders.SwfLoader();
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT,com.poptropica.util.EventDelegate.create(this,this.onBannerInited));
      _loc2_.load(pUrl,this._banner_mc);
   }
   function onBannerInited()
   {
      this._banner_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBannerPress);
      com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._banner_mc);
   }
   function onBannerPress()
   {
      com.poptropica.controllers.PopController(this._controller).link(this._banerVO.click_through_URL);
   }
   function trackGameIndexViewed()
   {
      var _loc3_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc1_ = com.poptropica.events.trackEvents.DailypopEvent.GAME_INDEX_VIEWED;
      com.poptropica.controllers.PopController.getInstance().track(_loc3_,_loc2_,_loc1_);
   }
   function btnClick(pValue)
   {
      this.currentComicPageIndex += pValue;
   }
   function createSlots(pData)
   {
      this._arrayOfSlots = new Array();
      var _loc5_ = 4;
      var _loc11_ = 62;
      var _loc10_ = 55;
      var _loc12_ = 352;
      var _loc13_ = 5;
      this.maxComicPageIndex = Math.ceil(pData.length / (_loc5_ * 2));
      this.currentComicPageIndex = 1;
      var _loc2_ = 0;
      var _loc6_;
      var _loc4_;
      var _loc3_;
      var _loc8_;
      var _loc7_;
      while(_loc2_ < pData.length)
      {
         _loc6_ = com.poptropica.models.vo.dailyPopVO.GameVO(pData[_loc2_]);
         _loc4_ = new com.poptropica.views.dailypop.elements.Slot();
         _loc3_ = this._slotHolder_mc.attachMovie("LibDailyPopSlotMC","slotMC_" + _loc2_,this._slotHolder_mc.getNextHighestDepth());
         _loc8_ = Math.floor(_loc2_ / _loc5_);
         _loc7_ = _loc2_ >= _loc5_ ? _loc2_ % _loc5_ : _loc2_;
         _loc4_.onSlotPressCallBackFunction = com.poptropica.util.EventDelegate.create(this,this.onSlotPress);
         _loc4_.setSlotMC(_loc3_);
         _loc4_.slotData = _loc6_;
         _loc3_._x = _loc11_ + _loc8_ * _loc12_;
         _loc3_._y = _loc10_ + _loc7_ * (_loc3_._height + _loc13_);
         this._arrayOfSlots.push(_loc4_);
         _loc2_ = _loc2_ + 1;
      }
      this._slotHolder_mc.setMask(this._slot_mask_mc);
   }
   function onSlotPress(pData)
   {
      var _loc2_ = com.poptropica.models.vo.dailyPopVO.GameVO(pData);
      this.showGameDetailsPage(_loc2_);
   }
   function showGameDetailsPage(pGameVO)
   {
      if(this._game_delails_mc)
      {
         this._game_delails_mc.removeMovieClip();
      }
      this._game_delails_mc = this._content_mc.createEmptyMovieClip("game_delails",this._content_mc.getNextHighestDepth());
      if(this._gameDetailsView)
      {
         this._gameDetailsView.clear();
      }
      this._gameDetailsView = new com.poptropica.views.dailypop.DailyPopGameDetails(this._model,this._controller,this._game_delails_mc,1);
      this._gameDetailsView.setGameVO(pGameVO);
   }
   function get currentComicPageIndex()
   {
      return this._currentComicPageIndex;
   }
   function set currentComicPageIndex(value)
   {
      if(value < 1 || value > this.maxComicPageIndex)
      {
         return;
      }
      this._currentComicPageIndex = value;
      this._nextBtn_mc.enabled = true;
      this._nextBtn_mc._visible = true;
      this._previousBtn_mc.enabled = true;
      this._previousBtn_mc._visible = true;
      if(value >= this.maxComicPageIndex)
      {
         this._nextBtn_mc.gotoAndStop(1);
         this._nextBtn_mc.enabled = false;
         this._nextBtn_mc._visible = false;
      }
      if(value == 1)
      {
         this._previousBtn_mc.gotoAndStop(1);
         this._previousBtn_mc.enabled = false;
         this._previousBtn_mc._visible = false;
      }
      var _loc3_ = (- (this._currentComicPageIndex - 1)) * 704;
      com.greensock.TweenLite.to(this._slotHolder_mc,1,{_x:_loc3_,ease:com.greensock.easing.Expo.easeOut});
   }
   function get maxComicPageIndex()
   {
      return this._maxComicPageIndex;
   }
   function set maxComicPageIndex(value)
   {
      this._maxComicPageIndex = value;
   }
}
