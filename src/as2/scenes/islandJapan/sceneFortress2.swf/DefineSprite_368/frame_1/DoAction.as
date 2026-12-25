eventName = "japan_got" + this._name;
onEnterFrame = function()
{
   if(hit.hitTest(_parent.char.hit))
   {
      _parent.char.speed = 0;
      _parent.char.vSpeed = 0;
      delete this.onEnterFrame;
      this._visible = false;
      if(!_parent.char.avatar.checkItem(_parent.haikuNum))
      {
         _parent.char.avatar.getItem(_parent.haikuNum);
      }
      _parent.char.avatar.completeEvent(eventName);
      _root.pickedItem = _parent.haikuNum;
      _root.popup("getcard.swf");
   }
};
onRollOver = _root.useArrow;
onRelease = function()
{
   _parent.char.clickClipTarget(this);
};
