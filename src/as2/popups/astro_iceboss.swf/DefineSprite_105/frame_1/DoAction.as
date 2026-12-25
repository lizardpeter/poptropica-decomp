t = 0;
vy = 3;
desc = ["Ice3", 180, 800];
onEnterFrame = function()
{
   this._y -= vy;
   t += 1;
   blade._rotation = 2 * Math.sin(t);
   backBlade._rotation += 30;
   if(this._y < 40)
   {
      vy *= 0.9;
   }
   if(vy < 0.05)
   {
      delete onEnterFrame;
      _root.camera.scene.char.exitRoom(this);
   }
};
