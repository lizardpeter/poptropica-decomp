function init()
{
   onEnterFrame = checkHit;
}
function checkHit()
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
}
item = _parent.MAP_NUM;
_visible = false;
num = 2;
eventName = "trade_gotPiece" + num;
