function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   game.entities.EntityManager.SetPlayer(new game.entities.Player(char));
   var _loc2_;
   var _loc26_;
   var _loc23_;
   var _loc20_;
   var _loc17_;
   var _loc14_;
   var _loc11_;
   var _loc8_;
   var _loc5_;
   var _loc3_;
   var _loc27_;
   var _loc24_;
   var _loc21_;
   var _loc18_;
   var _loc15_;
   var _loc12_;
   var _loc9_;
   var _loc6_;
   var _loc4_;
   var _loc28_;
   var _loc25_;
   var _loc22_;
   var _loc19_;
   var _loc16_;
   var _loc13_;
   var _loc10_;
   var _loc7_;
   if(!char.avatar.checkEvent("LSSpiderForest"))
   {
      _loc2_ = [];
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.SpiderBotLarge(char1)));
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.SpiderBotLarge(char2)));
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.SpiderBotLarge(char3)));
      _loc2_.push(game.entities.EntityManager.NewEnemy(new game.entities.SpiderBotLarge(char4)));
      _loc26_ = new game.entities.SpiderBotSmall(spider1);
      _loc23_ = new game.entities.SpiderBotSmall(spider2);
      _loc20_ = new game.entities.SpiderBotSmall(spider3);
      _loc17_ = new game.entities.SpiderBotSmall(spider4);
      _loc14_ = new game.entities.SpiderBotSmall(spider5);
      _loc11_ = new game.entities.SpiderBotSmall(spider6);
      _loc8_ = new game.entities.SpiderBotSmall(spider7);
      _loc5_ = new game.entities.SpiderBotSmall(spider8);
      _loc3_ = new game.entities.SpiderBotSmall(spider9);
      _loc27_ = new game.entities.SpiderBotSmall(spider10);
      _loc24_ = new game.entities.SpiderBotSmall(spider11);
      _loc21_ = new game.entities.SpiderBotSmall(spider12);
      _loc18_ = new game.entities.SpiderBotSmall(spider13);
      _loc15_ = new game.entities.SpiderBotSmall(spider14);
      _loc12_ = new game.entities.SpiderBotSmall(spider15);
      _loc9_ = new game.entities.SpiderBotSmall(spider16);
      _loc6_ = new game.entities.SpiderBotSmall(spider17);
      _loc4_ = new game.entities.SpiderBotSmall(spider18);
      _loc28_ = new game.entities.SpiderBotSmall(spider19);
      _loc25_ = new game.entities.SpiderBotSmall(spider20);
      _loc22_ = new game.entities.SpiderBotSmall(spider21);
      _loc19_ = new game.entities.SpiderBotSmall(spider22);
      _loc16_ = new game.entities.SpiderBotSmall(spider23);
      _loc13_ = new game.entities.SpiderBotSmall(spider24);
      _loc10_ = new game.entities.SpiderBotSmall(spider25);
      _loc7_ = new game.entities.SpiderBotSmall(spider26);
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc26_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc23_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc20_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc17_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc14_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc11_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc8_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc5_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc3_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc27_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc24_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc21_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc18_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc15_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc12_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc9_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc6_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc4_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc28_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc25_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc22_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc19_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc16_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc13_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc10_));
      _loc2_.push(game.entities.EntityManager.NewEnemy(_loc7_));
      game.entities.SpiderManager.AddSpiderTrap(_loc26_,sHit1);
      game.entities.SpiderManager.AddSpiderTrap(_loc23_,sHit2);
      game.entities.SpiderManager.AddSpiderTrap(_loc20_,sHit3);
      game.entities.SpiderManager.AddSpiderTrap(_loc17_,sHit4);
      game.entities.SpiderManager.AddSpiderTrap(_loc14_,sHit5);
      game.entities.SpiderManager.AddSpiderTrap(_loc11_,sHit6);
      game.entities.SpiderManager.AddSpiderTrap(_loc8_,sHit7);
      game.entities.SpiderManager.AddSpiderTrap(_loc5_,sHit8);
      game.entities.SpiderManager.AddSpiderTrap(_loc3_,sHit9);
      game.entities.SpiderManager.AddSpiderTrap(_loc27_,sHit10);
      game.entities.SpiderManager.AddSpiderTrap(_loc24_,sHit11);
      game.entities.SpiderManager.AddSpiderTrap(_loc21_,sHit12);
      game.entities.SpiderManager.AddSpiderTrap(_loc18_,sHit13);
      game.entities.SpiderManager.AddSpiderTrap(_loc15_,sHit14);
      game.entities.SpiderManager.AddSpiderTrap(_loc12_,sHit15);
      game.entities.SpiderManager.AddSpiderTrap(_loc9_,sHit16);
      game.entities.SpiderManager.AddSpiderTrap(_loc6_,sHit17);
      game.entities.SpiderManager.AddSpiderTrap(_loc4_,sHit18);
      game.entities.SpiderManager.AddSpiderTrap(_loc28_,sHit19);
      game.entities.SpiderManager.AddSpiderTrap(_loc25_,sHit20);
      game.entities.SpiderManager.AddSpiderTrap(_loc22_,sHit21);
      game.entities.SpiderManager.AddSpiderTrap(_loc19_,sHit22);
      game.entities.SpiderManager.AddSpiderTrap(_loc16_,sHit23);
      game.entities.SpiderManager.AddSpiderTrap(_loc13_,sHit24);
      game.entities.SpiderManager.AddSpiderTrap(_loc10_,sHit25);
      game.entities.SpiderManager.AddSpiderTrap(_loc7_,sHit26);
      sManager = new game.entities.SpiderManager();
      game.util.SceneSegment.AddSegment({left:sizeGuide._x,right:Math.round(sizeGuide._width) + sizeGuide._x,up:sizeGuide._y,down:Math.round(sizeGuide._height) + sizeGuide._y},_loc2_);
      game.util.SceneSegment.ActivateSegment(0);
      spidersHit.onEnterFrame = function()
      {
         if(this.hitTest(game.entities.EntityManager.player.char))
         {
            game.util.Camera.FocusCamera(cam1,2.5,"Comment1");
            delete this.onEnterFrame;
         }
      };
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
      spider1._visible = false;
      spider1.onEnterFrame = null;
      spider1.avatar.onEnterFrame = null;
      spider2._visible = false;
      spider2.onEnterFrame = null;
      spider2.avatar.onEnterFrame = null;
      spider3._visible = false;
      spider3.onEnterFrame = null;
      spider3.avatar.onEnterFrame = null;
      spider4._visible = false;
      spider4.onEnterFrame = null;
      spider4.avatar.onEnterFrame = null;
      spider5._visible = false;
      spider5.onEnterFrame = null;
      spider5.avatar.onEnterFrame = null;
      spider6._visible = false;
      spider6.onEnterFrame = null;
      spider6.avatar.onEnterFrame = null;
      spider7._visible = false;
      spider7.onEnterFrame = null;
      spider7.avatar.onEnterFrame = null;
      spider8._visible = false;
      spider8.onEnterFrame = null;
      spider8.avatar.onEnterFrame = null;
      spider9._visible = false;
      spider9.onEnterFrame = null;
      spider9.avatar.onEnterFrame = null;
      spider10._visible = false;
      spider10.onEnterFrame = null;
      spider10.avatar.onEnterFrame = null;
      spider11._visible = false;
      spider11.onEnterFrame = null;
      spider11.avatar.onEnterFrame = null;
      spider12._visible = false;
      spider12.onEnterFrame = null;
      spider12.avatar.onEnterFrame = null;
      spider13._visible = false;
      spider13.onEnterFrame = null;
      spider13.avatar.onEnterFrame = null;
      spider14._visible = false;
      spider14.onEnterFrame = null;
      spider14.avatar.onEnterFrame = null;
      spider15._visible = false;
      spider15.onEnterFrame = null;
      spider15.avatar.onEnterFrame = null;
      spider16._visible = false;
      spider16.onEnterFrame = null;
      spider16.avatar.onEnterFrame = null;
      spider17._visible = false;
      spider17.onEnterFrame = null;
      spider17.avatar.onEnterFrame = null;
      spider18._visible = false;
      spider18.onEnterFrame = null;
      spider18.avatar.onEnterFrame = null;
      spider19._visible = false;
      spider19.onEnterFrame = null;
      spider19.avatar.onEnterFrame = null;
      spider20._visible = false;
      spider20.onEnterFrame = null;
      spider20.avatar.onEnterFrame = null;
      spider21._visible = false;
      spider21.onEnterFrame = null;
      spider21.avatar.onEnterFrame = null;
      spider22._visible = false;
      spider22.onEnterFrame = null;
      spider22.avatar.onEnterFrame = null;
      spider23._visible = false;
      spider23.onEnterFrame = null;
      spider23.avatar.onEnterFrame = null;
      spider24._visible = false;
      spider24.onEnterFrame = null;
      spider24.avatar.onEnterFrame = null;
      spider25._visible = false;
      spider25.onEnterFrame = null;
      spider25.avatar.onEnterFrame = null;
      spider26._visible = false;
      spider26.onEnterFrame = null;
      spider26.avatar.onEnterFrame = null;
   }
   game.gui.PlayerHUD.Init();
   game.entities.EntityManager.NewDestructable(new game.objects.HealthCrystal(crystal1,5));
   crystal2._visible = false;
   crystal3._visible = false;
   crystal4._visible = false;
}
function init2()
{
   if(char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245,"Store"))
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
}
function Comment1()
{
   _root.manualSay(char,"Ew!\nSpiders!");
}
function ShowSpider($spider)
{
   showSpider = true;
   game.util.Camera.FocusCamera($spider,3);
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
         game.gui.GoArrow.Go("right");
      }
      else
      {
         _root.trc("SCENE FINISHED!");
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
function ReadySuperSlash()
{
   superSlashReady = true;
   com.greensock.TweenLite.to(char,0,{tint:16777215});
   com.greensock.TweenLite.to(char,0.1,{tint:null});
}
baseGround = 4922;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LS_SpiderForest";
roomNo = 0;
var showSpider = false;
var keyDown = false;
var superSlashStart = false;
var superSlashReady = false;
var swings = 0;
var swordEquipped = false;
var sManager;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var lso = SharedObject.getLocal("Char","/");
lso.data[_root.desc + "xPos"] = char._x;
lso.data[_root.desc + "yPos"] = char._y;
_root.loadSceneChars(0);
