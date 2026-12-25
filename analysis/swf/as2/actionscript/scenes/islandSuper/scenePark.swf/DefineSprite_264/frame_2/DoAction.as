_parent.canThrow = true;
this.velX = this.velY = 0;
delete _parent.Rock2.onEnterFrame;
delete _parent.Rock3.onEnterFrame;
_parent.Rock2._visible = _parent.Rock3._visible = false;
_root.showSound("whack",this._x,this._y);
i = 1;
while(i <= 5)
{
   p = this["p" + i];
   p.velX = p._x;
   p.velY = p._y;
   p.onEnterFrame = function()
   {
      this._xscale = this._yscale -= 10;
      this._x += this.velX;
      this._y += this.velY;
      if(this._xscale < 0)
      {
         this._visible = false;
      }
   };
   i++;
}
