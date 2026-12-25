stop();
_root.useArrow();
scene = _root.camera.scene;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      gotoAndStop(scene.bookLabel);
      delete this.onEnterFrame;
   }
};
btnBuy.onRelease = function()
{
   _root.trackCampaign(scene.campaignName, "ClickToSponsor", scene.bookName);
   getURL(scene.urlLink, "_blank");
   _root.closePopup();
};
btnClose.onRelease = function()
{
   _root.closePopup();
};
