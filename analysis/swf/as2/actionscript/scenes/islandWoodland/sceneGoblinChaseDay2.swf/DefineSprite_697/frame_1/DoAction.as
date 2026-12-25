function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function init()
{
   ram.init(wheel0,wheel1,ramPlatform);
   if(char.avatar.checkEvent("woodland_gotShard5") == true)
   {
      ram._x = horse._x - ram._width / 2;
      wheel0._y = baseGround - wheel0.radius;
      ram._y = wheel0._y - wheel0.relCross;
      ram.updateParts();
      horse.preBreak();
      ram.disable();
      shard._visible = false;
   }
   else
   {
      shardFell = false;
      horseBroke = false;
      bitmapShard();
   }
}
function init2()
{
   rightExit.desc = ["Tunnel",1808,1714];
   rightExit.labelText = "GO RIGHT";
   rightExit.scale = -100;
   rightExit.angle = 0;
   if(shard._visible == true)
   {
      shard.onEnterFrame = waitFall;
      this.onEnterFrame = checkChar;
   }
}
function checkChar()
{
   if(char.hurting == true || char.hit.hitTest(horse.hit) == false)
   {
      return undefined;
   }
   char.hurting = true;
   if(char._x > horse._x)
   {
      char.hitChar(10,-10,20,"ouch");
   }
   else
   {
      char.hitChar(-10,-10,-20,"ouch");
   }
}
function waitFall()
{
   if(char.hitTest(this.hit) != true)
   {
      return undefined;
   }
   shardFell = true;
   this.vy = 0;
   this.onEnterFrame = dropShard;
}
function dropShard()
{
   this.vy += 1;
   this._y += this.vy;
   if(horseBroke == true)
   {
      if(this._y + this._height >= baseGround)
      {
         delete this.onEnterFrame;
         shard.onRollOver = _root.useArrow;
         shard.onRelease = clickShard;
         this.onEnterFrame = waitCollect;
      }
   }
   else if(this._y >= 420)
   {
      delete this.onEnterFrame;
   }
}
function waitCollect()
{
   if(char.hit.hitTest(this.hit) != true)
   {
      return undefined;
   }
   delete this.onEnterFrame;
   getShard();
}
function hitHorse()
{
   delete this.onEnterFrame;
   panChar = horse;
   horse.doBreak(ram);
   horseBroke = true;
   if(shardFell == true)
   {
      shard.onEnterFrame = dropShard;
   }
}
function getShard()
{
   char.avatar.completeEvent("woodland_gotShard5");
   shard._visible = false;
   _root.pickedItem = shardsNum;
   _root.popup("getcard.swf");
   if(!char.avatar.checkItem(shardsNum))
   {
      char.avatar.getItem(shardsNum);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function clickShard()
{
   char.clickClipTarget(this);
}
function bitmapShard()
{
   var _loc1_ = shard.vectorArt;
   var _loc3_ = new flash.display.BitmapData(_loc1_._width,_loc1_._height,true,0);
   _loc3_.draw(_loc1_);
   var _loc2_ = shard.createEmptyMovieClip("bitClip",1);
   _loc2_.attachBitmap(_loc3_,1,null,true);
   _loc2_._x = _loc1_._x;
   _loc2_._y = _loc1_._y;
   _loc2_.swapDepths(_loc1_);
   _loc1_.removeMovieClip();
}
baseGround = 576;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "GoblinChaseDay2";
roomNo = 626;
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
var shardFell;
var horseBroke;
