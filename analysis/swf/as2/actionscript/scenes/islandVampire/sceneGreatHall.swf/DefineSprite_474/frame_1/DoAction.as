cnt = 0;
chandno = parseFloat(this._name.toString().substr(9));
doNextFire = function(num)
{
   cnt++;
   if(cnt < 6)
   {
      if(num < 5)
      {
         num = num + 1;
      }
      else
      {
         num = 0;
      }
      this["f" + num].gotoAndPlay(2);
      scl = cnt * 60 + 100;
      _parent.sh.shadows["glow" + (chandno + 1)].scaleTo(scl,1);
   }
   else
   {
      _parent.candlesLit = _parent.candlesLit + 1;
      _parent.checkCandles();
      _root.takeClick._visible = false;
   }
};
