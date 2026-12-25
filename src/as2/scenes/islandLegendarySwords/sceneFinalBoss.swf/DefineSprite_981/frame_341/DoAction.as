stop();
if(_root.char.avatar.checkItem(3247))
{
   _root.popup("LegendarySwords/ls_win.swf", true, false, true);
}
else
{
   _root.char.avatar.getItem(3247, "Store");
   _root.pickedItem = 3247;
   _root.popup("getcard.swf");
}
