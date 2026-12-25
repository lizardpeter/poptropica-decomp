function breakGlass()
{
   vx *= 0.7;
   scene.brokenClip._visible = true;
   i = 1;
   while(i <= 20)
   {
      shard = scene.attachMovie("Shard","shard" + i,i);
      shard._x = Math.random() * 20;
      shard._y = scene.car._y + Math.random() * 100 - 50;
      shard._xscale = Math.random() * 50 + 50;
      shard._yscale = shard._xscale + Math.random() * 20 - 10;
      shard._rotation = Math.random() * 360;
      shard.vx = shard._x / 5;
      shard.vy = (shard._y - scene.car._y) / 10;
      shard.onEnterFrame = moveShard;
      i++;
   }
}
function moveShard()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx * 2;
   if(this._x < 36)
   {
      this.ground = 370;
   }
   else
   {
      this.ground = ground;
   }
   if(this._y > this.ground)
   {
      this._y = this.ground;
      this.vy *= -0.3;
      this.vx *= 0.7;
   }
}
vx = -10;
vy = 0;
gravity = 0.22;
ground = scene.car._y;
wait = 0;
scene.brokenClip._visible = false;
onEnterFrame = function()
{
   if(scene.car._y < ground)
   {
      vy += gravity;
   }
   scene.car._x += vx;
   scene.car._y += vy;
   scene.car.wheel1._rotation = scene.car.wheel2._rotation += vx;
   scene.car._rotation += (-4 * vy - scene.car._rotation) / 4;
   if(!jumped && scene.car._x < 750)
   {
      jumped = true;
      vy = -10.2;
   }
   if(broken)
   {
      wait++;
      if(wait > 120)
      {
         delete onEnterFrame;
         _root.popup("Shrink/carGame.swf",true,false,true);
      }
   }
   else if(scene.car._x < 40)
   {
      broken = true;
      breakGlass();
   }
   scene._x = - scene.car._x + 320;
   if(scene._x > 0)
   {
      scene._x = 0;
   }
   else if(scene._x < - scene.bg._width + 640)
   {
      scene._x = - scene.bg._width + 640;
   }
};
