function movePlatform()
{
   if(_parent.char.currentHit == platform)
   {
      vy = _parent.char.speed / 6;
      _parent.char._x -= _parent.char.speed;
   }
   else if(this._y < by)
   {
      vy += gravity;
      vy *= 0.95;
   }
   else
   {
      vy *= 0.8;
   }
   this._y += this.vy;
   if(this._y > by)
   {
      this._y = by;
   }
   else if(this._y < ty)
   {
      this._y = ty;
   }
   platform._y = this._y - 2;
   i = 1;
   while(i <= sides)
   {
      sec = bolt["section" + i];
      sec.t += vy / 12;
      sec._x = r * Math.cos(sec.t);
      sec._xscale = size * Math.sin(sec.t);
      sec.shading._alpha = 15 - 15 * Math.cos(sec.t);
      if(Math.sin(sec.t) < 0)
      {
         sec._visible = false;
      }
      else
      {
         sec._visible = true;
      }
      i++;
   }
   outline._width = bolt._width + 4;
}
var by = this._y;
this._y -= 5;
var r = 40;
var vy = 0;
var sides = 6;
var size = 2 * r * Math.tan(3.141592653589793 / sides);
var gravity = 0.1;
createEmptyMovieClip("bolt",1);
outline.swapDepths(2);
i = 1;
while(i <= sides)
{
   section = bolt.attachMovie("BoltSection","section" + i,i);
   section.t = i / sides * 3.141592653589793 * 2;
   if(i != 1 && i != 3 && i != 5)
   {
      section.dots._visible = false;
   }
   i++;
}
onEnterFrame = movePlatform;
