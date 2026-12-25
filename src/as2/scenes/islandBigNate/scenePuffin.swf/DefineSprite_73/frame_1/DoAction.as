startY = this._y;
onEnterFrame = function()
{
   t -= 0.1;
   this._y = startY + 4 * Math.sin(t);
   this._rotation = -4 * Math.sin(t + 1);
};
stop();
if(secondJet)
{
   nextFrame();
}
