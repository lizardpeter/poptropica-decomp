function addDust()
{
   d = dustCloud.attachMovie("Dust","d" + dustCloud.getNextHighestDepth(),dustCloud.getNextHighestDepth());
   d._x = Math.random() * 100 - 50;
   d._y = 4;
   d.tScale = 100 - 1.5 * Math.abs(d._x);
   d._xscale = d._yscale = 0;
   d.onEnterFrame = moveDust;
}
function moveDust()
{
   this._y -= 0.8;
   if(this._yscale < this.tScale)
   {
      this._xscale = this._yscale += 5;
   }
   if(this._y < -0.2 * this.tScale)
   {
      this.removeMovieClip();
   }
}
onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
sayClip = "SayClipPeanuts";
createEmptyMovieClip("dustCloud",getNextHighestDepth());
dustCloud.wait = 0;
dustCloud.onEnterFrame = function()
{
   this.wait = this.wait + 1;
   if(speed != 0 && this.wait > 1)
   {
      this.wait = 0;
      addDust();
   }
};
