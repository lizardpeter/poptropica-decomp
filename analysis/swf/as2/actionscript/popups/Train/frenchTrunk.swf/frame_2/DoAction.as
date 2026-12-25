function moveBlanket()
{
   this.vx += 15;
   this._x += this.vx;
   this._y += this.vx / 6;
   this._rotation += this.vx / 30;
   this._xscale += this.vx / 20;
   this._yscale += (- this.vx) / 20;
   if(this._x > 3000)
   {
      delete this.onEnterFrame;
      this._visible = false;
      trunk.sayClip._xscale = trunk.sayClip._yscale = 0;
      trunk.sayClip._visible = true;
      trunk.sayClip.wait = 0;
      trunk.sayClip.onEnterFrame = growSayClip;
   }
}
function growSayClip()
{
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this.wait++;
   if(this.wait > 150)
   {
      delete this.onEnterFrame;
      _root.camera.scene.addClue(15);
      _root.avatar.completeEvent("train_revealedFrenchItems");
      _root.manualSay(_root.camera.scene.char,"So the thief must\nbe from France!");
      _root.popupClose.btnClose._visible = true;
      _root.closePopup();
   }
}
trunk.sayClip._visible = false;
if(_root.avatar.checkEvent("train_revealedFrenchItems"))
{
   trunk.device._visible = false;
   trunk.blanket._visible = false;
}
else if(_root.avatar.checkEvent("train_caughtTesla"))
{
   trunk.device._visible = false;
   trunk.blanket.onRollOver = _root.useArrow;
   trunk.blanket.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   trunk.blanket.onRelease = function()
   {
      _root.popupClose.btnClose._visible = false;
      this.vx = 0;
      this.onEnterFrame = moveBlanket;
   };
}
else
{
   trunk.device.onRollOver = _root.useArrow;
   trunk.device.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   trunk.device.onRelease = function()
   {
      _root.closePopup();
   };
}
