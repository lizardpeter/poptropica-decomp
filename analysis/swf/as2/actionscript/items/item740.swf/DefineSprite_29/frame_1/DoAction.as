if(!_root.avatar.checkEvent("backlot_gotFilm"))
{
   backVector.cameraFilm._visible = false;
}
btnUse.onRelease = function()
{
   if(!_root.avatar.checkEvent("backlot_gotFilm") && _root.desc != "BacklotMain")
   {
      _root.manualSay(_root.char,"I think it\'s broken... There\'s no\nviewscreen! No power button!\nMaybe someone else knows\nwhat\'s wrong with it.");
   }
   else if(_root.camera.scene.gScene.useCamera != undefined)
   {
      _root.camera.scene.gScene.useCamera();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t need to use\nthe camera here.");
   }
   _root.closePopup();
};
interactive = true;
