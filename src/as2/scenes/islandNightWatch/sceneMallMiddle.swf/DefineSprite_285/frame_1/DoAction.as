function addSpark()
{
   spark = createEmptyMovieClip("spark" + getNextHighestDepth(), getNextHighestDepth());
   spark.attachBitmap(bmd, 1);
   spark.vx = Math.random() * 20 - 10;
   spark.vy = Math.random() * 20 - 15;
   spark.onEnterFrame = moveSpark;
}
function moveSpark()
{
   this.vy += 0.5;
   this.vx *= 0.85;
   this.vy *= 0.85;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
var bmd = new flash.display.BitmapData(2, 2, false, 16776960);
onEnterFrame = function()
{
   addSpark();
};
