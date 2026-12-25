item = 132;
t = 0;
eventName = "cf_gotPiece" + num;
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
            t += 0.1;
            this._rotation = 3 * Math.sin(t);
         };
      }
   }
};
