btnUse.onRelease = function()
{
   if(_root.island == "GameShow")
   {
      if(_root.camera.scene.useHeatVision != undefined)
      {
         _root.camera.scene.useHeatVision();
      }
      else
      {
         _root.camera.scene.sharedContent.startHeatVision();
      }
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t use these here.");
   }
   _root.closePopup();
};
interactive = true;
