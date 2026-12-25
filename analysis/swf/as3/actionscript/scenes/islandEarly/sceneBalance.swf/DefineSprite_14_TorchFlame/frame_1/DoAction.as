accel = -0.2;
vel = 0;
this.onEnterFrame = function()
{
   vel += accel;
   this._y += vel;
};
