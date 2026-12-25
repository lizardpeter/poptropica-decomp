class com.poptropica.views.dailypop.DailyPopComicsHomeView extends com.poptropica.mvc.AbstractView
{
   var _arrayOfSlots;
   var _backgraund_mc;
   var _banerVO;
   var _banner_mc;
   var _comic_viewer_holder_mc;
   var _content_mc;
   var _controller;
   var _model;
   var _nextBtn_mc;
   var _pageVO;
   var _previousBtn_mc;
   var _slotHolder_mc;
   var _slot_mask_mc;
   static var COMIC_VIEWER_PATH = "framework/sections/comic_viewer/comic_viewer.swf";
   var _currentComicPageIndex = 0;
   var _maxComicPageIndex = 0;
   function DailyPopComicsHomeView(m, c, target, depth)
   {
      super(m,c);
      com.poptropica.util.Debug.trace("DailyPopComicsHomeView::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.make(target,depth);
      m.addObserver(this);
      com.poptropica.controllers.PopController(c).initDailyPopComicHomePageData();
   }
   function update(o, pInfoObj)
   {
      com.poptropica.util.Debug.trace("DailyPopComicsHomeView::update()->" + pInfoObj._type,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_COMIC_HOME_PAGE_ASSETS_LOADED:
            this.setPageDataData(com.poptropica.models.vo.dailyPopVO.ComicHomePageVO(pInfoObj._data));
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.COMIC_VIEWER_DATA_SET:
            this.loadComicViewer();
         default:
            return;
      }
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("DailyPopComicsHomeView::clear()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._model.removeObserver(this);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._arrayOfSlots.length)
      {
         _loc3_ = this._arrayOfSlots[_loc2_];
         _loc3_.clear();
         _loc2_ = _loc2_ + 1;
      }
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._previousBtn_mc);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._nextBtn_mc);
      delete this._banner_mc.onRelease;
      this._banner_mc.unloadMovie();
      this._comic_viewer_holder_mc.unloadMovie();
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
      false;
   }
   function cleanUpComicsIndex()
   {
      com.poptropica.util.Debug.trace("DailyPopComicsHomeView::cleanUpComicsIndex()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._arrayOfSlots.length)
      {
         _loc3_ = this._arrayOfSlots[_loc2_];
         _loc3_.clear();
         _loc2_ = _loc2_ + 1;
      }
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._previousBtn_mc);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._nextBtn_mc);
      delete this._banner_mc.onRelease;
      this._banner_mc.unloadMovie();
      this._backgraund_mc.unloadMovie();
   }
   function make(pTarget, pDepth)
   {
      com.poptropica.util.Debug.trace("DailyPopComicsHomeView::make()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._content_mc = pTarget.createEmptyMovieClip("dailypop_comics_mc" + random(999),pTarget.getNextHighestDepth());
      this._backgraund_mc = this._content_mc.attachMovie("LibDailyPopComicsMC","backgraund_mc",this._content_mc.getNextHighestDepth());
      this._slotHolder_mc = this._backgraund_mc.createEmptyMovieClip("slot_holred_mc",this._backgraund_mc.getNextHighestDepth());
      this._slot_mask_mc = this._backgraund_mc.mcSlotsMask;
      this._banner_mc = this._backgraund_mc.mcBanner;
      this._previousBtn_mc = this._backgraund_mc.mcPreviousBtn;
      this._nextBtn_mc = this._backgraund_mc.mcNextBtn;
      this._comic_viewer_holder_mc = this._content_mc.createEmptyMovieClip("comic_viewer_holder_mc",this._content_mc.getNextHighestDepth());
      this._previousBtn_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.btnClick,-1);
      this._nextBtn_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.btnClick,1);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._previousBtn_mc,2);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._nextBtn_mc,2);
      this._nextBtn_mc._visible = false;
      this._previousBtn_mc._visible = false;
      this.trackComicIndexViewed();
   }
   function trackComicIndexViewed()
   {
      var _loc3_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc1_ = com.poptropica.events.trackEvents.DailypopEvent.COMIC_INDEX_VIEWED;
      com.poptropica.controllers.PopController.getInstance().track(_loc3_,_loc2_,_loc1_);
   }
   function loadComicViewer()
   {
      var _loc2_ = new com.poptropica.util.loaders.SwfLoader();
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_COMPLETE,this.onComicViewerLoaded);
      _loc2_.load(COMIC_VIEWER_PATH,this._comic_viewer_holder_mc);
   }
   function onComicViewerLoaded(e)
   {
      com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
   }
   function setPageDataData(pData)
   {
      this._pageVO = pData;
      this.createSlots(this._pageVO.arrayOfComicsVO);
      this.getBannerData();
   }
   function getBannerData()
   {
      var _loc2_ = new com.poptropica.controllers.commands.GetAdCommand();
      _loc2_.addEventListener(com.poptropica.controllers.events.CommandEvent.COMMAND_COMPLETE,com.poptropica.util.EventDelegate.create(this,this.onBanerData));
      _loc2_.type = "Comics Index";
      _loc2_.override_offmain = 1;
      _loc2_.testDataPath = "test_data/get_campaigns_comic_viewer.txt";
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
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_ERROR,com.poptropica.util.EventDelegate.create(this,this.onBannerLoadingError));
      _loc2_.load(pUrl,this._banner_mc);
   }
   function onBannerLoadingError()
   {
      com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
   }
   function onBannerInited()
   {
      this._banner_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.onBannerPress);
      com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._banner_mc);
   }
   function onBannerPress()
   {
      this.trackComicAdPress();
      com.poptropica.controllers.PopController(this._controller).link(this._banerVO.click_through_URL);
   }
   function trackComicAdPress()
   {
      var _loc3_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc1_ = com.poptropica.events.trackEvents.DailypopEvent.COMMIC_AD_CLICKED;
      com.poptropica.controllers.PopController.getInstance().track(_loc3_,_loc2_,_loc1_);
   }
   function btnClick(pValue)
   {
      if(pValue == 1)
      {
         this.trackComicNextButtonPrees();
      }
      this.currentComicPageIndex += pValue;
   }
   function trackComicNextButtonPrees()
   {
      var _loc3_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc1_ = com.poptropica.events.trackEvents.DailypopEvent.COMIC_NEXT_CLICKED;
      com.poptropica.controllers.PopController.getInstance().track(_loc3_,_loc2_,_loc1_);
   }
   function createSlots(pData)
   {
      this._arrayOfSlots = new Array();
      var _loc7_ = 4;
      var _loc14_ = 62;
      var _loc13_ = 55;
      var _loc15_ = 352;
      var _loc16_ = 5;
      this.maxComicPageIndex = Math.ceil(pData.length / (_loc7_ * 2));
      this.currentComicPageIndex = 1;
      var _loc11_ = false;
      var _loc12_;
      var _loc6_;
      var _loc2_;
      if(com.poptropica.models.PopModel(this._model).pathArray[2] != undefined && typeof com.poptropica.models.PopModel(this._model).pathArray[2] == "string")
      {
         _loc11_ = true;
         _loc6_ = "";
         _loc2_ = 0;
         while(_loc2_ < com.poptropica.models.PopModel(this._model).pathArray[2].length)
         {
            if(com.poptropica.models.PopModel(this._model).pathArray[2].charCodeAt(_loc2_) >= 48 && com.poptropica.models.PopModel(this._model).pathArray[2].charCodeAt(_loc2_) <= 57)
            {
               _loc6_ += com.poptropica.models.PopModel(this._model).pathArray[2].charAt(_loc2_);
            }
            else
            {
               _loc2_ = com.poptropica.models.PopModel(this._model).pathArray[2].length;
            }
            _loc2_ = _loc2_ + 1;
         }
         com.poptropica.util.Debug.trace("DailyPopComicsHomeView::Need to auto open comic with ID " + _loc6_);
      }
      _loc2_ = 0;
      var _loc5_;
      var _loc4_;
      var _loc3_;
      var _loc9_;
      var _loc8_;
      while(_loc2_ < pData.length)
      {
         _loc5_ = com.poptropica.models.vo.dailyPopVO.ComicVO(pData[_loc2_]);
         _loc4_ = new com.poptropica.views.dailypop.elements.Slot();
         _loc3_ = this._slotHolder_mc.attachMovie("LibDailyPopSlotMC","slotMC_" + _loc2_,this._slotHolder_mc.getNextHighestDepth());
         _loc9_ = Math.floor(_loc2_ / _loc7_);
         _loc8_ = _loc2_ >= _loc7_ ? _loc2_ % _loc7_ : _loc2_;
         _loc4_.onSlotPressCallBackFunction = com.poptropica.util.EventDelegate.create(this,this.onSlotPress);
         _loc4_.setSlotMC(_loc3_);
         _loc4_.slotData = _loc5_;
         _loc3_._x = _loc14_ + _loc9_ * _loc15_;
         _loc3_._y = _loc13_ + _loc8_ * (_loc3_._height + _loc16_);
         this._arrayOfSlots.push(_loc4_);
         if(_loc11_ && _loc5_.id == _loc6_)
         {
            com.poptropica.util.Debug.trace("DailyPopComicsHomeView::Found comic with ID " + _loc6_);
            _loc12_ = _loc5_;
         }
         _loc2_ = _loc2_ + 1;
      }
      this._slotHolder_mc.setMask(this._slot_mask_mc);
      var _loc17_;
      var _loc18_;
      if(_loc11_ && _loc12_)
      {
         com.poptropica.util.Debug.trace("DailyPopComicsHomeView::Opening comic with ID " + _loc6_);
         _loc17_ = com.poptropica.models.PopModel(this._model).poptropica_user.login;
         _loc18_ = com.poptropica.models.PopModel(this._model).db_id;
         com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_LOADING);
         com.poptropica.controllers.PopController(this._controller).initComicViewerVoData(_loc12_.id,_loc17_,_loc18_,_loc12_.title);
         this.cleanUpComicsIndex();
      }
      else if(_loc11_)
      {
         com.poptropica.util.Debug.trace("DailyPopComicsHomeView::Failed to find comic supplied: " + _loc6_);
      }
   }
   function onSlotPress(pData)
   {
      var _loc2_ = com.poptropica.models.vo.dailyPopVO.ComicVO(pData);
      var _loc3_ = com.poptropica.models.PopModel(this._model).poptropica_user.login;
      var _loc4_ = com.poptropica.models.PopModel(this._model).db_id;
      com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_LOADING);
      com.poptropica.controllers.PopController(this._controller).initComicViewerVoData(_loc2_.id,_loc3_,_loc4_,_loc2_.title);
      this.cleanUpComicsIndex();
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
