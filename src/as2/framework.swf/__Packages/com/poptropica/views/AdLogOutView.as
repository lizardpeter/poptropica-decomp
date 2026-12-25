class com.poptropica.views.AdLogOutView extends com.poptropica.mvc.AbstractView
{
   var DEFAULT_AD = "ads/AdLogout_Default.swf";
   function AdLogOutView(m, c, target) /*: 6 5 3 4 */
   {
      super(m, c);
      com.poptropica.util.Debug.trace("AdLogOutView::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._target = target;
   }
   function update(o, pInfoObj)
   {
      var _loc3_ = com.poptropica.models.PopModelConst.__get__gameplayMC().popupClip2.adContainer;
      com.poptropica.util.Debug.trace("AdLogOutView::update()" + pInfoObj._type + " container : " + _loc3_ + " : " + com.poptropica.models.PopModelConst.__get__gameplayMC().popupClip2, com.poptropica.util.Debug.VERBOSE_MESSAGE);
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.LOGOUT_AD_RETRIEVED:
            _loc2_ = <com.poptropica.models.vo.AdvertisementVO>(pInfoObj._data);
            com.poptropica.util.Debug.trace("info.campaign_name=" + _loc2_.__get__campaign_name(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.click_through_URL=" + _loc2_.__get__click_through_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.impression_URL=" + _loc2_.__get__impression_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.campaign_file1=" + _loc2_.__get__campaign_file1(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.campaign_file2=" + _loc2_.__get__campaign_file2(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            _loc4_ = new MovieClipLoader();
            _loc5_ = new Object();
            _loc5_.onLoadInit = Delegate.create(this, this.adLoaded);
            _loc4_.addListener(_loc5_);
            if(!utils.Utils.isNull(_loc2_.__get__campaign_file1()))
            {
               _loc4_.loadClip(_loc2_.__get__campaign_file1(), _loc3_);
            }
            else
            {
               _loc4_.loadClip(this.DEFAULT_AD, _loc3_);
            }
            this._ad_data = _loc2_;
            break;
      }
   }
   function adLoaded(target)
   {
      target._visible = false;
      if(target._url != null && target._url.indexOf(".swf") != -1)
      {
         trace("AdLogOutView:: Don't shift swf logout ad: " + target._url);
         target._x = 215;
         target._y = 215;
      }
      else
      {
         trace("AdLogOutView:: Shift jpeg logout ad: " + target._url);
         target._x = 215 - target._width * 0.5;
         target._y = 215 - target._height * 0.5;
      }
      target._visible = true;
      if(!utils.Utils.isNull(this._ad_data.__get__click_through_URL()))
      {
         target.onRelease = Delegate.create(this, this.adClicked);
      }
   }
   function adClicked()
   {
      getURL(this._ad_data.__get__click_through_URL(), "_blank");
   }
}
