num = 1;
onEnterFrame = function()
{
   if(this.hit.hitTest(_parent.char.hit))
   {
      delete onEnterFrame;
      _root.hauntedIface.getItem(this);
   }
};
