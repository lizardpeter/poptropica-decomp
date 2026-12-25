function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   uhohHit.onEnterFrame = function()
   {
      if(this.hitTest(game.entities.EntityManager.player.char))
      {
         _root.manualSay(char, "I have a bad feeling about this.");
         delete this.onEnterFrame;
      }
   };
}
function init2()
{
   game.gui.PlayerHUD.Init();
   if(char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245, "Store"))
   {
      game.entities.EntityManager.player.EquipSword();
      game.gui.PlayerHUD.ShowHUD();
   }
   batHit.onEnterFrame = function()
   {
      if(this.hitTest(game.entities.EntityManager.player.char))
      {
         bats.play();
         delete this.onEnterFrame;
      }
   };
   if(!char.avatar.checkEvent("LSCaveEnter"))
   {
      _root.manualSay(char, "This place sure is dark!");
      char.avatar.completeEvent("LSCaveEnter");
   }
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
baseGround = 1545;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_CaveEntrance";
roomNo = 0;
var keyDown = false;
var superSlashStart = false;
var superSlashReady = false;
var swings = 0;
var swordEquipped = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var lso = SharedObject.getLocal("Char", "/");
lso.data[_root.desc + "xPos"] = char._x;
lso.data[_root.desc + "yPos"] = char._y;
_root.loadSceneChars(0);
