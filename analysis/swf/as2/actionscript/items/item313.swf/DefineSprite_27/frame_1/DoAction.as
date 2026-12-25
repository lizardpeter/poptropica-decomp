btnUse.onRelease = function()
{
   if(_root.desc == "GreatBridge")
   {
      _root.camera.scene.useMortar();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t need to use\nthe mortar here.");
   }
   _root.closePopup();
};
interactive = true;
