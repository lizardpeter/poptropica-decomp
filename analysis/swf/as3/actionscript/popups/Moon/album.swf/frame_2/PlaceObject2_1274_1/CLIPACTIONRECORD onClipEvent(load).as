onClipEvent(load){
   this.onRelease = function()
   {
      if(this._currentframe < 6)
      {
         this.nextFrame();
      }
      else
      {
         this.gotoAndStop(1);
      }
   };
}
