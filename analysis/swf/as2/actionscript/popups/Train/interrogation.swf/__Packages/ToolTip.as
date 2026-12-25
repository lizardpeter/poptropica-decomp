class ToolTip extends MovieClip
{
   var fldTip;
   var onEnterFrame;
   var ticks;
   static var WAIT_TIME = 0.6;
   function ToolTip()
   {
      super();
      this._visible = false;
   }
   function startWait(s)
   {
      this.ticks = 0;
      this.fldTip.text = s;
      this.fldTip._width = this.fldTip.textWidth + 12;
      this.onEnterFrame = this.doWait;
   }
   function stopTip()
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
   function doWait()
   {
      if(++this.ticks < WAIT_TIME * 31)
      {
         return undefined;
      }
      delete this.onEnterFrame;
      this._x = this._parent._xmouse - this._width / 2;
      this._y = this._parent._ymouse - this._height - 4;
      if(this._x < 16)
      {
         this._x = 16;
      }
      else if(this._x + this._width > 620)
      {
         this._x = 620 - this._width;
      }
      this._visible = true;
   }
}
