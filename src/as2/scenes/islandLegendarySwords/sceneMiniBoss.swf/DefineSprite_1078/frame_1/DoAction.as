function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init() /*: 5 */
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   if(!char.avatar.checkEvent("LSMiniBoss"))
   {
      if(!char.avatar.checkEvent("LSCliffs"))
      {
         char.avatar.completeEvent("LSCliffs");
      }
      enemiesS1.push(game.entities.EntityManager.NewEnemy(new game.entities.MiniBossRock(char1)));
      rBat._visible = false;
      exitHitArea._visible = false;
      game.gui.PlayerHUD.refresh = true;
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, enemiesS1);
   }
   else
   {
      char1.avatar.gotoAndStop("rubbish");
      char1.onEnterFrame = null;
      char1.avatar.onEnterFrame = null;
      rBat._visible = false;
      exitHitArea._visible = true;
      swordStone.gotoAndStop("end");
      swordStone.stone.gotoAndStop("out");
   }
   game.gui.PlayerHUD.Init();
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal1, 5));
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal2, 5));
}
function init2() /*: 3 */
{
   InitObjects();
   if(char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245, "Store"))
   {
      _root.trc("EquipSword!");
      game.entities.EntityManager.player.EquipSword();
      game.Controls.InitKeys();
      game.gui.PlayerHUD.ShowHUD();
   }
   if(!char.avatar.checkEvent("LSMiniBoss"))
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(walkTarg);
      walkTarg.targetFunction = function()
      {
         game.entities.MiniBossRock.__instance.Init();
      };
      swordClick.onRelease = function()
      {
         char.clickClipTarget(swordClick);
      };
      swordClick.targetFunction = function()
      {
         var _loc2_ = _root.camera.scene.attachMovie("LightningStrike", String("lightningStrike"), _root.camera.scene.getNextHighestDepth());
         _loc2_._x = char._x + 90;
         _loc2_._y = char._y - 90;
         char.avatar.completeEvent("LSMiniBoss");
         char.avatar.completeEvent("LSSword2");
         swordStone.stone.gotoAndStop("out");
         swordClick._visible = false;
         char.avatar.getItem(3246, "Store");
         game.gui.PlayerHUD.GetSword2();
         game.gui.SwordSelection.SelectSword(1);
         game.gui.PlayerHUD.ToolTip("newSword", 4);
         exitHitArea._visible = true;
         char.action("sword");
      };
      swordClick.onRollOver = _root.useArrow;
      swordClick._visible = false;
   }
   else
   {
      char._x = 205;
   }
   if(game.gui.SwordSelection.checkItem(3246, "Store"))
   {
      hideSword = true;
   }
}
function LightningStrike($x, $y) /*: 4 3 2 */
{
   spark = _root.camera.scene.attachMovie("HitSpark2", String("spark" + s), _root.camera.scene.getNextHighestDepth());
   spark._x = $x;
   spark._y = $y;
   fx.FullScreen.shake(true, _root.camera.scene, [-10, 10], 0.05, true);
   game.Controls.Sparks(3, $x, $y);
}
function EnemyDestroyed()
{
}
function BatRun() /*: 7 */
{
   function EndRun()
   {
      panChar = char;
      if(hideSword == false)
      {
         _root.manualSay(char, "A second sword!");
         _root.camera.scene.swordClick._visible = true;
      }
      else
      {
         exitHitArea._visible = true;
         char.avatar.completeEvent("LSMiniBoss");
      }
      rBat._visible = false;
   }
   function CheckSword()
   {
      if(rBat.hitTest(swordStone) && swordStoneHit == false)
      {
         swordStone.play();
         swordStoneHit = true;
      }
   }
   if(game.entities.MiniBossRock.__instance.char._xscale == 100)
   {
      rBat._x = game.entities.MiniBossRock.__instance.char._x + 175;
   }
   else
   {
      rBat._x = game.entities.MiniBossRock.__instance.char._x - 175;
   }
   rBat._y = game.entities.MiniBossRock.__instance.char._y;
   rBat._visible = true;
   panChar = rBat;
   com.greensock.TweenLite.to(rBat, 2.5, {_x: batExit._x, _y: batExit._y, onComplete: EndRun, onUpdate: CheckSword, ease: com.greensock.easing.Linear.easeNone});
   var swordStoneHit = false;
}
function FocusCamera($mc)
{
   _root.takeClick._visible = true;
   panChar = $mc;
}
function ResetCamera()
{
   _root.takeClick._visible = false;
   panChar = char;
}
function InitObjects()
{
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
baseGround = 1543;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_MiniBoss";
roomNo = 0;
var keyDown = false;
var superSlashStart = false;
var superSlashReady = false;
var swings = 0;
var swordEquipped = false;
var hideSword = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var lso = SharedObject.getLocal("Char", "/");
lso.data[_root.desc + "xPos"] = char._x;
lso.data[_root.desc + "yPos"] = char._y;
var enemiesS1 = [];
_root.loadSceneChars(0);
