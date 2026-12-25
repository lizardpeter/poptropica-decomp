btnUse.onRelease = function()
{
   if(_root.camera.scene.gScene.useToyBird != undefined)
   {
      _root.camera.scene.gScene.useToyBird();
   }
   else if(_root.avatar.checkEvent("nightwatch_snakeIsMissing") && !_root.avatar.checkEvent("nightwatch_fedSnake"))
   {
      _root.manualSay(_root.camera.scene.char,"I\'ll have to catch up\nto the snake before I\ncan feed him the bird.");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no point in using\nthe toy bird here.");
   }
   _root.closePopup();
};
interactive = true;
