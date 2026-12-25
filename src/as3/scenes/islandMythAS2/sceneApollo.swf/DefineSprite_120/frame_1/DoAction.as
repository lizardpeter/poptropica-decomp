function addNote(num)
{
   note = attachMovie("ColorNote", "note" + getNextHighestDepth(), getNextHighestDepth());
   note.gotoAndStop(num);
   note._y -= (num - 1) * 20;
   note._alpha = 150;
   note._xscale = note._yscale = 0;
   note.onEnterFrame = moveNote;
}
function moveNote()
{
   if(!_parent.pausedGame)
   {
      this._xscale = this._yscale += (100 - this._xscale) / 2;
      this._x -= 2;
      this._alpha -= 0.5;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
}
stop();
