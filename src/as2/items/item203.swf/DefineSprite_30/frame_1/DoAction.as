btnUse.onRelease = function()
{
   if(_root.desc == "Greenhouse")
   {
      _root.camera.scene.useBeaker();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This isn't a good time\nto use the beaker.");
   }
   _root.popupBack.btnClose.onRelease();
};
if(_root.avatar.checkEvent("steam_usedBeaker"))
{
   backVector.nextFrame();
   btnUse.onRelease = function()
   {
      if(_root.desc == "Greenhouse")
      {
         _root.camera.scene.useMixture();
      }
      else
      {
         _root.manualSay(_root.camera.scene.char, "This isn't a good place\nto use the mixture.");
      }
      _root.popupBack.btnClose.onRelease();
   };
}
interactive = true;
