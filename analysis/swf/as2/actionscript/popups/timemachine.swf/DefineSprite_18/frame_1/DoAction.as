onEnterFrame = function()
{
   if(reversed)
   {
      this._rotation = (- _parent.angle) / 4;
   }
   else
   {
      this._rotation = _parent.angle / 4;
   }
};
