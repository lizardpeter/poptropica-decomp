id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -12;
hitSpeed = 15;
attack = false;
r = 150;
baseX = this._x;
baseY = this._y + r;
radians = 0;
step = 0.08726646259971647;
onEnterFrame = function()
{
   delX = _parent.char._x - baseX;
   delY = _parent.char._y - baseY;
   dist = Math.sqrt(delX * delX + delY * delY);
   if(dist <= r && !attack)
   {
      attack = true;
      if(delX < 0)
      {
         step *= -1;
      }
   }
   if(attack)
   {
      play();
      radians += step;
      this._x = baseX - r * Math.sin(radians);
      this._y = baseY - r * Math.cos(radians);
      if(Math.abs(radians) >= 6.283185307179586)
      {
         radians -= 6.283185307179586 * Math.abs(step) / step;
         if(dist > r)
         {
            attack = false;
            gotoAndStop("land");
            play();
         }
      }
   }
   else
   {
      step = 0.08726646259971647;
      radians = 0;
      this._x = baseX;
      this._y = baseY - r;
   }
};
