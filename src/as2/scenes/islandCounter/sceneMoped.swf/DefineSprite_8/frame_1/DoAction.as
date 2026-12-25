function init()
{
   delete _root.camera.onEnterFrame;
   _root.pointer.gotoAndStop("target");
   _root.navBar._visible = false;
   _root.popup("counter/moped.swf", true, false, true);
}
function doReplay()
{
   _root.popupBack.btnClose.onRelease();
   _root.popup("counter/moped.swf", true, false, true);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "Moped";
roomNo = 0;
hasItems = false;
_root.loadSceneChars(0);
