function spread()
{
   this.velY += 1;
   this._x += this.velX;
   this._y += this.velY;
   this._xscale = this._yscale -= 5;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function doSmoke()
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
}
count = 0;
var i = 1;
while(i <= 20)
{
   piece = Piece.duplicateMovieClip("piece" + count,count++);
   piece._x += Math.random() * 40 - 20;
   piece._y += (- Math.random()) * 60;
   piece.velX = piece._x / 2;
   piece.velY = piece._y / 2 + 10;
   piece._xscale = piece._yscale = Math.random() * 50 + 75;
   piece._rotation = Math.random() * 360;
   piece._alpha = 100;
   piece.onEnterFrame = spread;
   smoke = Smoke.duplicateMovieClip("smoke" + count,count++);
   smoke._x += Math.random() * 40 - 20;
   smoke._y += (- Math.random()) * 60;
   smoke.velX = smoke._x / 2;
   smoke.velY = smoke._y / 6;
   smoke._xscale = smoke._yscale = Math.random() * 50 + 100;
   smoke._rotation = Math.random() * 360;
   smoke._alpha = Math.random() * 20 + 60;
   smoke.onEnterFrame = doSmoke;
   i++;
}
