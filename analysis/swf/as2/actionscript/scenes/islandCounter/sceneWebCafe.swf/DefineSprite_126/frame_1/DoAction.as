stop();
boy.onEnterFrame = function()
{
   this._x -= 0.5;
   this._y -= 0.1;
   if(this._x < -107)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
