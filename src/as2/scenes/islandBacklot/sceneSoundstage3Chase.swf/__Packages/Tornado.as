class Tornado extends MovieClip
{
   function Tornado()
   {
      super();
      this.gotoAndStop(1);
   }
   function doStart()
   {
      this.gotoAndPlay(1);
   }
   function update()
   {
      if(this._currentframe == this._totalframes)
      {
         delete this.onEnterFrame;
         this.gotoAndStop(1);
         this.doneFunc();
      }
      else if(this._currentframe == 16)
      {
         this.scareFunc();
      }
   }
}
