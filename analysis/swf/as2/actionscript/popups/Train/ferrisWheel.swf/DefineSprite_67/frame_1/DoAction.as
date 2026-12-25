function addBalloon()
{
   b = balloons.attachMovie("Balloon","b" + balloons.getNextHighestDepth(),balloons.getNextHighestDepth());
   b._x = Math.random() * 640;
   b._y = 480;
   b.vx = 0;
   b.vy = 0;
   b._xscale = b._yscale = Math.random() * 5 + 10;
   b.onEnterFrame = moveBalloon;
}
function moveBalloon()
{
   this.vx += wind;
   this.vy += -0.2;
   this.vx *= damp;
   this.vy *= damp;
   this._x += this.vx * this._xscale / 10;
   this._y += this.vy * this._xscale / 10;
   this._rotation = this.vx * 2;
   if(this._y < -20)
   {
      this.removeMovieClip();
   }
}
function moveHotAirBalloon()
{
   this.vx += wind * 0.5;
   this.t += 0.05;
   this.vy += 0.1 * Math.sin(this.t);
   this.vx *= damp;
   this.vy *= damp;
   this._x += this.vx;
   this._y += this.vy;
}
wind = 0;
damp = 0.9;
i = 1;
while(i <= 3)
{
   hb = this["HotAir0" + i];
   hb.vx = 0;
   hb.vy = 0;
   hb.t = i;
   hb.onEnterFrame = moveHotAirBalloon;
   i++;
}
onEnterFrame = function()
{
   wheel._rotation += 0.5;
   if(Math.random() * 60 < 1)
   {
      wind = Math.random() * 0.4 - 0.2;
   }
   if(Math.random() < 0.02)
   {
      addBalloon();
   }
};
