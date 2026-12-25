class com.poptropica.views.dailypop.DailyPopCreatorClipsView extends com.poptropica.mvc.AbstractView
{
   var _backgraund_mc;
   var _content_mc;
   var _controller;
   var _header_tf;
   var _listOfItemsIdsAndRates;
   var _listOfViewedItemsIds;
   var _listSneakPeeksVO;
   var _mcNextBtn;
   var _mcPreviousBtn;
   var _model;
   var _ratingComponent;
   var _rating_mc;
   var _swf_container_mc;
   var _template_bg_mc;
   static var HEADER_TITLE = "Celebrity Clips";
   var _currentSwfIndex = 0;
   function DailyPopCreatorClipsView(m, c, target, depth)
   {
      super(m,c);
      com.poptropica.util.Debug.trace("DailyPopCreatorClipsView::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.make(target,depth);
      m.addObserver(this);
      com.poptropica.controllers.PopController(c).initDailyPopCreatorClipsData();
   }
   function update(o, infoObj)
   {
      com.poptropica.util.Debug.trace("DailyPopCreatorClipsView::update()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc2_;
      var _loc4_;
      switch(infoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.DAILY_POP_CREATOR_CLIPS_ASSETS_LOADED:
            this._listSneakPeeksVO = infoObj._data;
            this.onDataSet();
            com.poptropica.controllers.PopController(this._controller).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.USER_ITEMS_RATING_SET:
            _loc2_ = com.poptropica.models.vo.rating.RatingItemVO(com.poptropica.models.vo.rating.RatingVO(infoObj._data).arrayOfRatings[0]);
            _loc4_ = com.poptropica.models.vo.dailyPopVO.SneakPeeksVO(this._listSneakPeeksVO[this.currentSwfIndex]);
            if(_loc2_.id == _loc4_.id)
            {
               this._listOfItemsIdsAndRates.push(_loc2_);
               this._ratingComponent.currentRating = _loc2_.rating;
            }
         default:
            return;
      }
   }
   function loadCurrentContent(pIndex)
   {
      this.clearXmlTemplateProcessor();
      com.poptropica.util.Debug.trace("______ DailyPopCreatorClipsView::loadCurrentContent()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc3_ = com.poptropica.models.vo.dailyPopVO.SneakPeeksVO(this._listSneakPeeksVO[pIndex]);
      var _loc2_ = new com.poptropica.util.loaders.SwfLoader();
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_COMPLETE,com.poptropica.util.EventDelegate.create(this,this.onContentLoaded));
      _loc2_.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT,com.poptropica.util.EventDelegate.create(this,this.onContentInited));
      _loc2_.load("xmlTemplateProcessor.swf?data=" + _loc3_.xmlPath,this._swf_container_mc);
   }
   function clearXmlTemplateProcessor()
   {
      if(this._swf_container_mc)
      {
         this._swf_container_mc.clear();
         this._swf_container_mc.unloadMovie();
      }
   }
   function onContentInited()
   {
      this._swf_container_mc._x = this._template_bg_mc._x + this._template_bg_mc._width / 2 - 382;
      this._swf_container_mc._y = this._template_bg_mc._y + this._template_bg_mc._height / 2 - 210;
      this._content_mc.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.onXmlTemplateProcessorEnterFrame);
   }
   function onXmlTemplateProcessorEnterFrame()
   {
      var _loc2_ = this._swf_container_mc.getTitle();
      if(_loc2_ && _loc2_ != "Clip Not Loaded")
      {
         delete this._content_mc.onEnterFrame;
         this.trackSneakPeekViewed(_loc2_);
         this.markClipsViewed();
      }
   }
   function markClipsViewed()
   {
      var _loc3_ = com.poptropica.models.vo.dailyPopVO.SneakPeeksVO(this._listSneakPeeksVO[this.currentSwfIndex]);
      var _loc2_ = 0;
      while(_loc2_ < this._listOfViewedItemsIds.length)
      {
         if(this._listOfViewedItemsIds[_loc2_] == _loc3_.id)
         {
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      this._listOfViewedItemsIds.push(_loc3_.id);
      com.poptropica.controllers.PopController(this._controller).markClipsViewed([_loc3_.id]);
   }
   function onContentLoaded(pTarget)
   {
      var _loc2_ = com.poptropica.models.vo.dailyPopVO.SneakPeeksVO(this._listSneakPeeksVO[this.currentSwfIndex]);
      this.createReating();
      var _loc3_ = this.getCachedUserRating(_loc2_.id);
      if(_loc3_)
      {
         this._ratingComponent.currentRating = _loc3_;
      }
      else
      {
         this.getUserRating([_loc2_.id]);
      }
   }
   function createReating()
   {
      if(this._rating_mc)
      {
         this._rating_mc.removeMovieClip();
      }
      this._rating_mc = this._backgraund_mc.createEmptyMovieClip("rating_mc",this._backgraund_mc.getNextHighestDepth());
      this._rating_mc._x = 655;
      this._rating_mc._y = 52;
      this._ratingComponent = new com.poptropica.views.rating.Rating(this._rating_mc);
      this._ratingComponent.isAggregate = true;
      this._ratingComponent.addEventListener(com.poptropica.events.RatingEvent.USER_RATE_ITEM,com.poptropica.util.EventDelegate.create(this,this.onUserRateItem));
   }
   function onUserRateItem(pEvent)
   {
      var _loc2_ = com.poptropica.models.vo.dailyPopVO.SneakPeeksVO(this._listSneakPeeksVO[this.currentSwfIndex]);
      this.rateItem(_loc2_.id,pEvent.rating);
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
   function getCachedUserRating(pId)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._listOfItemsIdsAndRates.length)
      {
         if(this._listOfItemsIdsAndRates[_loc2_].id == pId)
         {
            return this._listOfItemsIdsAndRates[_loc2_].rating;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function make(pTarget, pDepth)
   {
      com.poptropica.util.Debug.trace("DailyPopCreatorClipsView::makeNav()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._content_mc = pTarget.createEmptyMovieClip("dailypop_creator_clips_mc",pDepth);
      this._backgraund_mc = this._content_mc.attachMovie("LibDailyPopSneakPeeksMC","backgraund_mc",1);
      this._swf_container_mc = this._backgraund_mc.mcContainer;
      this._mcPreviousBtn = this._backgraund_mc.mcPreviousBtn;
      this._mcNextBtn = this._backgraund_mc.mcNextBtn;
      this._template_bg_mc = this._backgraund_mc.mcTemplateBg;
      this._header_tf = this._backgraund_mc.tfHeader;
      this._header_tf.text = HEADER_TITLE;
      this._header_tf._visible = false;
      this._template_bg_mc._visible = false;
      this._mcNextBtn._visible = false;
      this._mcPreviousBtn._visible = false;
      this._mcPreviousBtn.onRelease = com.poptropica.util.EventDelegate.create(this,this.onPreviousBtnClick);
      this._mcNextBtn.onRelease = com.poptropica.util.EventDelegate.create(this,this.onNextBtnClick);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._mcNextBtn,2);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._mcPreviousBtn,2);
      this._listOfItemsIdsAndRates = new Array();
      this._listOfViewedItemsIds = new Array();
      this.createReating();
   }
   function trackSneakPeekViewed(pTitle)
   {
      var _loc4_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc1_ = com.poptropica.events.trackEvents.DailypopEvent.CREATOR_CLIP_VIEWED;
      var _loc3_ = pTitle;
      com.poptropica.controllers.PopController.getInstance().track(_loc4_,_loc2_,_loc1_,_loc3_);
   }
   function onDataSet()
   {
      this.currentSwfIndex = 0;
   }
   function onNextBtnClick()
   {
      ++this.currentSwfIndex;
   }
   function onPreviousBtnClick()
   {
      --this.currentSwfIndex;
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("DailyPopCreatorClipsView::clear()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._ratingComponent.destroy();
      this._rating_mc.removeMovieClip();
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._mcNextBtn);
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._mcPreviousBtn);
      this._model.removeObserver(this);
      this.clearXmlTemplateProcessor();
      this._swf_container_mc.removeMovieClip();
      this._backgraund_mc.removeMovieClip();
   }
   function get currentSwfIndex()
   {
      return this._currentSwfIndex;
   }
   function set currentSwfIndex(value)
   {
      if(value < 0 || value > this._listSneakPeeksVO.length - 1)
      {
         return;
      }
      this._currentSwfIndex = value;
      this._mcNextBtn.enabled = true;
      this._mcNextBtn._visible = true;
      this._mcPreviousBtn.enabled = true;
      this._mcPreviousBtn._visible = true;
      if(value >= this._listSneakPeeksVO.length - 1)
      {
         this._mcNextBtn.gotoAndStop(1);
         this._mcNextBtn.enabled = false;
         this._mcNextBtn._visible = false;
      }
      if(value == 0)
      {
         this._mcPreviousBtn.gotoAndStop(1);
         this._mcPreviousBtn.enabled = false;
         this._mcPreviousBtn._visible = false;
      }
      this._ratingComponent.sendLastRating();
      this.loadCurrentContent(value);
   }
}
