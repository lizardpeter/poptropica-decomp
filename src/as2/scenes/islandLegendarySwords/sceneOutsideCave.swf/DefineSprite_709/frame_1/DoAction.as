function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char1.avatar.nextFrame();
   char1.checkHits = true;
   char1.baseGround = baseGround;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char2.avatar.nextFrame();
   char2.checkHits = true;
   char2.baseGround = baseGround;
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char3.avatar.nextFrame();
   char3.checkHits = true;
   char3.baseGround = baseGround;
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char4.avatar.nextFrame();
   char4.checkHits = true;
   char4.baseGround = baseGround;
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char5.avatar.nextFrame();
   char5.checkHits = true;
   char5.baseGround = baseGround;
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char6.avatar.nextFrame();
   char6.checkHits = true;
   char6.baseGround = baseGround;
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char7.avatar.nextFrame();
   char7.checkHits = true;
   char7.baseGround = baseGround;
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char8.avatar.nextFrame();
   char8.checkHits = true;
   char8.baseGround = baseGround;
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot2", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char9.avatar.nextFrame();
   char9.checkHits = true;
   char9.baseGround = baseGround;
   char10.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char10.avatar.nextFrame();
   char10.checkHits = true;
   char10.baseGround = baseGround;
   char11.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot3", 1, 1, 1, 1, 1, "LSword_robot3", 1);
   char11.avatar.nextFrame();
   char11.checkHits = true;
   char11.baseGround = baseGround;
   char12.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot3", 1, 1, 1, 1, 1, "LSword_robot3", 1);
   char12.avatar.nextFrame();
   char12.checkHits = true;
   char12.baseGround = baseGround;
   _root.nextFrame();
}
function init() /*: 11 */
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   if(!char.avatar.checkEvent("LSOutSideCave"))
   {
      _loc5_ = [];
      _loc4_ = [];
      _loc3_ = [];
      _loc6_ = [];
      _loc5_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBasic(char1)));
      _loc5_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBasic(char2)));
      _loc4_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char3)));
      _loc4_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBasic(char4)));
      _loc4_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBasic(char5)));
      _loc3_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char6)));
      _loc3_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotBasic(char7)));
      _loc3_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char8)));
      _loc3_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char10)));
      _loc6_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotMissle(char11)));
      _loc6_.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotMissle(char12)));
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: sizeGuide._x + 1200, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc5_);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: sizeGuide._x + 2555, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc4_);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: sizeGuide._x + 4300, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc3_);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, _loc6_);
      game.util.SceneSegment.ActivateSegment(0);
      exitHitArea._visible = false;
      exitHitArea2._visible = false;
      char1._xscale = -char1.charScale;
      dialog1hit.onEnterFrame = function()
      {
         if(this.hitTest(game.entities.EntityManager.player.char))
         {
            game.dialogs.OutsideCave.Dialog1();
            caveExit._visible = false;
            delete this.onEnterFrame;
         }
      };
      focusMissiles.onEnterFrame = function()
      {
         if(this.hitTest(game.entities.EntityManager.player.char))
         {
            game.util.Camera.FocusCamera(cam2, 3, "MissileComment");
            _root.camera.scene.char.onEnterFrame = game.util.Camera.savedCharOEF;
            _root.camera.scene.char.avatar.onEnterFrame = game.util.Camera.savedAvatarOEF;
            delete this.onEnterFrame;
         }
      };
      char9._visible = false;
      char9.onEnterFrame = null;
      char9.avatar.onEnterFrame = null;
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
      char4._visible = false;
      char4.onEnterFrame = null;
      char4.avatar.onEnterFrame = null;
      char5._visible = false;
      char5.onEnterFrame = null;
      char5.avatar.onEnterFrame = null;
      char6._visible = false;
      char6.onEnterFrame = null;
      char6.avatar.onEnterFrame = null;
      char7._visible = false;
      char7.onEnterFrame = null;
      char7.avatar.onEnterFrame = null;
      char8._visible = false;
      char8.onEnterFrame = null;
      char8.avatar.onEnterFrame = null;
      char9._visible = false;
      char9.onEnterFrame = null;
      char9.avatar.onEnterFrame = null;
      char10._visible = false;
      char10.onEnterFrame = null;
      char10.avatar.onEnterFrame = null;
      char11._visible = false;
      char11.onEnterFrame = null;
      char11.avatar.onEnterFrame = null;
      char12._visible = false;
      char12.onEnterFrame = null;
      char12.avatar.onEnterFrame = null;
      rBat._visible = false;
      animals._visible = false;
      segWall1.id = null;
      segWall1.funcName = null;
      segWall1._visible = false;
      segWall2.id = null;
      segWall2.funcName = null;
      segWall2._visible = false;
      segWall3.id = null;
      segWall3.funcName = null;
      segWall3._visible = false;
   }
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
   rBat.play();
   animals.play();
}
function RobotsAttack()
{
   _root.manualSay(char, "It's an invasion!\nI need to stop them!");
}
function MissileComment()
{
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
         if(game.util.SceneSegment.currentSeg == 1)
         {
            _root.manualSay(char, "That was too easy.\nBring it on!");
            caveExit._visible = true;
         }
         _root.trc("NEXT SEGMENT!");
         game.util.SceneSegment.ActivateSegment(game.util.SceneSegment.currentSeg);
         game.gui.GoArrow.Go("right");
      }
      else
      {
         _root.trc("SCENE FINISHED!");
         game.gui.GoArrow.Go("right");
         exitHitArea._visible = true;
         exitHitArea2._visible = true;
         char.avatar.completeEvent("LSOutSideCave");
      }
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
baseGround = 1043;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_OutsideCave";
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
char11.isCreature = true;
char12.isCreature = true;
_root.loadSceneChars(12);
var rBarriers = [rBarrier1, rBarrier2, rBarrier3, rBarrier4, rBarrier5];
