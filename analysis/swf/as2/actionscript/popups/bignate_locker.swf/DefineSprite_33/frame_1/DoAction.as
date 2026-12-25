function checkDials()
{
   correct = true;
   i = 1;
   while(i <= 4)
   {
      dial = this["dial" + i];
      if(dial.digits[2] != dial.num)
      {
         correct = false;
      }
      i++;
   }
   if(correct)
   {
      delete _parent.btnClose.onRelease;
      delete _parent.btnClose.onRollOver;
      winning = true;
      tY = this._y + 30;
      wait = 0;
      this.onEnterFrame = function()
      {
         this._y += (tY - this._y) / 8;
         wait++;
         if(wait > 60)
         {
            delete onEnterFrame;
            _parent.nextFrame();
         }
      };
   }
}
dial1.num = 9;
dial2.num = 3;
dial3.num = 0;
dial4.num = 5;
