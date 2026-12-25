function startup()
{
   trace("Starting");
   PianoGame.init(this, _root);
}
function cleanup()
{
   trace("*******Doing Cleanup!*******");
   PianoGame.destroy();
}
startup();
