function doEnable()
{
   sprayCan._visible = true;
   this.onEnterFrame = follow;
   sprayCan._x = this._xmouse;
   sprayCan._y = this._ymouse;
}
function doDisable()
{
   delete this.onEnterFrame;
   sprayCan._visible = false;
}
function follow()
{
   sprayCan._x = this._xmouse;
   sprayCan._y = this._ymouse;
   sprayCan._rotation = 40 * ((sprayCan._x - 320) / 320);
}
function getBtn()
{
   return btnSpray;
}
sprayCan._visible = false;
