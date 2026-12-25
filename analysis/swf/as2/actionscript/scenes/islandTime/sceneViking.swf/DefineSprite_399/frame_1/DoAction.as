stop();
hit.onPress = function()
{
   if(_parent.char.avatar.checkItem(24))
   {
      _parent.char.avatar.deleteItem(24);
      _parent.char.avatar.completeEvent("openedCave");
      play();
   }
   else
   {
      _root.hideSay(_parent.char.targetPlayer);
      _root.hideSay(_parent.char);
      _root.responding = true;
      _root.showSay(_parent.char,"I\'ll need something to\nblast through those rocks.");
   }
};
hit.onRollOver = _root.useArrow;
hit.onEnterFrame = function()
{
   if(_parent.char._y > 750)
   {
      this._visible = false;
   }
   else
   {
      this._visible = true;
   }
};
