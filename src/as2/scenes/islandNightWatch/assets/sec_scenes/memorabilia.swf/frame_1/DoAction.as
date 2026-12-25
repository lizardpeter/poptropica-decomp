function triggerAlert()
{
   boxes._visible = true;
}
if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert1"))
{
   boxes._visible = true;
}
else
{
   boxes._visible = false;
}
