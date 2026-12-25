function showInfo(infoText)
{
   info.fld.htmlText = infoText;
   info.sizeBubbles();
   info._alpha = 0;
   info._visible = true;
}
stop();
info._visible = false;
info.onEnterFrame = function()
{
   this._x += (_xmouse - this._x) / 4.5;
   this._y += (_ymouse - this._y) / 4.5;
   if(this._alpha < 100)
   {
      this._alpha += 10;
   }
};
