function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init() /*: 7 */
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   if(!char.avatar.checkEvent("LSCaveContinued"))
   {
      _loc2_ = [];
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBatCyclops(char1)));
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBat(char2)));
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBat(char3)));
      char2._visible = false;
      char3._visible = false;
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc2_);
      game.util.SceneSegment.ActivateSegment(0);
      _root.trc("activating bats!");
      exitClick._visible = false;
   }
   else
   {
      bats._visible = false;
      bats2._visible = false;
      char1._visible = false;
      char2._visible = false;
      char3._visible = false;
   }
}
function init2()
{
   InitObjects();
   if(char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245))
   {
      game.entities.EntityManager.player.EquipSword();
      game.gui.PlayerHUD.Init();
      game.gui.PlayerHUD.ShowHUD();
   }
   else
   {
      game.gui.PlayerHUD.Init();
   }
   bats.play();
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal1, 5));
   if(!char.avatar.checkEvent("LSSword1") || !game.gui.SwordSelection.checkItem(3245))
   {
      swordHit.onEnterFrame = function()
      {
         if(this.hitTest(game.entities.EntityManager.player.char))
         {
            game.gui.PlayerHUD.ToolTip("sword1", 5);
            delete this.onEnterFrame;
         }
      };
   }
   if(!char.avatar.checkEvent("LSCaveCEnter"))
   {
      _root.manualSay(char, "Wow all of these bats\nare in a hurry.\nI wonder what has them spooked.");
      char.avatar.completeEvent("LSCaveCEnter");
   }
}
function InitObjects()
{
   if(!char.avatar.checkEvent("LSSword1") && !game.gui.SwordSelection.checkItem(3245, "Store"))
   {
      sword.onRollOver = _root.useArrow;
      sword.onRelease = function()
      {
         char.clickClipTarget(sword);
      };
      sword.targetFunction = function()
      {
         char.avatar.getItem(3245, "Store");
         char.avatar.getItem(3003, "Store");
         char.avatar.getItem(3017, "Store");
         char.avatar.getItem(3018, "Store");
         char.avatar.getItem(3044, "Store");
         if(char.avatar.gender == 1)
         {
            char.avatar.getItem(3032, "Store");
            char.avatar.getItem(3104, "Store");
            char.avatar.getItem(3106, "Store");
            char.avatar.getItem(3111, "Store");
         }
         else
         {
            char.avatar.getItem(3031, "Store");
            char.avatar.getItem(3105, "Store");
            char.avatar.getItem(3107, "Store");
            char.avatar.getItem(3112, "Store");
         }
         game.gui.PlayerHUD.playerHUD.swords.menu.swordDisplay.SortAndDisplay();
         sword._visible = false;
         char.action("sword");
         game.entities.EntityManager.player.EquipSword();
         swordInStone.play();
         char.avatar.completeEvent("LSSword1");
         game.gui.PlayerHUD.ShowHUD();
         game.gui.PlayerHUD.ToolTip("sword", 6);
         crystalHit.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               game.gui.PlayerHUD.ToolTip("crystal1", 5);
               delete this.onEnterFrame;
            }
         };
         storeHit.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               game.gui.PlayerHUD.ToolTip("store", 5);
               game.gui.PlayerHUD.ShowSwords();
               char.avatar.completeEvent("LSStoreHit");
               delete this.onEnterFrame;
            }
         };
         performanceHit.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               game.gui.PlayerHUD.ToolTip("performance", 5);
               delete this.onEnterFrame;
            }
         };
      };
   }
   else
   {
      swordInStone.gotoAndStop("empty");
      exitClick._visible = true;
   }
   if(!game.gui.SwordSelection.checkItem(3243, "Store"))
   {
      skull.onRollOver = _root.useArrow;
      skull.onRelease = function()
      {
         char.clickClipTarget(skull);
      };
      skull.targetFunction = function()
      {
         skull._visible = false;
         char.avatar.completeEvent("LSSkull");
         char.avatar.getItem(3243, "Store");
         _root.pickedItem = 3243;
         _root.popup("getcard.swf");
      };
   }
   else
   {
      skull._visible = false;
   }
}
function HurtTooltip()
{
   if(char.avatar.checkEvent("LSCrystalHit"))
   {
      game.gui.PlayerHUD.ToolTip("crystal3", 5);
   }
   else
   {
      game.util.Camera.FocusCamera(crystal1, 4);
      game.gui.PlayerHUD.ToolTip("crystal3a", 5);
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
baseGround = 1548;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_CaveContinued";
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
