btnUse.onRelease = function()
{
   if(_root.camera.scene.useShrinkingPotion != undefined)
   {
      _root.camera.scene.useShrinkingPotion();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t think that\'s a\ngood idea right now.");
   }
   _root.closePopup();
};
interactive = true;
