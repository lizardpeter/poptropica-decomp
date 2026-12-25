function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   if(!char.avatar.checkEvent("LSLanded"))
   {
      char._visible = false;
   }
   _root.nextFrame();
}
function init()
{
   doorFG._visible = false;
   if(!char.avatar.checkEvent("LSLanded"))
   {
      _root.popup("LegendarySwords/ls_intro.swf", true, false, true);
      panChar = chaseCam;
   }
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
}
function init2()
{
   game.gui.PlayerHUD.Init();
   if(!char.avatar.checkEvent("LSLanded"))
   {
      _root.camera._x = -50;
      _root.camera._y = -200;
      InitHits();
   }
   else
   {
      rPlat.id = null;
      if(char.currentHit == rPlat)
      {
         char.platformOff();
      }
      ship.rocket2.landingGear.gotoAndStop("land");
      animals._visible = false;
   }
   if(char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245, "Store"))
   {
      game.entities.EntityManager.player.EquipSword();
      game.gui.PlayerHUD.ShowHUD();
   }
}
function StartLanding()
{
   _root.closePopup();
   _root.takeClick._visible = true;
   ship.play();
}
function InitHits()
{
   dangerHit.onEnterFrame = function()
   {
      if(this.hitTest(game.entities.EntityManager.player.char))
      {
         game.util.Camera.FocusCamera(cavePoint, 2, "Dialog2");
         delete this.onEnterFrame;
      }
   };
}
function ChaseCam() /*: 3 */
{
   com.greensock.TweenLite.to(chaseCam, 0.25, {_x: ship._x + ship.rocket._x, _y: ship._y + ship.rocket._y + 75});
}
function EnterPlayer()
{
   doorFG._visible = true;
   char._x = 728;
   char._y = 2219;
   char._visible = true;
   char.airControl = false;
   delete this.onEnterFrame;
   rPlat.id = null;
   if(char.currentHit == rPlat)
   {
      char.platformOff();
   }
   char.avatar.completeEvent("LSLanded");
}
function HideFGDoor()
{
   _root.takeClick._visible = false;
   doorFG._visible = false;
   game.util.Camera.FocusCamera(animals, 2, "Dialog1");
   animals.play();
   char.airControl = true;
}
function Dialog1()
{
   _root.manualSay(char, "What has them so scared?\nI better investigate.");
}
function Dialog2()
{
   _root.manualSay(char, "Hey a cave!\nI wonder what's in there!");
}
function ResetSword()
{
   swings = 0;
   game.Controls.keyLock = false;
   game.entities.EntityManager.player.EquipSword();
   _root.trc("reset");
}
function Strike($type)
{
   game.Controls.Strike($type);
}
function ReadySuperSlash() /*: 2 */
{
   superSlashReady = true;
   com.greensock.TweenLite.to(char, 0, {tint: 16777215});
   com.greensock.TweenLite.to(char, 0.1, {tint: null});
}
baseGround = 2755;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_Landing";
roomNo = 0;
var keyDown = false;
var superSlashStart = false;
var superSlashReady = false;
var swings = 0;
var swordEquipped = false;
var savedCharEOF;
var savedAvatarEOF;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var lso = SharedObject.getLocal("Char", "/");
lso.data[_root.desc + "xPos"] = char._x;
lso.data[_root.desc + "yPos"] = char._y;
_root.loadSceneChars(0);
if(!char.avatar.checkEvent("LSLanded"))
{
   this.onEnterFrame = function()
   {
      ChaseCam();
   };
}
