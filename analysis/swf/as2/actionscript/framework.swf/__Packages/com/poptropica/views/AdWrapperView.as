class com.poptropica.views.AdWrapperView extends com.poptropica.mvc.AbstractView
{
   var _ad_data;
   var _ad_left;
   var _ad_right;
   var _content_mc;
   var _controller;
   var _target;
   var _ad_loaded_cntr = 0;
   var _rolloverActive = false;
   var _clickReady = false;
   var _clickTimer = null;
   var _clickWait = 250;
   function AdWrapperView(m, c, target, depth, x, y)
   {
      super(m,c);
      com.poptropica.util.Debug.trace("AdWrapperView::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._target = target;
      this._content_mc = this._target.createEmptyMovieClip("ads_mc",depth);
      this._content_mc.tabChildren = false;
      this._ad_left = new com.poptropica.components.Advertisement(this._content_mc,1,0,100);
      this._ad_right = new com.poptropica.components.Advertisement(this._content_mc,2,845,100);
   }
   function onAdOver()
   {
      com.poptropica.util.Debug.trace("onAdOver::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._rolloverActive = true;
      if(this._clickTimer == null)
      {
         this._clickTimer = _global.setTimeout(Delegate.create(this,this.clickReady),this._clickWait);
      }
      com.poptropica.controllers.PopController(this._controller).setPointerDisplay("arrow");
   }
   function onAdOut()
   {
      com.poptropica.util.Debug.trace("onAdOut::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._rolloverActive = false;
      this._clickReady = false;
      _global.clearTimeout(this._clickTimer);
      this._clickTimer = null;
      com.poptropica.controllers.PopController(this._controller).setPointerDisplay("arrow");
   }
   function onAdClick(pAdEvent)
   {
      com.poptropica.util.Debug.trace("onAdClick::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc3_;
      var _loc4_;
      if(this._clickReady)
      {
         if(pAdEvent.target == this._ad_left)
         {
            _loc3_ = "Left";
         }
         else
         {
            _loc3_ = "Right";
         }
         com.poptropica.controllers.PopController(this._controller).track(this._ad_data.campaign_name,"ClickToSponsor","Wrapper",_loc3_,true);
         if(this._ad_data.click_through_URL.indexOf("&var") == -1)
         {
            com.poptropica.controllers.PopController(this._controller).link(this._ad_data.click_through_URL);
         }
         else
         {
            _loc4_ = this.parseClickUrls(this._ad_data.click_through_URL);
            if(pAdEvent.target == this._ad_left)
            {
               com.poptropica.controllers.PopController(this._controller).link(_loc4_[0]);
            }
            else
            {
               com.poptropica.controllers.PopController(this._controller).link(_loc4_[1]);
            }
         }
      }
      var _loc2_;
      if(com.poptropica.models.PopModelConst.section == "gameplay")
      {
         _loc2_ = this._target.gameplay_container_mc;
         if(!this._target.camera.scene.red5)
         {
            if(_loc2_.popupClip && _loc2_.popupClip.pausedGame != true)
            {
               trace("wrapper click pause popup");
               _loc2_.btnPause.onRelease();
               _loc2_.mcUnpauseLayer._visible = true;
            }
            else if(!this._target.camera.scene.pausedGame && this._target.avatar.getInitScene(this._target.island) != this._target.desc)
            {
               trace("wrapper click pause game scene");
               _loc2_.btnPause.onRelease();
            }
         }
      }
   }
   function clickReady()
   {
      if(this._rolloverActive && this._clickTimer != null)
      {
         this._clickReady = true;
         com.poptropica.controllers.PopController(this._controller).setPointerDisplay("click");
      }
      this._clickTimer = null;
   }
   function parseClickUrls(pBaseUrl)
   {
      com.poptropica.util.Debug.trace("AdWrapperView::parseClickUrls()  pBaseUrl=" + pBaseUrl,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc9_ = new Array();
      if(pBaseUrl == null || pBaseUrl == undefined || pBaseUrl == "undefined")
      {
         _loc9_.push("");
         return _loc9_;
      }
      var _loc8_ = pBaseUrl.split("&var").length;
      var _loc1_ = 1;
      var _loc4_;
      var _loc6_;
      var _loc3_;
      var _loc5_;
      var _loc7_;
      while(_loc1_ <= _loc8_)
      {
         _loc4_ = "var" + _loc1_ + "=";
         _loc6_ = "&var" + (_loc1_ + 1) + "=";
         _loc3_ = pBaseUrl.length;
         _loc5_ = pBaseUrl.indexOf(_loc4_);
         if(_loc1_ != _loc8_)
         {
            _loc3_ = pBaseUrl.indexOf(_loc6_);
         }
         _loc7_ = pBaseUrl.substring(_loc5_ + _loc4_.length,_loc3_);
         _loc9_.push(_loc7_);
         _loc1_ = _loc1_ + 1;
      }
      return _loc9_;
   }
   function onAdLoaded(e)
   {
      com.poptropica.util.Debug.trace("onAdLoaded::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._ad_loaded_cntr = this._ad_loaded_cntr + 1;
      com.poptropica.util.Debug.trace("AdWrapperView::onAdLoaded() : counter is " + this._ad_loaded_cntr,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc3_;
      var _loc2_;
      if(this._ad_loaded_cntr == 2)
      {
         com.poptropica.controllers.PopController(this._controller).track(this._ad_data.campaign_name,"Impression","Wrapper",undefined,true);
         if(!utils.Utils.isNull(this._ad_data.impression_URL))
         {
            if(this._ad_data.impression_URL.indexOf("&var") == -1)
            {
               com.poptropica.util.Debug.trace("AdWrapperView:: Sending tracking pixel : " + this._ad_data.impression_URL,com.poptropica.util.Debug.VERBOSE_MESSAGE);
               com.poptropica.controllers.PopController(this._controller).loadTrackingPixel(this._ad_data.impression_URL);
            }
            else
            {
               _loc3_ = this.parseClickUrls(this._ad_data.impression_URL);
               _loc2_ = 0;
               while(_loc2_ < _loc3_.length)
               {
                  if(_loc3_[_loc2_].indexOf("[RANDOM]") > 0)
                  {
                     _loc3_[_loc2_] = utils.Utils.stringReplace(_loc3_[_loc2_],"[RANDOM]",String(random(10000)));
                  }
                  _loc2_ = _loc2_ + 1;
               }
               com.poptropica.util.Debug.trace("AdWrapperView:: Sending tracking pixels : " + _loc3_[0] + ", " + _loc3_[1],com.poptropica.util.Debug.VERBOSE_MESSAGE);
               getURL("javascript: loadTrackingPixels(\'" + _loc3_[0] + "\', \'" + _loc3_[1] + "\')","");
            }
         }
      }
   }
   function get content_mc()
   {
      return this._content_mc;
   }
   function update(o, pInfoObj)
   {
      com.poptropica.util.Debug.trace("AdWrapperView::update() : " + pInfoObj._type,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc0_;
      var _loc2_;
      if((_loc0_ = pInfoObj._type) === com.poptropica.models.PopUpdateNotificationTypes.WRAPPER_AD_RETRIEVED)
      {
         _loc2_ = com.poptropica.models.vo.AdvertisementVO(pInfoObj._data);
         com.poptropica.util.Debug.trace("info.campaign_name=" + _loc2_.campaign_name,com.poptropica.util.Debug.VERBOSE_MESSAGE);
         com.poptropica.util.Debug.trace("info.click_through_URL=" + _loc2_.click_through_URL,com.poptropica.util.Debug.VERBOSE_MESSAGE);
         com.poptropica.util.Debug.trace("info.impression_URL=" + _loc2_.impression_URL,com.poptropica.util.Debug.VERBOSE_MESSAGE);
         com.poptropica.util.Debug.trace("info.campaign_file1=" + _loc2_.campaign_file1,com.poptropica.util.Debug.VERBOSE_MESSAGE);
         com.poptropica.util.Debug.trace("info.campaign_file2=" + _loc2_.campaign_file2,com.poptropica.util.Debug.VERBOSE_MESSAGE);
         if(!utils.Utils.isNull(_loc2_.campaign_name))
         {
            this._ad_left.loadAd(_loc2_.campaign_file1);
            this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_CLICK,com.poptropica.util.EventDelegate.create(this,this.onAdClick));
            this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_OVER,com.poptropica.util.EventDelegate.create(this,this.onAdOver));
            this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_OUT,com.poptropica.util.EventDelegate.create(this,this.onAdOut));
            this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_LOADED,com.poptropica.util.EventDelegate.create(this,this.onAdLoaded));
            this._ad_right.loadAd(_loc2_.campaign_file2,this.onAdClick);
            this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_CLICK,com.poptropica.util.EventDelegate.create(this,this.onAdClick));
            this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_OVER,com.poptropica.util.EventDelegate.create(this,this.onAdOver));
            this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_OUT,com.poptropica.util.EventDelegate.create(this,this.onAdOut));
            this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_LOADED,com.poptropica.util.EventDelegate.create(this,this.onAdLoaded));
            this._ad_data = _loc2_;
            com.poptropica.util.Debug.trace("AdWrapperView::update() : Wrapper has been setup");
         }
         else
         {
            com.poptropica.util.Debug.trace("AdWrapperView::update() : Wrapper has no data, will be ignored");
         }
      }
   }
}
