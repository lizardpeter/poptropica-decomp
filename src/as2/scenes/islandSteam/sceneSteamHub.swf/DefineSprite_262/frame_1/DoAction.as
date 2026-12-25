function checkHit()
{
   if(char.currentHit == hit)
   {
      vy = char.vSpeed;
      if(vy < 10)
      {
         vy = 10;
      }
      onEnterFrame = movePlatform;
   }
}
function movePlatform()
{
   vy += ay;
   platform._y += vy;
   spring._height = spring._y - platform._y;
   if(platform._y < by)
   {
      spring._yscale = 100;
      platform._y = by;
      char.vSpeed = vy * 1.5;
      wait = 0;
      onEnterFrame = waitForCheck;
   }
   hit._y = this._y + platform._y;
   char._y = hit._y;
}
function waitForCheck()
{
   wait++;
   if(wait > 10)
   {
      onEnterFrame = checkHit;
   }
}
hit = _parent.sbHit;
char = _parent.char;
vy = 0;
ay = -6;
by = platform._y;
onEnterFrame = checkHit;
