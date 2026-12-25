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
      _X = char._x;
      _Y = char._y;
      _xscale = char.dir * 100;
   }
};
