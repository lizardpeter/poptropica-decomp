if(_parent._name == "scene")
{
   _visible = false;
   bd = _parent.bd;
   if(_parent.numFans == undefined)
   {
      _parent.numFans = 0;
   }
   else
   {
      _parent.numFans++;
   }
   newFan = bd.attachMovie("Fan","fan" + _parent.numFans,bd.getNextHighestDepth());
   newFan.swapDepths(_parent.numFans);
   newFan._x = _X * _root.bdScale;
   newFan._y = _Y * _root.bdScale;
   newFan._xscale = newFan._yscale = 100 * _root.bdScale;
}
else
{
   _root.convertToBitmap(vectorArt,false);
   onEnterFrame = function()
   {
      _rotation = _rotation + 5;
   };
}
