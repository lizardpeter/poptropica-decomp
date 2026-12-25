function addSteam()
{
   steamCount++;
   steam = attachMovie("Steam","steam" + steamCount,steamCount);
   steam._x = 124;
   steam._y = 90;
   steam._alpha = Math.random() * 25 + 25;
   steam._xscale = steam._yscale = Math.random() * 50 + 75;
   steam._rotation = Math.random() * 360;
   steam.vx = (- Math.random()) * 4 - 6;
   steam.vy = Math.random() * 4 - 2;
   steam.onEnterFrame = function()
   {
      this.vy += -0.5;
      this._x += this.vx;
      this._y += this.vy;
      this.vx *= 0.9;
      this.vy *= 0.9;
      this._xscale = this._yscale += 4;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
stop();
btnAccept.onRollOver = btnCancel.onRollOver = _root.useArrow;
btnAccept.onRollOut = btnCancel.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnCancel.onPress = function()
{
   _root.unPauseGame();
   this._parent.removeMovieClip();
};
btnAccept.onPress = function()
{
   _root.camera.scene.char.avatar.hairColor = char.avatar.hairColor;
   _root.camera.scene.char.avatar.skinColor = char.avatar.skinColor;
   _root.camera.scene.char.avatar.lineColor = char.avatar.lineColor;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.unPauseGame();
   this._parent.removeMovieClip();
};
steamCount = 0;
