btnUse.onRelease = function()
{
   if(_root.desc == "PeanutsMain")
   {
      _root.camera.scene.useBag();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t think this\nis a good place to\nuse the bag.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
