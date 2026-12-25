btnStopSound._visible = false;
btnStopSound.onRelease = function()
{
   edisonSound.gotoAndStop(1);
   this._visible = false;
   btnPlaySound._visible = true;
};
btnPlaySound.onRelease = function()
{
   edisonSound.play();
   this._visible = false;
   btnStopSound._visible = true;
};
interactive = true;
