stop();
_root.pointer.gotoAndStop("loading");
meanwhile._alpha = 0;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      meanwhile.onEnterFrame = function()
      {
         this._alpha += 5;
         if(this._alpha >= 150)
         {
            nextFrame();
         }
      };
   }
};
