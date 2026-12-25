btnUse.onRelease = function()
{
   if(_root.desc == "BedroomShrunk01")
   {
      _root.camera.scene.useDiaryPage();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the page here.");
   }
   _root.closePopup();
};
btnExamine.onRelease = function()
{
   _root.popup("Shrink/diaryPage.swf", true);
};
interactive = true;
