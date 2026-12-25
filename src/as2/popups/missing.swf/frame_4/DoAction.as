stop();
found._visible = false;
if(_root.camera.scene.char.avatar.checkEvent("DestroyedRabbot"))
{
   found._visible = true;
}
char.filters = char1.filters = char2.filters = char3.filters = savedFilter;
char._alpha = char1._alpha = char2._alpha = char3._alpha = 100;
