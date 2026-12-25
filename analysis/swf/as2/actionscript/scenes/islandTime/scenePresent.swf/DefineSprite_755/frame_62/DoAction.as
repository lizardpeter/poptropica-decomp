stop();
accelY = 3;
ground = 80;
ratio = 2;
wait = 0;
delete onRollOver;
delete onPress;
i = 1;
while(i <= 10)
{
   part = this["p" + i];
   part.startPos = [part._x,part._y,part._rotation];
   part.velX = part._x / ratio + Math.random() * 10 - 5;
   part.velY = (part._y - ground) / ratio + Math.random() * 10 - 5;
   part.turn = Math.random() * 20 - 10;
   part.onEnterFrame = function()
   {
      this.velY += accelY;
      this._x += this.velX;
      this._y += this.velY;
      this._rotation += this.turn;
      if(this._y >= ground)
      {
         delete this.onEnterFrame;
      }
   };
   i++;
}
onEnterFrame = function()
{
   wait++;
   if(wait > 93)
   {
      j = 1;
      while(j <= 10)
      {
         part = this["p" + j];
         part.onEnterFrame = function()
         {
            this._x += (this.startPos[0] - this._x) / 6;
            this._y += (this.startPos[1] - this._y) / 6;
            this._rotation += (this.startPos[2] - this._rotation) / 2;
         };
         j++;
      }
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 46.5)
         {
            clicks = 0;
            gotoAndStop(1);
         }
      };
   }
};
