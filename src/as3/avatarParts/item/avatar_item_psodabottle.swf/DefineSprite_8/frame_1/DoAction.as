function action()
{
   sceneRef = _parent._parent._parent._parent;
   charRef = _parent._parent._parent;
   if(sceneRef == _root.camera.scene)
   {
      sceneRef.placeFunction = function()
      {
         daisy = sceneRef.createEmptyMovieClip("daisy" + sceneRef.getNextHighestDepth(), sceneRef.getNextHighestDepth());
         daisy.loadMovie("popups/sodaBottle/sodaBottle.swf");
         daisy._x = charRef._x - Math.abs(charRef._xscale) / charRef._xscale * 30;
         daisy._y = charRef._y;
      };
      charRef.action("place");
   }
}
