if(_root.island != "Carrot")
{
   btnUse._visible = false;
}
btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.FunBrain_so.data.timeWarp = true;
   _root.camera.scene.char.exitRoom(exitClip);
};
interactive = true;
