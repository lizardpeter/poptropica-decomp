function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char1.avatar.nextFrame();
   char1.checkHits = true;
   char1.baseGround = baseGround;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char2.avatar.nextFrame();
   char2.checkHits = true;
   char2.baseGround = baseGround;
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char3.avatar.nextFrame();
   char3.checkHits = true;
   char3.baseGround = baseGround;
   _root.nextFrame();
}
function init() /*: 8 */
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   if(!char.avatar.checkEvent("LSRockyTerrain"))
   {
      _loc1_ = [];
      _loc2_ = [];
      _loc3_ = [];
      _loc1_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBasic(char1)));
      _loc1_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char2)));
      _loc1_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char3)));
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.MiniBossLaser(char4)));
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: sizeGuide._x + 1350, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc1_);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: sizeGuide._x + 2100, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc2_);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc3_);
      game.util.SceneSegment.ActivateSegment(0);
      game.gui.PlayerHUD.refresh = true;
   }
   else
   {
      char1._visible = false;
      char1.onEnterFrame = null;
      char1.avatar.onEnterFrame = null;
      char2._visible = false;
      char2.onEnterFrame = null;
      char2.avatar.onEnterFrame = null;
      char3._visible = false;
      char3.onEnterFrame = null;
      char3.avatar.onEnterFrame = null;
      char4.onEnterFrame = null;
      char4.avatar.onEnterFrame = null;
      char4.avatar.gotoAndStop("rubbish");
      segWalla.id = null;
      segWalla.funcName = null;
      segWalla._visible = false;
      segWall2.id = null;
      segWall2.funcName = null;
      segWall2._visible = false;
   }
   rBat._visible = false;
   game.gui.PlayerHUD.Init();
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal1, 5));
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
   if(!char.avatar.checkEvent("LSRockyTerrain"))
   {
      _root.manualSay(char, "This will be a chance\nto try out my new sword!");
   }
}
function EnemyDestroyed()
{
   _root.trc("ENEMY DESTROYED! : " + game.entities.EntityManager.enemiesDestroyed + " : " + game.util.SceneSegment.segments[game.util.SceneSegment.currentSeg].npcs.length);
   if(game.entities.EntityManager.enemiesDestroyed >= game.util.SceneSegment.segments[game.util.SceneSegment.currentSeg].npcs.length)
   {
      game.entities.EntityManager.enemiesDestroyed = 0;
      game.util.SceneSegment.currentSeg++;
      if(game.util.SceneSegment.currentSeg < game.util.SceneSegment.segments.length)
      {
         _root.trc("NEXT SEGMENT!");
         game.util.SceneSegment.ActivateSegment(game.util.SceneSegment.currentSeg);
         if(game.util.SceneSegment.currentSeg == 1)
         {
            _global.setTimeout(this, "comment", 1000);
         }
         if(game.util.SceneSegment.currentSeg == 2)
         {
            game.gui.GoArrow.Go("right");
            _root.trc("SCENE FINISHED!");
            char.avatar.completeEvent("LSRockyTerrain");
         }
      }
      else
      {
         game.gui.GoArrow.Go("right");
         _root.trc("SCENE FINISHED!");
         char.avatar.completeEvent("LSRockyTerrain");
      }
   }
}
function comment()
{
   game.Controls.KillKeys();
   _root.manualSay(char, "That was easy! ...\nI wonder what that rumbling sound is?");
   game.util.Camera.DelayedFocusCamera(char4, 4, 4, "BossComment", "CueBat");
   ResetSword();
}
function BossComment()
{
   _root.manualSay(char, "Another large robot\nbut with lasers for eyes!\nI better be cautious!");
   segWalla.id = null;
   segWalla.funcName = null;
   segWalla._visible = false;
   game.Controls.keyListener = {};
   game.Controls.InitKeys();
}
function CueBat()
{
   rBat._visible = true;
   rBat.play();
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
baseGround = 1116;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_RockyTerrain";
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
_root.loadSceneChars(3);
var rBarriers = [rBarrier];
