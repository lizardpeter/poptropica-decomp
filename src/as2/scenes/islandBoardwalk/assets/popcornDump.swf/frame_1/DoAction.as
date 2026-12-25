scene = _root.camera.scene;
char = scene.char;
onEnterFrame = function()
{
   if(!char.jumping && this._framesloaded >= this._totalframes)
   {
      delete onEnterFrame;
      nextFrame();
      char.speed = 0;
      char.mouseFollow = false;
      char.action("place");
      _x = char._x;
      _y = char._y;
      _xscale = char.dir * 100;
   }
};
