function action()
{
   if(_root.island == "Japan")
   {
      _root.camera.scene.sharedContent.throwStar();
   }
   else
   {
      _parent._parent._parent.action("sword");
   }
}
