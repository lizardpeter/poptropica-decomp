function addWave()
{
   wave = Wave.duplicateMovieClip("wave" + getNextHighestDepth(), getNextHighestDepth());
   wave._xscale = wave._yscale = 0;
   wave.onEnterFrame = moveWave;
}
function moveWave()
{
   this._xscale = this._yscale += 5;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
Wave._visible = false;
wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 36)
   {
      wait = 0;
   }
   else if(wait == 30 || wait == 32 || wait == 36)
   {
      addWave();
   }
};
