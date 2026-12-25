function fall()
{
   i = 1;
   while(i <= 8)
   {
      snow = this["s" + i];
      snow.velY = 0;
      snow.wait = 0;
      snow.maxWait = Math.random() * 10;
      snow.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > this.maxWait)
         {
            if(this.velY + _parent.gravity < 30)
            {
               this.velY += _parent.gravity;
            }
            this._y += this.velY;
         }
         if(this._y > 1290)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      };
      i++;
   }
}
onEnterFrame = function()
{
   if(hit.hitTest(_parent.char.hit))
   {
      fall();
      delete this.onEnterFrame;
   }
};
