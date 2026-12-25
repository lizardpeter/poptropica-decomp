function movePole()
{
   t += 0.1;
   this._rotation = wobble * Math.sin(t);
   if(npcPole)
   {
      if(Math.random() * 60 < 1)
      {
         mag = _parent.mag * (14 - difficulty) / 7;
         wobbleTarget = Math.random() * mag - mag / 2;
      }
      wobble += (wobbleTarget - wobble) / 8;
      if(Math.abs(this._rotation) > 10)
      {
         startFall();
      }
   }
}
function addFruit()
{
   if(!fallen)
   {
      fruitNum++;
      f = Fruit.duplicateMovieClip("f" + fruitNum, fruitNum);
      f._y -= 20 * fruitNum;
      f.gotoAndStop(Math.ceil(Math.random() * f._totalframes));
      f._rotation += Math.random() * 30 - 15;
      f._xscale = f._yscale = 0;
      f._alpha = 100;
      f.onEnterFrame = growFruit;
   }
}
function growFruit()
{
   if(this._xscale < 98)
   {
      this._xscale = this._yscale += (100 - this._xscale) / 2;
   }
   else
   {
      this._xscale = this._yscale = 100;
      delete this.onEnterFrame;
   }
}
function fall()
{
   if(this._rotation < 0)
   {
      this._rotation -= 4;
   }
   else
   {
      this._rotation += 4;
   }
   if(this._y < by)
   {
      this._y += 5;
   }
   if(Math.abs(this._rotation) > 90)
   {
      delete this.onEnterFrame;
      this.cacheAsBitmap = true;
   }
}
function startFall()
{
   _global.RealityTV.removePlayer(player.num);
   fallen = true;
   by = this._y + 44;
   onEnterFrame = fall;
   player.onEnterFrame = function()
   {
      if(player.charState != "action")
      {
         if(Math.random() < 0.5)
         {
            player.action("cry");
         }
         else
         {
            player.action("grief");
         }
      }
   };
   _parent.checkWin();
}
wobble = 0;
wobbleTarget = 0;
t = Math.random() * 6;
fruitNum = 0;
onEnterFrame = movePole;
