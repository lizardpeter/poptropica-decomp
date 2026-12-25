function startup()
{
   trace("Starting");
   Stage.scaleMode = "noScale";
   Stage.align = "TL";
   fscommand("allowscale", "false");
   game = new AirChase(this, _root);
}
var game;
startup();
