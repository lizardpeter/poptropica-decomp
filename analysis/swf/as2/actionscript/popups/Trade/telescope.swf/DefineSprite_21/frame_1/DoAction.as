function showLight()
{
   t = 0;
   onEnterFrame = flashLight;
}
function flashLight()
{
   t += 0.2;
   this._alpha = 100 * Math.sin(t);
   this._rotation += 3;
   if(t > 12.566370614359172)
   {
      delete onEnterFrame;
      this._alpha = 0;
      _parent.completeLight();
   }
}
_alpha = 0;
