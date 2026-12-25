btnUse.onRelease = function()
{
   if(_root.desc == "Wharf" || _root.desc == "SurvivalistsBunker")
   {
      _root.camera.scene.useCoffee();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Bleh!\nThis coffee is\ntoo strong!");
   }
   _root.closePopup();
};
interactive = true;
