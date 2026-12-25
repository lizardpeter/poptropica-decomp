if(_root.camera.scene.swings > walkSwings)
{
   runSwings = _root.camera.scene.swings;
   gotoAndPlay("walkstartSwordSwish");
}
else
{
   stop();
   _parent.charState = null;
   item._visible = true;
   _root.camera.scene.ResetSword();
}
