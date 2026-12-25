function triggerAlert()
{
   snake._visible = false;
}
if(_root.camera.scene.char.avatar.checkEvent("nightwatch_snakeIsMissing") == true)
{
   snake._visible = false;
}
if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert5") == true)
{
   snake._visible = false;
}
if(_root.camera.scene.sharedContent.alertStage >= 5)
{
   snake._visible = false;
}
