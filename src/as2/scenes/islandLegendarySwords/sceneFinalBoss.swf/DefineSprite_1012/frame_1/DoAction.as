function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init() /*: 8 */
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   if(!char.avatar.checkEvent("LSFinalBoss"))
   {
      if(!char.avatar.checkEvent("LSSpiderForest"))
      {
         char.avatar.completeEvent("LSSpiderForest");
      }
      _loc3_ = [];
      gBoss = new game.entities.FinalBoss(boss);
      _loc3_.push(game.entities.EntityManager.NewEnemy(gBoss));
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc3_);
      game.util.SceneSegment.ActivateSegment(0);
      game.gui.PlayerHUD.refresh = true;
      ship._visible = false;
   }
   else
   {
      ship.gotoAndStop("land");
      ship.rocket.door.gotoAndStop("doorOpen");
      ship.rocket.landingGear.gotoAndStop("land");
      boss._visible = false;
   }
   game.gui.PlayerHUD.Init();
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal1, 3));
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal2, 2));
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal3, 2));
   mp1.totalHits = 0;
   mp2.totalHits = 0;
   if(!char.avatar.checkEvent("LSFinalBoss"))
   {
      bossHit.onEnterFrame = function()
      {
         if(this.hitTest(game.entities.EntityManager.player.char))
         {
            _root.takeClick._visible = true;
            Comment1();
            delete this.onEnterFrame;
         }
      };
   }
}
function init2()
{
   if(char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245, "Store"))
   {
      _root.trc("Equip Sword!");
      game.entities.EntityManager.player.EquipSword();
      game.Controls.InitKeys();
      game.gui.PlayerHUD.ShowHUD();
   }
   else
   {
      _root.trc("Sword Not Found Yet!");
   }
   gPlatformUpdate = this.createEmptyMovieClip("platformUpdater", this.getNextHighestDepth());
   gPlatformUpdate.onEnterFrame = Delegate.create(this, update);
   if(!char.avatar.checkEvent("LSFinalBoss"))
   {
      shipPlat1 = sPlat1.id;
      shipPlat2 = sPlat2.id;
      shipPlat3 = sPlat3.id;
      shipPlat4 = sPlat4.id;
      shipPlat5 = sPlat5.id;
      doorPlat = dPlat.id;
      sPlat1.id = null;
      sPlat2.id = null;
      sPlat3.id = null;
      sPlat4.id = null;
      sPlat5.id = null;
      dPlat.id = null;
   }
   else
   {
      alreadyLanded = true;
      doorPlat = dPlat.id;
      dPlat.id = null;
      shipDoorClick.onRollOver = _root.useArrow;
      shipDoorClick.onRelease = function()
      {
         char.clickClipTarget(shipDoorClick);
         _root.manualSay(char, "I'll find you E.Vile.");
         ReadyDoor();
      };
      shipDoorClick.targetFunction = function()
      {
         char._visible = false;
         doorFG._visible = false;
         ship.rocket.door.play();
      };
   }
   doorFG._visible = false;
}
function Comment1()
{
   _root.takeClick._visible = true;
   _root.manualSay(char, "Phew!\nGood thing that robot\n isn't working.");
   game.Controls.KillKeys();
   game.util.Camera.DelayedFocusCamera(char, 0, 4, "Comment2");
   ResetSword();
}
function Comment2()
{
   game.Controls.keyListener = {};
   game.Controls.InitKeys();
   game.entities.FinalBoss.ActivateStatic();
}
function Comment3()
{
   _root.manualSay(char, "...eep.");
}
function LandShip()
{
   _root.takeClick._visible = true;
   _root.camera.scene.ship.rocket2._visible = false;
   _root.camera.scene.ship._visible = true;
   _root.camera.scene.ship.play();
   panChar = chaseCam;
   this.onEnterFrame = function()
   {
      ChaseCam();
   };
}
function ChaseCam() /*: 3 */
{
   com.greensock.TweenLite.to(chaseCam, 0.25, {_x: ship._x + ship.rocket._x, _y: ship._y + ship.rocket._y + 75});
}
function ShipPlats()
{
   _root.takeClick._visible = false;
   panChar = char;
   _root.manualSay(char, "Ready for lift off!");
   delete this.onEnterFrame;
   sPlat1.id = shipPlat1;
   sPlat2.id = shipPlat2;
   sPlat3.id = shipPlat3;
   sPlat4.id = shipPlat4;
   sPlat5.id = shipPlat5;
   shipDoorClick.onRollOver = _root.useArrow;
   shipDoorClick.onRelease = function()
   {
      char.clickClipTarget(shipDoorClick);
      _root.manualSay(char, "I'll find you E.Vile.");
      ReadyDoor();
   };
   shipDoorClick.targetFunction = function()
   {
      char._visible = false;
      doorFG._visible = false;
      ship.rocket.door.play();
   };
}
function ReadyDoor()
{
   doorFG._visible = true;
   dPlat.id = doorPlat;
}
function LiftOff()
{
   this.onEnterFrame = function()
   {
      ChaseCam();
   };
   panChar = chaseCam;
   ship.gotoAndPlay("liftOff");
}
function BlastOff()
{
   delete this.onEnterFrame;
   ship.rocket.mainEngine.gotoAndStop(2);
}
function update()
{
   mp1._y += gPlatform1VY;
   mp2._y += gPlatform2VY;
   if(!mp1.off)
   {
      gPlatform1VY += GRAVITY;
   }
   if(!mp2.off)
   {
      gPlatform2VY += GRAVITY;
   }
   if(mp1._y >= LAVA_SOURCE_Y && !mp1.off)
   {
      if(gPlatform1Drop)
      {
         gPlatform1Drop = false;
      }
      if(mp1.totalHits >= MAX_PLATFORM_HITS)
      {
         mp1._y = LAVA_SOURCE_Y;
         mp1.off = true;
         gPlatform1VY = 0;
         lava1.end();
      }
      else if(char.currentHit == mp1)
      {
         gPlatform1VY = LOW_PRESSURE + utils.Utils.getRandomNumber(-LOW_PRESSURE_RANGE, LOW_PRESSURE_RANGE);
         gPlatform1Pressure += 1;
         if(gPlatform1Pressure >= MAX_PRESSURE)
         {
            gPlatform1Pressure = 0;
            gPlatform1Drop = true;
            gPlatform1VY = HIGH_PRESSURE;
         }
      }
      else
      {
         gPlatform1VY = NORMAL_PRESSURE + utils.Utils.getRandomNumber(-NORMAL_PRESSURE_RANGE, NORMAL_PRESSURE_RANGE);
      }
   }
   if(mp2._y >= LAVA_SOURCE_Y && !mp2.off)
   {
      if(gPlatform2Drop)
      {
         gPlatform2Drop = false;
      }
      if(mp2.totalHits >= MAX_PLATFORM_HITS)
      {
         mp2._y = LAVA_SOURCE_Y;
         mp2.off = true;
         gPlatform2VY = 0;
         lava2.end();
      }
      else if(char.currentHit == mp2)
      {
         gPlatform2VY = LOW_PRESSURE + utils.Utils.getRandomNumber(-LOW_PRESSURE_RANGE, LOW_PRESSURE_RANGE);
         gPlatform2Pressure += 1;
         if(gPlatform2Pressure >= MAX_PRESSURE)
         {
            gPlatform2Pressure = 0;
            gPlatform2Drop = true;
            gPlatform2VY = HIGH_PRESSURE;
         }
      }
      else
      {
         gPlatform2VY = NORMAL_PRESSURE + utils.Utils.getRandomNumber(-NORMAL_PRESSURE_RANGE, NORMAL_PRESSURE_RANGE);
      }
   }
   if(gPlatform1Drop && !mp1.off)
   {
      if(checkPlatformHits(mp1, gPlatform1VY))
      {
         gPlatform1Drop = false;
      }
   }
   if(gPlatform2Drop && !mp2.off)
   {
      if(checkPlatformHits(mp2, gPlatform2VY))
      {
         gPlatform2Drop = false;
      }
   }
}
function checkPlatformHits(platform, velocity)
{
   if(gBoss.__get__hit().hitTest(platform))
   {
      _loc2_ = false;
      if(platform._name == "mp1")
      {
         _loc2_ = true;
      }
      if(velocity > 0)
      {
         if(gBoss.hitFromAbove(platform, _loc2_))
         {
            platform.totalHits++;
         }
      }
      else if(gBoss.hitFromBelow(platform, _loc2_))
      {
         platform.totalHits++;
      }
      return true;
   }
   return false;
}
function animationComplete(animation)
{
   gBoss.animationComplete(animation);
}
function EnemyDestroyed()
{
   char.avatar.completeEvent("LSFinalBoss");
}
function getFunction()
{
   _root.popup("LegendarySwords/ls_win.swf", true, false, true);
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
baseGround = 1540;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_FinalBoss";
roomNo = 0;
var keyDown = false;
var superSlashStart = false;
var superSlashReady = false;
var swings = 0;
var swordEquipped = false;
var gBoss;
var MAX_PLATFORM_HITS = 3;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var lso = SharedObject.getLocal("Char", "/");
lso.data[_root.desc + "xPos"] = char._x;
lso.data[_root.desc + "yPos"] = char._y;
var shipPlat1;
var shipPlat2;
var shipPlat3;
var shipPlat4;
var shipPlat5;
var doorPlat;
var alreadyLanded = false;
_root.loadSceneChars(0);
var gPlatformUpdate;
var gPlatform1VY = 0;
var gPlatform2VY = 0;
var gPlatform1Pressure = 0;
var gPlatform2Pressure = 0;
var gPlatform1Drop = false;
var gPlatform2Drop = false;
var GRAVITY = 1;
var LAVA_SOURCE_Y = 975;
var NORMAL_PRESSURE = -10;
var HIGH_PRESSURE = -24;
var LOW_PRESSURE = -5;
var MAX_PRESSURE = 5;
var LOW_PRESSURE_RANGE = 2;
var NORMAL_PRESSURE_RANGE = 5;
