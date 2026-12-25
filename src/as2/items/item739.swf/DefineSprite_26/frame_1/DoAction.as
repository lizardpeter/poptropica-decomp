btnUse.onRelease = function()
{
   _root.avatar.completeEvent("backlot_gotFilm");
   _root.avatar.deleteItem(739);
   _root.pickedItem = 740;
   _root.popupBack._visible = false;
   _root.popup("getcard.swf");
};
interactive = true;
