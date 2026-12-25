stop();
_root.pointer.gotoAndStop("arrow");
gCampaignName = "WoodlandPromo";
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
