function init()
{
   onEnterFrame = function()
   {
      if(this.hit.hitTest(_parent.char.hit))
      {
         delete onEnterFrame;
         _root.hauntedIface.getItem(this);
         _root.manualSay(_parent.char, "Looks like this\nlantern needs fuel.");
      }
      if(this._alpha < 100)
      {
         this._alpha += 5;
      }
   };
}
num = 6;
this._alpha = 0;
