function mousePan()
{
   speedPercent = (mouseHit._width / 2 - mouseHit._xmouse) / (mouseHit._width / 2) * 12;
   trace("this._mouseX = " + mouseHit._xmouse + " speedPercent = " + speedPercent);
   if(mapMC._x + speedPercent < 0 && mapMC._x + speedPercent > mouseHit._width - mapMC._width + 320)
   {
      mapMC._x += speedPercent;
   }
   else if(mapMC._x + speedPercent >= 0)
   {
      mapMC._x = 0;
   }
   else
   {
      mapMC._x = mouseHit._width - mapMC._width + 320;
   }
}
this.mouseHit.onEnterFrame = mousePan;
