btnUse.onRelease = function()
{
   if(_root.desc == "PeanutsHouse")
   {
      _root.camera.scene.useSucker();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I think someone else might\nlike this sucker.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
