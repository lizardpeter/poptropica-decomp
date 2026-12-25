item = 99;
t = 0;
startX = this._x;
startY = this._y;
baseX = startX;
radians = 0;
r = 50;
eventName = "gotComic" + num;
onEnterFrame = function()
{
   if(_parent.char.avatar.avatarReady)
   {
      if(_parent.char.avatar.checkEvent(eventName))
      {
         this._visible = false;
         delete onEnterFrame;
      }
      else
      {
         onEnterFrame = function()
         {
            if(this.hit.hitTest(_parent.char.hit))
            {
               this._visible = false;
               delete this.onEnterFrame;
               _parent.char.avatar.completeEvent(eventName);
               if(!_parent.char.avatar.checkItem(item))
               {
                  _parent.char.avatar.getItem(item);
               }
               _root.pickedItem = item;
               _root.popup("getcard.swf");
            }
            this.t += 0.03;
            this.baseX = this.startX + 300 * Math.sin(this.t);
            this.radians -= 0.1;
            this._y = this.startY + this.r * Math.cos(this.radians);
            this._x = this.baseX + this.r * Math.sin(this.radians);
            this._rotation = 180 * this.radians / 3.141592653589793;
         };
      }
   }
};
