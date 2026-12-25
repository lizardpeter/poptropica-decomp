function removeCards()
{
   i = 1;
   while(i <= 3)
   {
      _root.char.avatar.FunBrain_so.data["DrHare_Card" + i] = false;
      _root.avatar.FunBrain_so.flush();
      this["card" + i]._visible = false;
      haveCards = false;
      i++;
   }
}
function getCard(num)
{
   _root.char.avatar.FunBrain_so.data["DrHare_Card" + num] = true;
   _root.avatar.FunBrain_so.flush();
   card = this["card" + num];
   card._xscale = card._yscale = 0;
   card._visible = true;
   card.speed = 0;
   card.wait = 0;
   card.onEnterFrame = function()
   {
      this.accel = (100 - this._xscale) / 5;
      this.speed += this.accel;
      this.speed *= 0.8;
      this._xscale = this._yscale += this.speed;
      this.wait++;
      if(this.wait > 60)
      {
         delete this.onEnterFrame;
         this._xscale = this._yscale = 100;
      }
   };
}
haveCards = true;
i = 1;
while(i <= 3)
{
   trace("have card " + i + " : " + _root.char.avatar.FunBrain_so.data["DrHare_Card" + i]);
   if(!_root.char.avatar.FunBrain_so.data["DrHare_Card" + i])
   {
      this["card" + i]._visible = false;
      haveCards = false;
   }
   i++;
}
