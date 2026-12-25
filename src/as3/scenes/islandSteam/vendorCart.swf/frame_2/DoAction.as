function mkBitmap()
{
   var _loc1_ = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
   bg.attachBitmap(_loc1_, bg.getNextHighestDepth());
   _loc1_.draw(bgVector);
   bgVector._visible = false;
}
bg._x = bgVector._x;
bg._y = bgVector._y;
wait = 0;
this.onEnterFrame = function()
{
   if(bgVector.anchorCard.card.outfit == null || bgVector.anchorCard.card.outfit.model.loadingFinished && !bgVector.anchorCard.card.waitForBitmap && bgVector.anchorCard.card.outfit.model.avatar.partsLoading <= 0)
   {
      wait++;
      if(wait > 1)
      {
         delete this.onEnterFrame;
         mkBitmap();
         bgVector.anchorCard.unloadMovie();
      }
   }
};
_root.doCampaigns();
_root.trackCampaign("", "StoreEvent", "SawVendorCart", _root.island);
