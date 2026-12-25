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
   var _onMain = false;
   var _PLAYWIRE = true;
   var BRANDING_TIMER_DURATION = 900;
   var BRANDING_INCREMENT = 5;
   function AdWrapperView(m, c, target, depth, x, y)
   {
      super(m,c);
      if(this._PLAYWIRE)
      {
         return;
      }
      com.poptropica.util.Debug.trace("AdWrapperView::() init:",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._target = target;
      this._content_mc = this._target.createEmptyMovieClip("ads_mc",depth);
      this._content_mc.tabChildren = false;
      this._ad_left = new com.poptropica.components.Advertisement(this._content_mc,1,-1,100);
      this._ad_right = new com.poptropica.components.Advertisement(this._content_mc,2,972,100);
      var _loc3_ = com.poptropica.models.PopModelConst.gameplayMC._gameplayView.getWrapperSection();
      if(_loc3_ != "gameplay" && _loc3_ != "")
      {
         this._onMain = false;
      }
      else
      {
         this._onMain = com.poptropica.models.PopModel.getInstance().roomName == "Main Street";
      }
   }
   function onAdOver()
   {
      if(this._PLAYWIRE)
      {
         return undefined;
      }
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
      if(this._PLAYWIRE)
      {
         return undefined;
      }
      com.poptropica.util.Debug.trace("onAdOut::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._rolloverActive = false;
      this._clickReady = false;
      _global.clearTimeout(this._clickTimer);
      this._clickTimer = null;
      com.poptropica.controllers.PopController(this._controller).setPointerDisplay("arrow");
   }
   function onAdClick(pAdEvent)
   {
      if(this._PLAYWIRE)
      {
         return undefined;
      }
      com.poptropica.util.Debug.trace("onAdClick::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc3_ = this._target.gameplay_container_mc;
      var _loc4_;
      var _loc2_;
      var _loc5_;
      if(this._clickReady)
      {
         if(pAdEvent.target == this._ad_left)
         {
            _loc4_ = "Left";
         }
         else
         {
            _loc4_ = "Right";
         }
         com.poptropica.controllers.PopController(this._controller).track(this._ad_data.campaign_name,"ClickToSponsor","Wrapper",_loc4_,true);
         if(this._onMain == false && this._ad_data.campaign_name.toLowerCase().indexOf("branded") != -1)
         {
            this.interactWithCampaign(this._ad_data.campaign_name);
         }
         if(this._ad_data.click_through_URL.indexOf("&var") == -1)
         {
            _loc2_ = this._ad_data.click_through_URL;
            if(_loc2_.indexOf("[RANDOM]") != -1)
            {
               _loc2_ = _loc2_.split("[RANDOM]").join(String(Math.round(Math.random() * 1000000000)));
            }
         }
         else
         {
            _loc5_ = this.parseClickUrls(this._ad_data.click_through_URL);
            if(pAdEvent.target == this._ad_left)
            {
               _loc2_ = _loc5_[0];
            }
            else
            {
               _loc2_ = _loc5_[1];
            }
         }
         if(com.poptropica.models.PopModelConst.section == "gameplay" && !flash.external.ExternalInterface.call("checkPepperFlash"))
         {
            if(!this._target.camera.scene.red5)
            {
               if(_loc3_.popupClip && _loc3_.popupClip.pausedGame != true)
               {
                  trace("wrapper click pause popup");
                  _loc3_.btnPause.onRelease();
                  _loc3_.mcUnpauseLayer._visible = true;
               }
               else if(!this._target.camera.scene.pausedGame && this._target.avatar.getInitScene(this._target.island) != this._target.desc)
               {
                  trace("wrapper click pause game scene");
                  _loc3_.btnPause.onRelease();
               }
            }
         }
         com.poptropica.controllers.PopController(this._controller).link(_loc2_);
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
      if(this._PLAYWIRE)
      {
         return undefined;
      }
      if(this._ad_data == null)
      {
         return undefined;
      }
      var _loc5_ = com.poptropica.models.PopModelConst.gameplayMC._gameplayView.getWrapperSection();
      if(this._ad_data.campaign_name.indexOf("StarWarsRealms") != -1 && (com.poptropica.models.PopModelConst.gameplayMC.desc != "RedirectToRegistration" || _loc5_ != "" && _loc5_ != "gameplay"))
      {
         this._content_mc._visible = false;
         return undefined;
      }
      com.poptropica.util.Debug.trace("onAdLoaded::()",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._ad_loaded_cntr = this._ad_loaded_cntr + 1;
      com.poptropica.util.Debug.trace("AdWrapperView::onAdLoaded() : counter is " + this._ad_loaded_cntr,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      if(this._ad_data.campaign_file1 == "images/" || this._ad_data.campaign_file2 == "images/")
      {
         this._ad_loaded_cntr = this._ad_loaded_cntr + 1;
      }
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(this._ad_loaded_cntr == 2)
      {
         trace("wrapper loaded on section: " + com.poptropica.models.PopModelConst.section);
         this._content_mc._visible = true;
         _loc4_ = "offMain";
         if(this._onMain)
         {
            _loc4_ = "onMain";
         }
         com.poptropica.controllers.PopController(this._controller).track(this._ad_data.campaign_name,"AdImpression","Wrapper",_loc4_,true);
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
      if(this._PLAYWIRE)
      {
         return undefined;
      }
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
            if(this._target.expiredWrapper == true)
            {
               this._content_mc._visible = false;
               this._ad_data = null;
               return undefined;
            }
            if(this._onMain == false && this.checkBranding(_loc2_.campaign_name))
            {
               this._content_mc._visible = false;
               this._ad_data = null;
               return undefined;
            }
            this._ad_loaded_cntr = 0;
            this._ad_left.loadAd(_loc2_.campaign_file1);
            if(!this._ad_left.hasListeners)
            {
               this._ad_left.hasListeners = true;
               this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_CLICK,com.poptropica.util.EventDelegate.create(this,this.onAdClick));
               this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_OVER,com.poptropica.util.EventDelegate.create(this,this.onAdOver));
               this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_OUT,com.poptropica.util.EventDelegate.create(this,this.onAdOut));
               this._ad_left.addEventListener(com.poptropica.components.Advertisement.AD_LOADED,com.poptropica.util.EventDelegate.create(this,this.onAdLoaded));
            }
            this._ad_right.loadAd(_loc2_.campaign_file2);
            if(!this._ad_right.hasListeners)
            {
               this._ad_right.hasListeners = true;
               this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_CLICK,com.poptropica.util.EventDelegate.create(this,this.onAdClick));
               this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_OVER,com.poptropica.util.EventDelegate.create(this,this.onAdOver));
               this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_OUT,com.poptropica.util.EventDelegate.create(this,this.onAdOut));
               this._ad_right.addEventListener(com.poptropica.components.Advertisement.AD_LOADED,com.poptropica.util.EventDelegate.create(this,this.onAdLoaded));
            }
            this._ad_data = _loc2_;
            com.poptropica.util.Debug.trace("AdWrapperView::update() : Wrapper has been setup");
         }
         else
         {
            com.poptropica.util.Debug.trace("AdWrapperView::update() : Wrapper has no data, will be ignored");
            this._content_mc._visible = false;
            this._ad_data = null;
         }
      }
   }
   function checkBranding(campaignName)
   {
      var _loc6_ = SharedObject.getLocal("CampaignTimers","/");
      var _loc4_ = false;
      var _loc8_ = false;
      var _loc9_;
      var _loc7_;
      var _loc3_;
      var _loc2_;
      if(_loc6_.data.timers)
      {
         _loc9_ = new Date();
         _loc7_ = new Date(_loc9_.getFullYear(),_loc9_.getMonth(),_loc9_.getDate(),0,0,0,0);
         _loc3_ = _loc6_.data.timers.length - 1;
         while(_loc3_ != -1)
         {
            _loc2_ = _loc6_.data.timers[_loc3_];
            if(_loc2_.campaign_name == campaignName)
            {
               if(_loc7_.getTime() > _loc2_.startTime)
               {
                  trace("Branding check: reset for new day for " + campaignName);
                  _loc6_.data.timers.splice(_loc3_,1);
                  _loc4_ = true;
               }
               else if(_loc2_.remainingTime <= 0)
               {
                  trace("Branding check: timer has expired so remove branded wrapper " + campaignName);
                  _loc8_ = true;
                  if(_loc2_.active)
                  {
                     _loc2_.active = false;
                     _loc4_ = true;
                  }
               }
               else
               {
                  trace("Branding check: timer is still active for " + campaignName);
                  trace("Branding: remaining time for " + campaignName + ": " + _loc2_.remainingTime);
                  this.startBrandingTimer();
                  if(!_loc2_.active)
                  {
                     _loc2_.active = true;
                     _loc4_ = true;
                  }
               }
            }
            else if(_loc7_.getTime() > _loc2_.startTime)
            {
               trace("Branding check: reset for new day for " + _loc2_.campaign_name);
               _loc6_.data.timers.splice(_loc3_,1);
               _loc4_ = true;
            }
            else if(_loc2_.active)
            {
               trace("Branding check: turn off timer for " + _loc2_.campaign_name);
               _loc2_.active = false;
               _loc4_ = true;
            }
            _loc3_ = _loc3_ - 1;
         }
      }
      if(_loc4_)
      {
         _loc6_.flush();
      }
      return _loc8_;
   }
   function interactWithCampaign(campaignName)
   {
      var _loc10_ = new Date();
      var _loc9_ = _loc10_.getTime();
      var _loc4_;
      var _loc8_ = true;
      var _loc7_ = false;
      var _loc5_ = SharedObject.getLocal("CampaignTimers","/");
      var _loc2_;
      var _loc3_;
      if(_loc5_.data.timers)
      {
         _loc2_ = _loc5_.data.timers.length - 1;
         while(_loc2_ != -1)
         {
            _loc3_ = _loc5_.data.timers[_loc2_];
            if(_loc3_.campaign_name == campaignName)
            {
               trace("BrandingTimer init: found existing branding timer for " + campaignName);
               _loc4_ = _loc3_;
               break;
            }
            _loc2_ = _loc2_ - 1;
         }
      }
      else
      {
         _loc5_.data.timers = [];
         _loc7_ = true;
      }
      if(_loc4_ == undefined)
      {
         trace("BrandingTimer init: creating new branding timer for " + campaignName);
         _loc4_ = {};
         _loc4_.campaign_name = campaignName;
         _loc4_.startTime = _loc9_;
         _loc4_.active = true;
         _loc4_.remainingTime = this.BRANDING_TIMER_DURATION;
         _loc5_.data.timers.push(_loc4_);
         _loc7_ = true;
      }
      else
      {
         trace("BrandingTimer init: time left on existing timer " + _loc4_.remainingTime);
         if(_loc4_.remainingTime <= 0)
         {
            trace("BrandingTimer init: expired branding timer for " + campaignName);
            this.removeBranding();
            _loc8_ = false;
            if(_loc4_.active)
            {
               _loc4_.active = false;
               _loc7_ = true;
            }
         }
         else
         {
            trace("BrandingTimer init: ignoring branding timer for " + campaignName);
            if(!_loc4_.active)
            {
               _loc4_.active = true;
               _loc7_ = true;
            }
         }
      }
      if(_loc7_)
      {
         _loc5_.flush();
      }
      if(_loc8_)
      {
         trace("Branding: remaining: " + _loc4_.remainingTime);
         this.startBrandingTimer();
      }
   }
   function startBrandingTimer()
   {
      var _loc3_;
      if(_root.camera.scene.brandingTimerClip == undefined)
      {
         trace("BrandingTimer: start");
         _loc3_ = _root.camera.scene.createEmptyMovieClip("brandingTimerClip",_root.camera.scene.getNextHighestDepth());
         _loc3_.startTime = getTimer();
         _loc3_.onEnterFrame = Delegate.create(this,this.updateBrandingTimer,_loc3_);
      }
   }
   function updateBrandingTimer(clip)
   {
      var _loc7_ = getTimer();
      var _loc5_;
      var _loc6_;
      var _loc4_;
      var _loc3_;
      if(_loc7_ - clip.startTime > this.BRANDING_INCREMENT * 1000)
      {
         clip.startTime = _loc7_;
         _loc5_ = SharedObject.getLocal("CampaignTimers","/");
         _loc6_ = false;
         if(_loc5_.data.timers)
         {
            _loc4_ = _loc5_.data.timers.length - 1;
            while(_loc4_ != -1)
            {
               _loc3_ = _loc5_.data.timers[_loc4_];
               if(_loc3_.active)
               {
                  _loc3_.remainingTime -= this.BRANDING_INCREMENT;
                  trace("Branding: remaining time for " + _loc3_.campaign_name + ": " + _loc3_.remainingTime);
                  if(_loc3_.remainingTime <= 0)
                  {
                     _root.trackCampaign(_loc3_.campaign_name,"RemovedBranding");
                     this.removeBranding();
                     _loc3_.active = false;
                  }
                  _loc6_ = true;
               }
               _loc4_ = _loc4_ - 1;
            }
            if(_loc6_)
            {
               _loc5_.flush();
            }
         }
      }
   }
   function removeBranding()
   {
      this._content_mc._visible = false;
   }
}
