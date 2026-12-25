stop();
onEnterFrame = function()
{
   if(!_parent.pausedGame)
   {
      play();
      delete onEnterFrame;
   }
};
_parent.openFilm(this);
