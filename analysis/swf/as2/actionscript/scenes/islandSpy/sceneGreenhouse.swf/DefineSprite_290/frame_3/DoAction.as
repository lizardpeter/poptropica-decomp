count = 0;
wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 60)
   {
      gotoAndStop(2);
   }
};
if(this._y == 550 && this._x > 720 && this._x < 1010 && !_parent.openedCage)
{
   _parent.openCage();
}
delX = _parent.char._x - this._x;
delY = _parent.char._y - this._y;
dist = Math.sqrt(delX * delX + delY * delY);
if(dist < 100)
{
   _parent.char.hurting = true;
   _parent.char.ground = _parent.baseGround;
   _parent.char.jumping = true;
   _parent.char.charState = "jump";
   _parent.char.avatar.gotoAndPlay("hurt");
   _parent.char.spin = -10;
   if(delX < 0)
   {
      _parent.char.speed = -20;
   }
   else
   {
      _parent.char.speed = 20;
   }
   _parent.char.vSpeed = -10;
}
i = 1;
while(i <= 20)
{
   count++;
   piece = Piece.duplicateMovieClip("piece" + count,count);
   piece._x += Math.random() * 40 - 20;
   piece._y += (- Math.random()) * 60;
   piece.velX = piece._x / 2;
   piece.velY = piece._y / 2 + 10;
   piece._xscale = piece._yscale = Math.random() * 50 + 75;
   piece._rotation = Math.random() * 360;
   piece._alpha = 100;
   piece.onEnterFrame = function()
   {
      this.velY += 1;
      this._x += this.velX;
      this._y += this.velY;
      this._xscale = this._yscale -= 5;
      if(this._xscale <= 0)
      {
         this.removeMovieClip();
      }
   };
   count++;
   smoke = Smoke.duplicateMovieClip("smoke" + count,count);
   smoke._x += Math.random() * 40 - 20;
   smoke._y += (- Math.random()) * 60;
   smoke.velX = smoke._x / 2;
   smoke.velY = smoke._y / 6;
   smoke._xscale = smoke._yscale = Math.random() * 50 + 100;
   smoke._rotation = Math.random() * 360;
   smoke._alpha = Math.random() * 20 + 60;
   smoke.onEnterFrame = function()
   {
      this.velX *= 0.9;
      this.velY *= 0.9;
      this._x += this.velX;
      this._y += this.velY;
      this._xscale = this._yscale -= 5;
      if(this._xscale <= 0)
      {
         this.removeMovieClip();
      }
   };
   i++;
}
