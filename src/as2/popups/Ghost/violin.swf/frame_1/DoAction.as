stop();
_root.useArrow();
var song = new Sound(this);
song.attachSound("Song");
onEnterFrame = function()
{
   if(_framesloaded >= _totalframes && song.getBytesLoaded() >= song.getBytesTotal())
   {
      nextFrame();
      delete onEnterFrame;
   }
};
