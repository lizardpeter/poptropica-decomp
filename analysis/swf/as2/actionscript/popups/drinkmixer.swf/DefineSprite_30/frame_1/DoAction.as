function pour(clip)
{
   i = 1;
   while(i <= 2)
   {
      dropCount++;
      drop = attachMovie("Drop","drop" + dropCount,dropCount);
      drop._x = clip._x + Math.random() * 6 - 3;
      drop._y = clip._y + Math.random() * 10 - 10;
      drop._xscale = drop._yscale = Math.random() * 20 + 80;
      drop.velY = 0;
      setColor = new Color(drop);
      setColor.setRGB(clip.dropColor);
      drop.onEnterFrame = function()
      {
         if(this.velY < 10)
         {
            this.velY += gravity;
         }
         this._y += this.velY;
         if(this._y > ground || glass.colorClip.hitTest(this._x,this._y,true))
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function addColor(r, g, b)
{
   if(glass.colorClip._yscale == 0)
   {
      newR = r;
      newG = g;
      newB = b;
      glass.colorClip._yscale = 8;
      _parent.btnDrink._visible = true;
      _parent.btnDrink.onEnterFrame = function()
      {
         if(this._alpha < 100)
         {
            this._alpha += 10;
         }
         else
         {
            this._alpha = 100;
            delete this.onEnterFrame;
         }
      };
   }
   newR += (r - newR) / mixFactor;
   newG += (g - newG) / mixFactor;
   newB += (b - newB) / mixFactor;
   drinkCT.redOffset = Math.round(newR);
   drinkCT.greenOffset = Math.round(newG);
   drinkCT.blueOffset = Math.round(newB);
   trans.colorTransform = drinkCT;
   if(glass.colorClip._yscale < 100)
   {
      glass.colorClip._yscale += 0.5;
      glass.bubbles.limit = (- glass.colorClip._height) / 2;
   }
   else
   {
      delete onEnterFrame;
      i = 1;
      while(i <= 3)
      {
         m = this["m" + i];
         delete m.onEnterFrame;
         delete m.hit.onPress;
         delete m.hit.onRelease;
         m.handle.gotoAndStop(1);
         i++;
      }
   }
}
mixFactor = 40;
newR = 0;
newG = 0;
newB = 0;
glass.colorClip._yscale = 0;
glass.bubbles.limit = 0;
glass.onEnterFrame = function()
{
   this._x += (_xmouse - this._x) / 4;
   this._rotation = (_xmouse - this._x) / 10;
   this.colorClip._rotation += (- this._rotation - this.colorClip._rotation) / 4;
};
dropCount = 0;
gravity = 1.5;
ground = 500;
m1.swapDepths(100001);
m2.swapDepths(100002);
m3.swapDepths(100003);
m4.swapDepths(100004);
m5.swapDepths(100005);
glass.swapDepths(200000);
var trans = new flash.geom.Transform(glass.colorClip);
var drinkCT = new flash.geom.ColorTransform(1,1,1,1,newR,newG,newB,0);
trans.colorTransform = drinkCT;
