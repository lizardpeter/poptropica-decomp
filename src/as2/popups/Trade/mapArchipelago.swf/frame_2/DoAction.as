function randomizePiece(clip)
{
   clip._x += clip._x / 12;
   clip._y += clip._y / 8;
}
function easeInOutQuad(t, b, c, d) /*: 5 1 3 2 4 */
{
   t /= d / 2;
   if(t < 1)
   {
      return c / 2 * t * t + b;
   }
   t--;
   return -c / 2 * (t * (t - 2) - 1) + b;
}
function movePiece(clip)
{
   clip.startX = clip._x;
   clip.startY = clip._y;
   clip.delX = clip.bx - clip.startX;
   clip.delY = clip.by - clip.startY;
   clip.t = 0;
   clip.dur = 40;
   clip.onEnterFrame = function()
   {
      if(this.t <= this.dur)
      {
         this._x = easeInOutQuad(this.t, this.startX, this.delX, this.dur);
         this._y = easeInOutQuad(this.t, this.startY, this.delY, this.dur);
         this.t++;
      }
      else
      {
         delete this.onEnterFrame;
         onEnterFrame = showGlow;
      }
   };
}
function showGlow()
{
   moonGlow.alpha += 0.02;
   map.secret._alpha += 1;
   for(i = 1; i <= 5; i++)
   {
      p = map["p" + i];
      p.filters = [moonGlow];
   }
   if(map.secret._alpha >= 100)
   {
      delete this.onEnterFrame;
   }
}
var moonGlow = new flash.filters.GlowFilter(15396822, 0, 12, 12, 2);
map.secret._alpha = 0;
havePieces = true;
for(i = 1; i <= 5; i++)
{
   eventName = "trade_gotPiece" + i;
   if(!_root.avatar.checkEvent(eventName))
   {
      map["p" + i]._visible = false;
      havePieces = false;
   }
}
if(havePieces)
{
   for(i = 1; i <= 5; i++)
   {
      p = map["p" + i];
      p.bx = p._x;
      p.by = p._y;
      randomizePiece(p);
      movePiece(p);
   }
}
else
{
   for(i = 1; i <= 5; i++)
   {
      randomizePiece(map["p" + i]);
   }
}
