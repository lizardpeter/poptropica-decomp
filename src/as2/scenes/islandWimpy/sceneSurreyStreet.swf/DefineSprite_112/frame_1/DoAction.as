function makeSmokeCloud()
{
   smokeCloud = smoke.attachMovie("SmokeCloud", "smokeCloud" + smoke.getNextHighestDepth(), smoke.getNextHighestDepth());
   smokeCloud.gotoAndStop(Math.ceil(Math.random() * 2));
   smokeCloud._xscale = smokeCloud._yscale = (Math.random() * 50 + 75) * (this._parent._xscale / 100);
   smokeCloud._rotation = Math.random() * 360;
   smokeCloud._y = 30;
   smokeCloud.vx = 0;
   smokeCloud.vy = 0;
   smokeCloud.onEnterFrame = moveSmokeCloud;
}
function moveSmokeCloud()
{
   this.vy += -0.4;
   this.vx += 0.05;
   this.vy *= 0.92;
   this._y += this.vy;
   this._x += this.vx;
   this._xscale = this._yscale -= 2;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
createEmptyMovieClip("smoke", 1);
smoke.setMask(smokeMask);
onEnterFrame = function()
{
   if(Math.random() * 50 < 1)
   {
      makeSmokeCloud();
   }
};
