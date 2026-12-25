onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete onEnterFrame;
      char.avatar.setLook(_parent.char5.avatar.getLook().split(","));
      char.avatar.setParts();
      char.avatar.head.eyes.pupils.gotoAndStop(2);
      char.filters = savedFilters;
      char.blendMode = "multiply";
      this.cacheAsBitmap = true;
   }
};
