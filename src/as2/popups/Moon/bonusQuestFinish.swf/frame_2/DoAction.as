_root.trackCampaign(gCampaignName, "Won", "Bonus Quest");
imageScroll.startX = imageScroll._x;
imageScroll.onEnterFrame = function()
{
   this._x += -5;
   if(this._x < this.startX - (this._width - 472))
   {
      this._x = this.startX;
   }
};
