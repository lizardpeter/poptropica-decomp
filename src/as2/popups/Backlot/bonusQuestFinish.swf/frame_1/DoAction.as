stop();
_root.pointer.gotoAndStop("arrow");
gCampaignName = "BacklotPromo";
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
