btnUse.onRelease = function()
{
   if(_root.island == "Ghost")
   {
      if(_root.camera.scene.useViolin != undefined)
      {
         _root.avatar.FunBrain_so.data.playingViolinToFiona = true;
         _root.camera.scene.useViolin();
         _root.closePopup();
      }
      else
      {
         _root.avatar.FunBrain_so.data.playingViolinToFiona = false;
         _root.popup("Ghost/violin.swf", true, true);
      }
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Now is not a good time\nto play the violin.");
      _root.closePopup();
   }
};
interactive = true;
