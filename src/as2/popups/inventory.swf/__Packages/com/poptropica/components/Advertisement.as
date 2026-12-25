class com.poptropica.components.Advertisement
{
   static var AD_CLICK = "ad click";
   static var AD_OVER = "ad over";
   static var AD_OUT = "ad out";
   static var AD_LOADED = "ad loaded";
   var hasListeners = false;
   function Advertisement(pTarget, pDepth, pX, pY) /*: 6 5 2 4 3 */
   {
      com.poptropica.util.Debug.trace("Advertisement::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      mx.events.EventDispatcher.initialize(this);
      this.create(pTarget, pDepth, pX, pY);
   }
   function create(pTarget, pDepth, pX, pY) /*: 6 5 2 4 3 */
   {
      this._mc = pTarget.createEmptyMovieClip("_ad" + pDepth, pDepth);
      this._mc._x = pX;
      this._mc._y = pY;
   }
   function loadAd(pAdPath) /*: 7 6 */
   {
      com.poptropica.util.Debug.trace("Advertisement::loadAd()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._adPath = pAdPath;
      var me = this;
      var _loc3_ = new MovieClipLoader();
      var _loc2_ = new Object();
      _loc2_.onLoadInit = function() /*: 3 */
      {
         me.setUpInteractivity();
         me.dispatchEvent({type: com.poptropica.components.Advertisement.AD_LOADED, target: me});
      };
      _loc2_.onLoadError = function(target, errorCode, htmlCode)
      {
         com.poptropica.util.Debug.trace("Advertisement::loadAd()  onLoadError  errorCode=" + errorCode, com.poptropica.util.Debug.WARNING);
      };
      _loc3_.addListener(_loc2_);
      _loc3_.loadClip(this._adPath, this._mc);
   }
   function setUpInteractivity()
   {
      com.poptropica.util.Debug.trace("Advertisement:: setUpInteractivity()");
      this._mc.onRollOver = this._mc.onDragOver = com.poptropica.util.EventDelegate.create(this, this.onOverAction);
      this._mc.onRollOut = this._mc.onDragOut = com.poptropica.util.EventDelegate.create(this, this.onOutAction);
      this._mc.onPress = com.poptropica.util.EventDelegate.create(this, this.onPressAction);
   }
   function onPressAction() /*: 4 */
   {
      com.poptropica.util.Debug.trace("Advertisement:: onPressAction()");
      this.dispatchEvent({type: com.poptropica.components.Advertisement.AD_CLICK, target: this});
   }
   function onOutAction() /*: 4 */
   {
      this.dispatchEvent({type: com.poptropica.components.Advertisement.AD_OUT, target: this});
   }
   function onOverAction() /*: 4 */
   {
      this.dispatchEvent({type: com.poptropica.components.Advertisement.AD_OVER, target: this});
   }
   function get mc()
   {
      return this._mc;
   }
   function get data()
   {
      return this._data;
   }
   function set data(value)
   {
      this._data = value;
   }
   function addEventListener()
   {
   }
   function removeEventListener()
   {
   }
   function dispatchEvent()
   {
   }
}
