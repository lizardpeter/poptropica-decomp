btnUse.onRelease = function()
{
   if(_root.avatar.checkItem(153))
   {
      _root.avatar.completeEvent("rtv_usedStamp");
      _root.avatar.deleteItem(151);
      _root.manualSay(_root.char, "I'll just stick this\non the application.");
      _root.takeClick._visible = true;
      _root.giveTarget = _root.char;
      _root.pickedItem = 151;
      _root.char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.popup("givecard.swf");
      };
      _root.popupBack.btnClose.onRelease();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't have anything\nto put it on.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
