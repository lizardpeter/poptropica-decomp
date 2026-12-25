stop();
_root.pointer.gotoAndStop("arrow");
gCampaignName = "MoonPromo";
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
