onEnterFrame = function()
{
   dx = _root.scene.sprocket.lookTarget._x - _root.scene.sprocket._x;
   if(_root.scene.sprocket._xscale < 0)
   {
      dx *= -1;
   }
   dy = _root.scene.sprocket.lookTarget._y - (_root.scene.sprocket._y - 20);
   radians = Math.atan(dy / dx);
   if(dx >= 0)
   {
      radians += 3.141592653589793;
   }
   this._rotation = 180 * radians / 3.141592653589793;
};
