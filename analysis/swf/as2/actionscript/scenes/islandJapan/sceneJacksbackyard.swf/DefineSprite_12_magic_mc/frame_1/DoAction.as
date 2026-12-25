this._x = _parent.light_mc._x;
this._y = _parent.light_mc._y;
var rnd = Math.random();
var life = rnd * 3 + 2;
var max_size = 70;
var min_size = 40;
_xscale = _yscale = rnd * max_size + min_size;
var px = Math.random() * 20;
var py = Math.random() * 20;
var directionx = Math.random() * 5;
if(directionx > 4)
{
   px *= -1;
}
var directiony = Math.random() * 2;
if(directiony >= 1)
{
   py *= -1;
}
var friction = 0.86;
var gravity = 0.5;
this.onEnterFrame = function()
{
   this._x += px;
   this._y -= py;
   _xscale = _yscale = _yscale - life;
   px *= friction;
   py *= friction;
   py -= gravity;
   if(_xscale <= 0 || _yscale <= 0)
   {
      this.swapDepths(this.getNextHighestDepth());
      this.removeMovieClip();
   }
};
