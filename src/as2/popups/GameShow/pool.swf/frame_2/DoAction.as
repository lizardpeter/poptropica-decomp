for(var p in this)
{
   this[p].removeMovieClip();
}
_root.pointer._visible = true;
delete bgHit.onRollOver;
delete bgHit.onRollOut;
btnPlayAgain.onPress = function()
{
   gotoAndStop(1);
};
