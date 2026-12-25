class com.poptropica.views.dailypop.elements.Slot
{
   var _conteiner_mc;
   var _onSlotPressCallBackFunction;
   var _slotData;
   var _slot_mc;
   var _swfLoader;
   function Slot()
   {
   }
   function setSlotMC(pSlotMC)
   {
      this._slot_mc = pSlotMC;
      this._conteiner_mc = this._slot_mc.conteiner_mc;
   }
   function clear()
   {
      com.poptropica.util.CursorViewChanger.getInstance().removeElement(this._conteiner_mc);
      this._conteiner_mc.unloadMovie();
      delete this._conteiner_mc.onPress;
      delete this._swfLoader;
      this._slot_mc.removeMovieClip();
   }
   function get slotData()
   {
      return this._slotData;
   }
   function set slotData(pValue)
   {
      this._slotData = pValue;
      this.loadImg(pValue.thumbPath);
   }
   function set onSlotPressCallBackFunction(value)
   {
      this._onSlotPressCallBackFunction = value;
   }
   function loadImg(pUrl)
   {
      pUrl;
      this._swfLoader = new com.poptropica.util.loaders.SwfLoader();
      this._swfLoader.addEventListener(com.poptropica.events.LoaderEvent.LOAD_COMPLETE,com.poptropica.util.EventDelegate.create(this,this.onImageloadComplete));
      this._swfLoader.load(pUrl,this._conteiner_mc);
   }
   function onImageloadComplete(pTarger, pHttpStatus)
   {
      this._slot_mc.gotoAndStop(1);
      this._slot_mc.onPress = com.poptropica.util.EventDelegate.create(this,this.onSlotPress);
      com.poptropica.util.CursorViewChanger.getInstance().addElement(this._slot_mc,2);
      this._slot_mc.loader_mc._visible = false;
   }
   function onSlotPress()
   {
      this._onSlotPressCallBackFunction(this.slotData);
   }
}
