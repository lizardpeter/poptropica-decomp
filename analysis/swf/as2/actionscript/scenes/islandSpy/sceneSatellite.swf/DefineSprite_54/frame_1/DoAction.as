stop();
startY = this._y;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._y = startY + 5 * Math.cos(t);
   orbGlow._alpha = 25 + 10 * Math.cos(t);
   if(hit.hitTest(_parent.bot.arm1.arm2.arm3))
   {
      _root.takeClick._visible = true;
      _parent.panChar = this;
      botX = _parent.bot._x;
      wait = 0;
      this.onEnterFrame = function()
      {
         spark._xscale = spark._yscale = Math.random() * 20 + 80;
         spark._alpha = Math.random() * 50 + 50;
         spark._rotation = Math.random() * 90;
         _parent.bot._x = botX + Math.random() * 6 - 3;
         wait++;
         if(wait > 60)
         {
            _parent.numOrbs--;
            _parent.bot._visible = false;
            delete this.onEnterFrame;
            play();
         }
      };
      delete _parent.bot.onEnterFrame;
      delete _parent.bot.arm1.onEnterFrame;
      delete _parent.bot.arm1.arm2.onEnterFrame;
      delete _parent.bot.arm1.arm2.arm3.onEnterFrame;
   }
};
