function makeLetter()
{
   count++;
   l = Letter.duplicateMovieClip("l" + count, count);
   l._xscale = Math.random() * 70 + 30;
   l._yscale = Math.random() * 50 + 50;
   l.onEnterFrame = moveLetter;
}
function moveLetter()
{
   this._x += speed;
   if(this._x < -90)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
speed = -0.7;
count = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.2)
   {
      makeLetter();
   }
};
