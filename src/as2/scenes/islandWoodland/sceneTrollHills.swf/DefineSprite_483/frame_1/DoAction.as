function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   botExit.desc = ["ForestCanopy", 11500, 320];
   botExit.labelText = "GO LEFT";
   botExit.scale = 100;
   botExit.angle = 0;
   topExit.desc = ["BioluminescentBog", 46, 894];
   topExit.labelText = "GO RIGHT";
   topExit.scale = -100;
   topExit.angle = 0;
   tunnelExit.desc = ["Tunnel", 1034, 1292];
   tunnelExit.labelText = "ENTER";
   tunnelExit.angle = 360;
   Boulder.InitBitmap();
   if(char.avatar.checkItem(rune3Num) == true)
   {
      rune._visible = false;
      hideTrolls();
   }
   else
   {
      topExit.onRelease = checkRune;
      rune.onRollOver = _root.useArrow;
      rune.item = rune3Num;
      rune.id = "hit";
      rune.funcName = "itemHit";
      rune.onRelease = charClick;
      troll1._xscale = troll1._yscale = 80;
      trolls = [troll0, troll1, troll2, troll3];
   }
   if(char.avatar.checkEvent("woodland_gotShard3") == true)
   {
      uvula.init();
      shard._visible = false;
   }
   else if(char.avatar.checkEvent("woodland_day2Start") == true)
   {
      uvula.init();
      hideTrolls();
   }
   else
   {
      tunnelExit._visible = false;
      disableEnemyHits();
   }
   setThorns();
}
function setThorns()
{
   thornsHit._alpha = 0;
   thornsHit.onEnterFrame = function()
   {
      if(!char.hurting && this.hitTest(char.coordinates.x, char.coordinates.y - 50, true))
      {
         char.hitChar(-6, 1, 0, "ouch");
      }
   };
}
function checkRune()
{
   if(rune._visible == true)
   {
      _root.manualSay(char, "I think I should get\nthe rune first.");
   }
   else
   {
      char.clickClipTarget(this);
   }
}
function charClick()
{
   char.clickClipTarget(this);
}
function init2()
{
   if(troll0._visible == true)
   {
      hitGrid = this.attachMovie("HitGrid", "hitGrid", this.getNextHighestDepth());
      troll1.boulderScale = 60;
      troll0.init(Troll.STANDING);
      troll1.init(Troll.THROWING);
      troll0.waitTime = 90;
      troll0.timer = 40;
      troll2.init(Troll.STANDING);
      troll3.init(Troll.STANDING);
      this.onEnterFrame = doUpdate;
      if(char._y > 4000)
      {
         doIntroPan();
      }
      else
      {
         this.onStateChange = checkSuicide;
      }
   }
}
function doIntroPan()
{
   _root.takeClick._visible = true;
   this.panChar = troll0;
   this.onEnterFrame = waitPan;
}
function waitPan()
{
   if(-_root.camera._x + troll0._x > 0)
   {
      troll1.doPause();
      troll2.doPause();
      troll3.doPause();
      this.onStateChange = waitFirstThrow;
      this.onEnterFrame = doUpdate;
   }
}
function waitFirstThrow(troll)
{
   if(troll == troll0 && troll.curState == Troll.THROWING)
   {
      this.onStateChange = checkSuicide;
      this.panChar = char;
      _root.takeClick._visible = false;
      troll1.doUnpause();
      troll2.doUnpause();
      troll3.doUnpause();
   }
}
function getShard()
{
   shard._visible = false;
   char.avatar.completeEvent("woodland_gotShard3");
   _root.pickedItem = shardsNum;
   _root.popup("getcard.swf");
   if(!char.avatar.checkItem(shardsNum))
   {
      char.avatar.getItem(shardsNum);
   }
}
function disableEnemyHits()
{
   var _loc2_ = undefined;
   for(var _loc3_ in this)
   {
      _loc2_ = this[_loc3_];
      if(typeof _loc2_ != "movieclip" || _loc2_.funcName != "enemyHit")
      {
         continue;
      }
      _loc2_.id = null;
   }
}
function hideTrolls()
{
   var _loc3_ = undefined;
   var _loc2_ = undefined;
   var _loc5_ = undefined;
   for(var _loc4_ = 0; _loc4_ <= 3; _loc4_++)
   {
      _loc3_ = this["troll" + _loc4_];
      _loc5_ = this.getNextHighestDepth();
      _loc2_ = this.attachMovie("Boulder", "boulder" + _loc5_, _loc5_);
      if(_loc4_ != 3)
      {
         _loc2_._xscale = _loc2_._yscale = 90;
      }
      _loc2_._x = _loc3_._x;
      _loc2_._y = _loc3_._y - _loc2_._height / 2;
      _loc3_.platform._y = _loc2_._y - 0.46 * _loc2_._height;
      _loc3_._visible = false;
      _loc2_.swapDepths(_loc3_.getDepth());
   }
}
function addBoulder(b)
{
   hitGrid.addObject(b);
}
function checkSuicide(troll)
{
   if(troll != troll3 || troll.curState != Troll.CARRYING)
   {
      return true;
   }
   if(troll.isEnabled == true && char.currentHit == waitPlat)
   {
      troll.setState(Troll.SUICIDE);
      _root.takeClick._visible = true;
      this.panChar = troll3;
      return false;
   }
}
function doUpdate()
{
   var _loc1_ = undefined;
   for(var _loc2_ = trolls.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = trolls[_loc2_];
      if(Math.abs(_loc1_._y - char._y) > 800)
      {
         if(_loc1_.isEnabled == true)
         {
            _loc1_.disable();
         }
      }
      else if(_loc1_.isEnabled == false)
      {
         _loc1_.enable();
      }
   }
}
function trollDied(t)
{
   var _loc3_ = trolls.length - 1;
   _root.takeClick._visible = false;
   panChar = char;
   for(var _loc2_ = _loc3_; _loc2_ >= 0; _loc2_--)
   {
      if(trolls[_loc2_] == t)
      {
         trolls[_loc2_] = trolls[_loc3_];
         trolls.length = _loc3_;
         return;
      }
   }
}
baseGround = 4155;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "TrollHills";
roomNo = 624;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var trolls;
