btnUse.onRelease = function()
{
   if(_root.desc == "CornerShop")
   {
      _root.camera.scene.useCoin();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't think\nI should spend this\njust yet.");
   }
   _root.closePopup();
};
interactive = true;
