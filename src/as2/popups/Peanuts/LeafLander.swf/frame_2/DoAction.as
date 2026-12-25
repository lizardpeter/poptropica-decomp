function startup()
{
   LeafLander.init(this, _root);
}
function cleanup()
{
   trace("*******Doing Cleanup!*******");
   LeafLander.destroy();
}
startup();
