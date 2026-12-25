btnUse.onRelease = function()
{
   if(_root.desc == "Greenhouse")
   {
      _root.camera.scene.useDynamite();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"This isn\'t a good place\nto use the mallet.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
