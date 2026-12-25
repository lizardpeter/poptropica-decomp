class com.poptropica.views.AdBillboardView extends com.poptropica.mvc.AbstractView
{
   function AdBillboardView(m, c, target) /*: 6 5 3 4 */
   {
      super(m, c);
      com.poptropica.util.Debug.trace("AdBillboardView::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._target = target;
      this._loader = new MovieClipLoader();
      this._loaderListener = new Object();
      this._loaderListener.onLoadInit = Delegate.create(this, this.loaded);
      this._loaderListener.onLoadError = Delegate.create(this, this.loadError);
      this._loader.addListener(this._loaderListener);
      this._dispatcher = new com.poptropica.controllers.commands.CommandDispatcher();
   }
   function update(o, pInfoObj)
   {
      com.poptropica.util.Debug.trace("AdBillboardView::update() : " + pInfoObj._type, com.poptropica.util.Debug.VERBOSE_MESSAGE);
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.BILLBOARD_AD_RETRIEVED:
            _loc2_ = <com.poptropica.models.vo.AdvertisementVO>(pInfoObj._data);
            _loc3_ = com.poptropica.models.PopModelConst.__get__gameplayMC().camera.scene;
            com.poptropica.util.Debug.trace("info.campaign_name=" + _loc2_.__get__campaign_name(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.click_through_URL=" + _loc2_.__get__click_through_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.impression_URL=" + _loc2_.__get__impression_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.campaign_file1=" + _loc2_.__get__campaign_file1(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            com.poptropica.util.Debug.trace("info.campaign_file2=" + _loc2_.__get__campaign_file2(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
            if(!utils.Utils.isNull(_loc2_.__get__campaign_name()) && _loc3_.ad && _loc3_.adArea._visible)
            {
               this._loader.loadClip(_loc2_.__get__campaign_file1(), _loc3_.adArea);
            }
            else
            {
               _loc3_.adArea._visible = false;
               this.loadError();
            }
            this._ad_data = _loc2_;
            break;
      }
   }
   function loaded(clip) /*: 3 0 */
   {
      if(!utils.Utils.isNull(this._ad_data.__get__impression_URL()))
      {
         com.poptropica.util.Debug.trace("AdBillboardView:: Sending tracking pixel : " + this._ad_data.__get__impression_URL(), com.poptropica.util.Debug.WARNING);
         <com.poptropica.controllers.PopController>(this._controller).loadTrackingPixel(this._ad_data.__get__impression_URL());
      }
      this._dispatcher.dispatchEvent({type: "Loaded"});
   }
   function loadError(clip) /*: 3 0 */
   {
      this._dispatcher.dispatchEvent({type: "LoadError"});
   }
   function get dispatcher()
   {
      return this._dispatcher;
   }
}
