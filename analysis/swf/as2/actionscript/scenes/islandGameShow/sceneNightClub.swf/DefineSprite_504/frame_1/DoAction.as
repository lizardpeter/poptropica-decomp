function moveBlob()
{
   t += 0.002;
   xTarget = w / 4 * Math.sin(t);
   yTarget = h / 4 * Math.sin(t / 2);
   this.vx += (xTarget + this.xOffset) / 120;
   this.vy += (yTarget + this.yOffset) / 120;
   this.vx *= this.damp;
   this.vy *= this.damp;
   this._x += this.vx;
   this._y += this.vy;
   if(this._x < (- w) / 2)
   {
      this._x = (- w) / 2;
      this.vx *= -1;
   }
   else if(this._x > w / 2)
   {
      this._x = w / 2;
      this.vx *= -1;
   }
   if(this._y < (- h) / 2)
   {
      this._y = (- h) / 2;
      this.vy *= -1;
   }
   else if(this._y > h / 2)
   {
      this._y = h / 2;
      this.vy *= -1;
   }
   if(Math.random() * 20 < 1)
   {
      this.xOffset = Math.random() * w / 2 - w / 4;
      this.yOffset = Math.random() * h / 2 - h / 4;
   }
}
glow = new flash.filters.GlowFilter(1344847,1,12,12,4);
bevel = new flash.filters.BevelFilter(15,130,2150524,0.8,1074493,0.8,12,12,1,1,"inner");
lavaLamp.filters = [glow,bevel];
w = this._width;
h = this._height;
t = 0;
i = 1;
while(i <= 20)
{
   blob = lavaLamp.attachMovie("Blob","blob" + i,i);
   blob._x = 0;
   blob._y = 0;
   blob.vx = Math.random() * 6 - 3;
   blob.vy = Math.random() * 6 - 3;
   blob._xscale = blob._yscale = Math.random() * 150 + 50;
   blob.damp = 0.9;
   blob.xOffset = Math.random() * 100 - 50;
   blob.yOffset = Math.random() * 100 - 50;
   blob.onEnterFrame = moveBlob;
   i++;
}
