if(_parent._parent._parent.isChar && _parent._parent._parent._parent == _root.camera.scene)
{
   _root.camera.scene.sharedContent.equipCrossbow();
   action = function()
   {
      _root.camera.scene.sharedContent.fireCrossbow();
   };
}
