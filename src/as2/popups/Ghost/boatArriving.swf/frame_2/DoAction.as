function moveBoat()
{
   t += 0.1;
   boat._rotation = 2 * Math.sin(t);
   boat.dx = (targetX - boat._x) / 20;
   if(boat.dx < -2)
   {
      boat.dx = -2;
   }
   boat._x += boat.dx;
   if(boat._x < targetX + 0.1)
   {
      meanwhile._alpha += 5;
      if(meanwhile._alpha >= 100)
      {
         delete this.onEnterFrame;
         nextFrame();
      }
   }
}
t = 0;
targetX = 438;
meanwhile._alpha = 150;
meanwhile.onEnterFrame = function()
{
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.meanwhileText._visible = false;
      boat.onEnterFrame = moveBoat;
   }
};
