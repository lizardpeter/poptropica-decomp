function showAreYouSure()
{
   areYouSure._visible = true;
   areYouSure.onEnterFrame = slideIn;
}
function hideAreYouSure()
{
   areYouSure.onEnterFrame = slideOut;
}
function slideIn()
{
   if(this._x > this.bx + 0.5)
   {
      this._x += (this.bx - this._x) / 4;
   }
   else
   {
      this._x = this.bx;
      delete this.onEnterFrame;
   }
}
function slideOut()
{
   if(this._x < this.hideX - 0.5)
   {
      this._x += (this.hideX - this._x) / 4;
   }
   else
   {
      this._visible = false;
      this._x = this.hideX;
      delete this.onEnterFrame;
   }
}
function quitGameShow()
{
   if(roomNo == 518)
   {
      char.loadScene("Tokyo", 4180, 1508);
   }
   else if(roomNo == 520)
   {
      char.loadScene("Miami", 4500, 2500);
   }
   else if(roomNo == 522)
   {
      char.loadScene("Istanbul", 4415, 1394);
   }
   else if(roomNo == 524)
   {
      char.loadScene("Moscow", 1315, 260);
   }
   else if(roomNo == 526)
   {
      char.loadScene("BuenosAires", 50, 2102);
   }
}
roomNo = _root.camera.scene.roomNo;
char = _root.camera.scene.char;
areYouSure.bx = areYouSure._x;
areYouSure.hideX = areYouSure._x = 695;
btnQuit.startAlpha = btnQuit._alpha;
areYouSure._visible = false;
btnQuit.onRollOver = function()
{
   _root.useArrow();
   this._alpha = 100;
};
areYouSure.btnYes.onRollOver = areYouSure.btnNo.onRollOver = _root.useArrow;
btnQuit.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
   this._alpha = this.startAlpha;
};
areYouSure.btnYes.onRollOut = areYouSure.btnNo.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnQuit.onRelease = showAreYouSure;
areYouSure.btnYes.onRelease = quitGameShow;
areYouSure.btnNo.onRelease = hideAreYouSure;
