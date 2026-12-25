class com.poptropica.views.AdVendorCartView extends com.poptropica.mvc.AbstractView
{
   var _updateOnce = true;
   function AdVendorCartView(m, c, target) /*: 6 5 3 4 */
   {
      super(m, c);
      com.poptropica.util.Debug.trace("AdVendorCartView::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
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
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.VENDORCART_AD_RETRIEVED:
            if(this._updateOnce)
            {
               this._updateOnce = false;
               _loc2_ = <com.poptropica.models.vo.AdvertisementVO>(pInfoObj._data);
               _loc3_ = com.poptropica.models.PopModelConst.__get__gameplayMC().camera.scene;
               com.poptropica.util.Debug.trace("AdVendorCartView info.campaign_name=" + _loc2_.__get__campaign_name() + " type : " + pInfoObj._type + " gameplay : " + com.poptropica.models.PopModelConst.__get__gameplayMC() + " scene :: " + _loc3_, com.poptropica.util.Debug.VERBOSE_MESSAGE);
               if(!utils.Utils.isNull(_loc2_.__get__campaign_name()) && _loc3_.vendorCartHolder._visible)
               {
                  if(_loc2_.__get__campaign_file1().indexOf("ads/") == -1)
                  {
                     _loc2_.__set__campaign_file1("ads/" + _loc2_.__get__campaign_file1());
                  }
                  com.poptropica.util.Debug.trace("AdVendorCartView::update() " + com.poptropica.models.PopModelConst.__get__gameplayMC() + " type : " + pInfoObj._type, com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdVendorCartView info.click_through_URL=" + _loc2_.__get__click_through_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdVendorCartView info.impression_URL=" + _loc2_.__get__impression_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdVendorCartView info.campaign_file1=" + _loc2_.__get__campaign_file1(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdVendorCartView info.campaign_file2=" + _loc2_.__get__campaign_file2(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  if(_loc2_.__get__campaign_name().indexOf("IslandBooth") != -1)
                  {
                     _loc3_.vendorCartHolder._x += 150;
                     _loc3_.vendorCartHolder._y += 400;
                  }
                  this._loader.loadClip(_loc2_.__get__campaign_file1(), _loc3_.vendorCartHolder);
               }
               else
               {
                  _loc3_.vendorCartHolder._visible = false;
                  this.loadError();
               }
               this._ad_data = _loc2_;
            }
            break;
      }
   }
   function loaded(clip) /*: 3 0 */
   {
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
