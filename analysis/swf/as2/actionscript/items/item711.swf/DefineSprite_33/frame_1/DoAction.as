btnUse.onRelease = function()
{
   if(_root.desc == "SubwayFinancial" || _root.desc == "SubwayWharf")
   {
      _root.camera.scene.useSubwayPass();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t use that here.");
   }
   _root.closePopup();
};
interactive = true;
