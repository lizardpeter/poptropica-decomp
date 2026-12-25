savedFilters = char.filters;
char.loadMovie("char.swf");
char._alpha = 0;
onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete onEnterFrame;
      char.createBackPlayer();
      char.avatar.setParts();
      char.avatar.head.eyes.pupils.gotoAndStop(2);
      char.filters = savedFilters;
      char.blendMode = "multiply";
      this.cacheAsBitmap = true;
      char._alpha = 75;
   }
};
