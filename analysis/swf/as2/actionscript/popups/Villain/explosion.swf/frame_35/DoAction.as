function moveDebris()
{
   this.vy += 1;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx / 5;
   if(this._y > 1000)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
i = 1;
while(i <= 7)
{
   debris = this["debris" + i];
   debris.vx = (debris._x - 335) / 5;
   debris.vy = (debris._y - 720) / 5;
   debris.onEnterFrame = moveDebris;
   i++;
}
zeus.vy = 0;
zeus.onEnterFrame = function()
{
   this.vy += -0.3;
   this._y += this.vy;
};
