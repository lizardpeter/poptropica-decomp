function slideIn()
{
   ay = 0;
   vy = 0;
   instructions._y = -445;
   instructions._visible = true;
   instructions.onEnterFrame = moveInstructions;
}
function moveInstructions()
{
   ay = (- this._y) / 20;
   vy += ay;
   vy *= 0.8;
   this._y += vy;
   if(Math.abs(this._y) < 0.5 && Math.abs(vy) < 0.5)
   {
      delete this.onEnterFrame;
   }
}
char.avatar.gotoAndPlay("ride");
char.avatar.leg2._visible = char.avatar.foot2._visible = false;
charScale = avatar._yscale = 85;
avatar._xscale = charScale;
char._xscale = -10000 / charScale;
char._yscale = 10000 / charScale;
bg._visible = avatar._visible = true;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("target");
};
slideIn();
