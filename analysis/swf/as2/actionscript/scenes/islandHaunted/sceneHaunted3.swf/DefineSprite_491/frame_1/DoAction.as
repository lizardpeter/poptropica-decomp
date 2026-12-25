function init()
{
   onEnterFrame = function()
   {
      if(this.hit.hitTest(_parent.char.hit))
      {
         delete onEnterFrame;
         _root.hauntedIface.getItem(this);
      }
      if(this._y < by)
      {
         ay = a;
         damp = 1;
         a = 0.2;
      }
      else
      {
         ay = - a;
      }
      vy += ay;
      vy *= damp;
      this._y += vy;
      this._rotation = vy;
   };
}
num = 5;
ay = 0;
vy = 0;
by = 175;
damp = 0.9;
a = 0.5;
