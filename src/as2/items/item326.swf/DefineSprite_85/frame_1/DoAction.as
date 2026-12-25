btnUse.onRelease = function()
{
   if(_root.desc == "BedroomShrunk01")
   {
      _root.camera.scene.useDiaryKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I think this key\ngoes with a diary.");
   }
   _root.closePopup();
};
interactive = true;
