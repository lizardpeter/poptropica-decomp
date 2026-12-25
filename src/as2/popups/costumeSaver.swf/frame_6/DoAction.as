var loadListener = new Object();
loadListener.onLoadInit = function(target_mc)
{
   target_mc.createEmptyMovieClip("loadChecker", target_mc.getNextHighestDepth());
   target_mc.loadChecker.count = 0;
   target_mc.loadChecker.onEnterFrame = function()
   {
      if(this.count > 0)
      {
         delete this.onEnterFrame;
         this._parent.btnCancel.onPress = function()
         {
            this._parent.doBtnCancel();
            this._parent._parent.gotoAndStop(1);
         };
         this._parent.btnAccept.onPress = function()
         {
            this._parent.doBtnAccept();
            this._parent._parent.gotoAndStop(1);
         };
      }
      if(this._parent._currentframe == this._parent._totalframes)
      {
         this.count++;
      }
   };
};
var mcLoader = new MovieClipLoader();
mcLoader.addListener(loadListener);
mcLoader.loadClip("popups/wardrobe.swf", costumizerAnchor);
