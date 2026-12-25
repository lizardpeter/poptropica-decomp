function setCarrots()
{
   i = 2;
   while(i <= 8)
   {
      carrot = carrot1.duplicateMovieClip("carrot" + i,i);
      carrot._x += Math.random() * 100 - 50;
      carrot._y += Math.random() * 0;
      carrot._rotation = Math.random() * 360;
      carrot.turn = Math.random() * 6 - 3;
      carrot.maxWait = Math.random() * 10;
      carrot.wait = 0;
      carrot.velY = 0;
      carrot.onEnterFrame = function()
      {
         if(_parent.speed == 0)
         {
            this.wait = this.wait + 1;
            if(this.wait > this.maxWait)
            {
               this.velY += gravity;
               this._y += this.velY;
               this._rotation += this.turn;
               if(this._y > 240)
               {
                  this.removeMovieClip();
               }
            }
         }
      };
      i++;
   }
}
gravity = 1.5;
carrot1._visible = false;
setCarrots();
