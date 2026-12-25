btnExamine.onRelease = function()
{
   if(_root.camera.scene.char.avatar.checkItem(264))
   {
      _root.popup("West/bankLetter.swf", true);
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This letter is addressed\nto Marshal Taylor in\nDiamond Plains.");
      _root.popupBack.btnClose.onRelease();
   }
};
interactive = true;
