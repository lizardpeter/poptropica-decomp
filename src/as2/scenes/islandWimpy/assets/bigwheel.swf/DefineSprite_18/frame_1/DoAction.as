function setParts()
{
   var _loc1_ = getLook();
   Saddle.char.avatar.setLook(_loc1_.split(","));
   Saddle.char.avatar.setParts();
}
function clickHorse()
{
   scene.horsePlatform.targetFunction = enterHorse;
   scene.player.clickClipTarget(scene.horsePlatform);
}
function enterHorse()
{
   savedCharEnterFrame = scene.player.onEnterFrame;
   delete scene.player.onEnterFrame;
   scene.player._visible = false;
   var _loc1_ = scene.player.avatar.loadLook();
   setLook(_loc1_.split(","));
   Saddle.char.avatar.setLook(_loc1_.split(","));
   Saddle.char.avatar.setParts();
   Saddle.char._visible = true;
   Saddle.char.avatar.leg2._visible = Saddle.char.avatar.foot2._visible = false;
   scene.player.isChar = false;
   scene.char = scene.horse;
   scene.horse.isChar = true;
   scene.panChar = scene.horsePan;
   Saddle.hit.onRelease = exitHorse;
   labelText = "DISMOUNT";
   cookie.userData.horseData.inHorse = true;
   inHorse = true;
   if(scene.sprocket.targetClip == scene.player)
   {
      scene.sprocket.targetClip = scene.char;
   }
   if(scene.sprocket.lookTarget == scene.player)
   {
      scene.sprocket.lookTarget = scene.horse;
   }
}
function exitHorse()
{
   Saddle.char._visible = false;
   scene.player._visible = true;
   scene.horse.isChar = false;
   scene.char = scene.player;
   scene.player.isChar = true;
   scene.panChar = scene.player;
   scene.player.currentHit = scene.horsePlatform;
   scene.player._x = scene.horsePlatform._x;
   scene.player._y = scene.horsePlatform._y;
   scene.player.ground = scene.horsePlatform._y;
   scene.player.onEnterFrame = function()
   {
      this.onEnterFrame = savedCharEnterFrame;
   };
   scene.player.targetX = scene.horse.targetX;
   scene.player.targetY = scene.horse.targetY;
   scene.horse.targetX = scene.horse._x;
   scene.horse.targetY = scene.horse._y;
   scene.horse.tracking = false;
   scene.horse.trackingClip = false;
   scene.horse.targetHor = false;
   scene.horse.targetVer = false;
   Saddle.hit.onRelease = clickHorse;
   labelText = "RIDE";
   cookie.userData.horseData.inHorse = false;
   cookie.userData.horseData.horseScene = _root.desc;
   cookie.userData.horseData.horseX = Math.round(scene.horse._x);
   cookie.userData.horseData.horseY = Math.round(scene.horse._y);
   inHorse = false;
   var _loc3_ = scene.player.avatar.loadLook();
   scene.player.avatar.setLook(_loc3_.split(","));
   scene.player.avatar.setParts();
   if(scene.sprocket.targetClip == scene.horse)
   {
      scene.sprocket.targetClip = scene.char;
   }
   if(scene.sprocket.lookTarget == scene.horse)
   {
      scene.sprocket.lookTarget = scene.player;
   }
}
stop();
scene = _root.camera.scene;
var cookie = _root.camera.scene.char.avatar.FunBrain_so.data;
inHorse = false;
createEmptyMovieClip("head", getNextHighestDepth());
labelText = "RIDE";
Saddle.hit.onRollOver = function()
{
   _root.pointer.gotoAndStop("exit3D");
   _root.pointer.labelFld.text = labelText;
};
Saddle.hit.onRelease = clickHorse;
