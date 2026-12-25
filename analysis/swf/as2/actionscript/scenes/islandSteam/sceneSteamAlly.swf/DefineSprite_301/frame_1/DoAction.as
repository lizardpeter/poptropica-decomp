function init()
{
   onEnterFrame = walk;
   i = 1;
   while(i <= 4)
   {
      initPart(this["leg" + i],i);
      i++;
   }
   i = 1;
   while(i <= 2)
   {
      initPart(this["claw" + i],i);
      i++;
   }
}
function walk()
{
   if(Math.random() * 30 < 1)
   {
      tx = bx + Math.random() * 600 - 300;
   }
   if(tx < _X - 20)
   {
      ax = -1;
   }
   else if(tx > _X + 20)
   {
      ax = 1;
   }
   else
   {
      ax = 0;
   }
   vx += ax;
   vx *= 0.9;
   _X = _X + vx;
   if(_parent.char.vSpeed > 0 && _parent.char.hit.hitTest(hit))
   {
      vx = 4;
      delete onRollOver;
      delete onRelease;
      _parent.char.vSpeed = -20;
      _parent.char.speed = -5;
      _parent.char.airControl = false;
      _parent.sullysKey._x = this._x;
      _parent.sullysKey._visible = true;
      t = 0;
      onEnterFrame = flipCrab;
   }
}
function initPart(part, t)
{
   part.t = t;
   part.bx = part._x;
   part.by = part._y;
   part.bScale = part._xscale;
   part.onEnterFrame = movePart;
}
function movePart()
{
   this.t += vx / 15;
   this._y = this.by - Math.abs(vx * Math.sin(this.t));
   this._xscale = this.bScale + 2 * vx * Math.cos(this.t);
}
function flipCrab()
{
   t += 0.2;
   if(t >= 3.141592653589793)
   {
      t = 3.141592653589793;
      this.num = _parent.CRAB_NUM;
      _parent.sullysKey.num = _parent.SULLYSKEY_NUM;
      onEnterFrame = checkPickup;
      _parent.sullysKey.onEnterFrame = checkPickup;
   }
   this._y = by - 50 * Math.sin(t);
   this._rotation += 11.5;
   _parent.sullysKey._y = by - 70 * Math.sin(t) + 15;
   _parent.sullysKey._rotation += 23;
   _parent.sullysKey._x += 8;
}
function checkPickup()
{
   if(_parent.char.hit.hitTest(this))
   {
      delete this.onEnterFrame;
      if(!_parent.char.avatar.checkItem(this.num))
      {
         _parent.char.avatar.getItem(this.num);
      }
      this._visible = false;
      _root.pickedItem = this.num;
      _root.popup("getcard.swf");
   }
}
vx = 0;
ax = 0;
bx = _X;
by = _Y;
tx = bx;
