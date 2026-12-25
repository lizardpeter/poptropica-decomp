function itemsLoaded(costumes, cards) /*: 6 5 4 */
{
   var _loc1_ = costumes.concat(cards);
   var _loc3_ = _loc1_.length;
   var _loc2_ = Math.floor(Math.random() * _loc3_);
   cardNum = _loc1_[_loc2_].id;
   cardName = _loc1_[_loc2_].name;
   loader.loadClip("items/item" + cardNum + ".swf", bgVector.anchorCard);
}
stop();
itemLoaded = false;
var loader = new MovieClipLoader();
loader.onLoadInit = function(target_mc)
{
   target_mc._xscale = 37.5;
   target_mc._yscale = 37.5;
   itemLoaded = true;
};
var cardNum;
var cardName = "";
_root.loadStoreItems(this, itemsLoaded);
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes && itemLoaded)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
storeBtn.onRollOver = _root.useArrow;
storeBtn.onRelease = function()
{
   _root.loadStore = true;
   _root.loadStoreCard = true;
   _root.loadStoreCardNum = cardNum;
   _root.trackCampaign("", "StoreEvent", "VendorItemClicked", cardName);
   flash.external.ExternalInterface.call("GATrackEvent", "StoreEvent", "VendorItemClicked", _root.island, cardNum);
   _root.popup("stats.swf", true);
};
