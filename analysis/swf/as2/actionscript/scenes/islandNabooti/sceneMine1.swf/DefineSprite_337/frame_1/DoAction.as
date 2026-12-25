function chooseTarget()
{
   _parent.char.currentHit = null;
}
id = "hit";
funcName = "enemyHit";
hitSpin = -6;
hitVSpeed = 5;
hitSpeed = 10;
comicSound = "shock";
lineColor = 16776960;
w = this._width;
h = this._height;
neg = 1;
count = 0;
wait = Math.round(Math.random() * 10);
onEnterFrame = function()
{
   wait++;
   if(wait > 10)
   {
      wait = 0;
      count++;
      shock = createEmptyMovieClip("shock" + count,count);
      shock.startX = Math.random() * w;
      shock.lineStyle(2,lineColor,100);
      shock.moveTo(shock.startX,0);
      i = 1;
      while(i <= 4)
      {
         shock.startX += Math.random() * 40 - 20;
         shock.lineTo(shock.startX,i * h / 4);
         i++;
      }
      shock.onEnterFrame = function()
      {
         this._alpha -= 10;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
   neg *= -1;
   this._x += neg * 2;
   if(_parent.char.vSpeed < 0)
   {
      hitVSpeed = 5;
   }
   else
   {
      hitVSpeed = -15;
   }
   if(_parent.fenceOn)
   {
      this._visible = true;
      id = "hit";
   }
   else
   {
      this._visible = false;
      id = null;
   }
};
