function loadSnow(numSnowflakes)
{
   i = 1;
   while(i <= numSnowflakes)
   {
      snow = attachMovie("Snow","snow" + i,i);
      snow._x = - _root.camera._x + Math.random() * gameWidth;
      snow._y = - _root.camera._y + Math.random() * gameHeight;
      snow._xscale = snow._yscale = Math.random() * 50 + 50;
      snow._rotation = Math.random() * 360;
      snow.vx = snow._xscale * (Math.random() * 2 - 1) / 100;
      snow.vy = snow._xscale * (Math.random() * 2 + 2) / 100;
      snow.onEnterFrame = moveSnow;
      i++;
   }
}
function moveSnow()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._x < - _root.camera._x)
   {
      this._x += gameWidth;
   }
   else if(this._x > - _root.camera._x + gameWidth)
   {
      this._x -= gameWidth;
   }
   if(this._y < - _root.camera._y)
   {
      this._y += gameHeight;
   }
   else if(this._y > - _root.camera._y + gameHeight)
   {
      this._y -= gameHeight;
   }
}
gameWidth = 640;
gameHeight = 480;
scene = _parent;
char = scene.char;
numSnowflakes = 20;
if(_root.desc == "CharlieMain" || _root.desc == "Courtyard" || _root.desc == "Tenements")
{
   loadSnow(20);
   scene.cold = true;
}
else if(scene.windowSnow)
{
   loadSnow(40);
   this.swapDepths(scene.windowSnow);
   this.setMask(scene.windowSnow);
}
