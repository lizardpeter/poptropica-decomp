function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1._visible = false;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char2.avatar.nextFrame();
   char2.checkHits = true;
   char2.baseGround = baseGround;
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char3.avatar.nextFrame();
   char3.checkHits = true;
   char3.baseGround = baseGround;
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char4.avatar.nextFrame();
   char4.checkHits = true;
   char4.baseGround = baseGround;
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char5.avatar.nextFrame();
   char5.checkHits = true;
   char5.baseGround = baseGround;
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char6.avatar.nextFrame();
   char6.checkHits = true;
   char6.baseGround = baseGround;
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char7.avatar.nextFrame();
   char7.checkHits = true;
   char7.baseGround = baseGround;
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 0, "casual", 1, 1, "LSword_robot1", 1, 1, 3, 1, 1, "LSword_robot1", 1);
   char8.avatar.nextFrame();
   char8.checkHits = true;
   char8.baseGround = baseGround;
   _root.nextFrame();
}
function init() /*: 6 */
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   if(!char.avatar.checkEvent("LSCliffs"))
   {
      if(!char.avatar.checkEvent("LSCliffsBoss"))
      {
         enemiesS1.push(game.entities.EntityManager.NewEnemy(new game.entities.MiniBossMissile(char9)));
      }
      enemiesS2.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char2)));
      enemiesS2.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char3)));
      enemiesS2.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char4)));
      enemiesS3.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char5)));
      enemiesS3.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char6)));
      enemiesS3.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char7)));
      enemiesS3.push(game.entities.EntityManager.NewEnemy(new game.entities.RobotLaser(char8)));
      game.entities.EntityManager.InitEntities();
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, enemiesS1);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, enemiesS2);
      game.util.SceneSegment.AddSegment({left: sizeGuide._x, right: Math.round(sizeGuide._width) + sizeGuide._x, up: sizeGuide._y, down: Math.round(sizeGuide._height) + sizeGuide._y}, enemiesS3);
      if(!char.avatar.checkEvent("LSCliffsBoss"))
      {
         game.util.SceneSegment.ActivateSegment(0);
      }
      else
      {
         game.util.SceneSegment.ActivateSegment(1);
         vine1.play();
         rockHit1.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               rock1.play();
               delete this.onEnterFrame;
            }
         };
         rockHit2.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               rock2.play();
               delete this.onEnterFrame;
            }
         };
         rockHit7.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               rock7.play();
               delete this.onEnterFrame;
            }
         };
      }
      char2._xscale = -char2.charScale;
      char5._xscale = -char5.charScale;
      char7._xscale = -char7.charScale;
      char8._xscale = -char8.charScale;
      char9._xscale = -char9._xscale;
      char2._visible = false;
      char3._visible = false;
      vine1hit.id = null;
      vine1hit.funcName = null;
      vine2hit.id = null;
      vine2hit.funcName = null;
      vine3hit.id = null;
      vine3hit.funcName = null;
      if(!char.avatar.checkEvent("LSCliffsBoss"))
      {
         batHit.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               game.util.Camera.FocusCamera(cam1, 4, "Comment1");
               rBat.play();
               delete this.onEnterFrame;
            }
         };
      }
      else
      {
         char2._visible = true;
         char3._visible = true;
         rBat._visible = false;
         char9.avatar.gotoAndStop("rubbish");
         char9.onEnterFrame = null;
         char9.avatar.onEnterFrame = null;
      }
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
      char9.onEnterFrame = null;
      char9.avatar.onEnterFrame = null;
      char9.avatar.gotoAndStop("rubbish");
      rBat._visible = false;
      panVines = false;
      vine1.play();
      vine2.play();
      vine3.play();
   }
   game.gui.PlayerHUD.Init();
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal1, 5));
}
function init2()
{
   InitObjects();
   if(char.avatar.checkEvent("LSSword1") || SwordSelection.checkItem(3245, "Store"))
   {
      game.entities.EntityManager.player.EquipSword();
      game.Controls.InitKeys();
      game.gui.PlayerHUD.ShowHUD();
   }
}
function Comment1()
{
   _root.manualSay(char, "That thing is huge!");
}
function Comment2()
{
   _root.manualSay(char, "Looks like I need to climb\n those vines to get to the top!");
}
function EnemyDestroyed()
{
   _root.trc("ENEMY DESTROYED! : " + game.entities.EntityManager.enemiesDestroyed + " : " + game.util.SceneSegment.segments[game.util.SceneSegment.currentSeg].npcs.length);
   if(game.entities.EntityManager.enemiesDestroyed >= game.util.SceneSegment.segments[game.util.SceneSegment.currentSeg].npcs.length)
   {
      game.entities.EntityManager.enemiesDestroyed = 0;
      game.util.SceneSegment.currentSeg++;
      switch(game.util.SceneSegment.currentSeg)
      {
         case 1:
            char2._visible = true;
            char3._visible = true;
            vine1.play();
            rockHit1.onEnterFrame = function()
            {
               if(this.hitTest(game.entities.EntityManager.player.char))
               {
                  rock1.play();
                  delete this.onEnterFrame;
               }
            };
            rockHit2.onEnterFrame = function()
            {
               if(this.hitTest(game.entities.EntityManager.player.char))
               {
                  rock2.play();
                  delete this.onEnterFrame;
               }
            };
            rockHit7.onEnterFrame = function()
            {
               if(this.hitTest(game.entities.EntityManager.player.char))
               {
                  rock7.play();
                  delete this.onEnterFrame;
               }
            };
            break;
         case 2:
            vine2.play();
            rockHit3.onEnterFrame = function()
            {
               if(this.hitTest(game.entities.EntityManager.player.char))
               {
                  rock3.play();
                  delete this.onEnterFrame;
               }
            };
            break;
      }
      if(game.util.SceneSegment.currentSeg < game.util.SceneSegment.segments.length)
      {
         _root.trc("NEXT SEGMENT!");
         game.util.SceneSegment.ActivateSegment(game.util.SceneSegment.currentSeg);
      }
      else
      {
         _root.trc("SCENE FINISHED!");
         vine3.play();
         rockHit4.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               rock4.play();
               delete this.onEnterFrame;
            }
         };
         rockHit5.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               rock5.play();
               delete this.onEnterFrame;
            }
         };
         rockHit6.onEnterFrame = function()
         {
            if(this.hitTest(game.entities.EntityManager.player.char))
            {
               rock6.play();
               delete this.onEnterFrame;
            }
         };
         char.avatar.completeEvent("LSCliffs");
      }
   }
}
function FocusCamera($mc)
{
   panChar = $mc;
   _root.takeClick._visible = true;
   var _loc2_ = _root.camera.scene.attachMovie("GoClimb", String("climbArrow" + random(9999)), _root.camera.scene.getNextHighestDepth());
   _loc2_._x = $mc._x;
   _loc2_._y = $mc._y;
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
baseGround = 2345;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_Cliffs";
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
char1.isCreature = true;
var enemiesS1 = [];
var enemiesS2 = [];
var enemiesS3 = [];
_root.loadSceneChars(8);
var rockComment = false;
var panVines = true;
