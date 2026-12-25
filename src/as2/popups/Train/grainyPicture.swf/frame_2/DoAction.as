var blur = new flash.filters.BlurFilter(0, 0, 1);
reel.baseX = reel._x;
reel.baseY = reel._y;
reel.photo.cloud1.vx = 12;
reel.photo.cloud2.vx = 16;
reel.photo.cloud1.startX = reel.photo.cloud1._x;
reel.photo.cloud2.startX = reel.photo.cloud2._x;
reel.onEnterFrame = function()
{
   this._x = this.baseX + Math.random() * 2 - 1;
   this._y = this.baseY + Math.random() * 2 - 1;
   this.photo.train._x += -20;
   if(this.photo.train._x < -1100)
   {
      this.photo.train._x += 1100;
      this.bigFlash._alpha = 0;
      this.photo.cloud1._x = this.photo.cloud1.startX;
      this.photo.cloud2._x = this.photo.cloud2.startX;
   }
   else if(this.photo.train._x < -1050)
   {
      this.bigFlash._alpha += 25;
   }
   this.photo.cloud1._x += this.photo.cloud1.vx;
   this.photo.cloud2._x += this.photo.cloud2.vx;
   if(this.photo.cloud1._x > 400)
   {
      this.photo.cloud1._x -= 800;
   }
   if(this.photo.cloud2._x > 400)
   {
      this.photo.cloud2._x -= 800;
   }
   blur.blurY = Math.random() * 20;
   reel.filters = [blur];
};
