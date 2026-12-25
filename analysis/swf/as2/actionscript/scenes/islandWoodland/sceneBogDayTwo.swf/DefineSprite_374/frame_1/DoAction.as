function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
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
   cnt = 0;
   i = 0;
   while(i < 4)
   {
      if(char.avatar.checkEvent("woodland_bogWall" + i))
      {
         this["w" + i]._y = 279;
         this["l" + i].gotoAndStop("end");
         this["l" + i + "b"].gotoAndStop("end");
         cnt++;
      }
      i++;
   }
   if(!char.avatar.checkItem(shardsNum) && !char.avatar.checkEvent("woodland_gotShard4"))
   {
      shard.id = "hit";
      shard.item = shardsNum;
      shard.funcName = "itemHit";
      shard.getItemFunction = function()
      {
         char.avatar.completeEvent("woodland_gotShard4");
      };
      shard.onRollOver = _root.useArrow;
      shard.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   else if(!char.avatar.checkEvent("woodland_gotShard4"))
   {
      shard.onRollOver = _root.useArrow;
      shard.onRelease = function()
      {
         char.clickClipTarget(this);
         shard.targetFunction = function()
         {
            char.avatar.completeEvent("woodland_gotShard4");
            shard._visible = false;
            _root.pickedItem = shardsNum;
            _root.popup("getcard.swf");
         };
      };
   }
   else
   {
      shard._visible = false;
   }
   if(cnt < 4)
   {
      v = 0;
      this.onEnterFrame = function()
      {
         i = 0;
         while(i < 4)
         {
            if(char.avatar.hitTest(this["w" + i]) && (char.speed > 15 || char.speed < -15) && sharedContent.speedEquipped == true && !char.avatar.checkEvent("woodland_bogWall" + i))
            {
               this["l" + i].gotoAndPlay(2);
               this["l" + i + "b"].gotoAndPlay(2);
               this["w" + i]._y = 279;
               char.avatar.completeEvent("woodland_bogWall" + i);
            }
            i++;
         }
      };
   }
}
function init2()
{
}
function getRandom(min, max)
{
   rand = Math.ceil(Math.random() * (max - min)) + min;
   return rand;
}
baseGround = 735;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bog Day 2";
roomNo = 625;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
MovieClip.prototype.generateExplosion = function(xPos, yPos)
{
   var _loc5_ = getRandom(40,60);
   i = 0;
   var _loc2_;
   while(i < _loc5_)
   {
      _loc2_ = this.attachMovie("particle_mc","particle_mc" + i,this.getNextHighestDepth());
      _loc2_._x = xPos - getRandom(0,40) + 20;
      _loc2_._y = yPos - getRandom(0,40) + 20;
      _loc2_._rotation = getRandom(0,360);
      _loc2_.dirX = Math.random() > 0.5;
      _loc2_.speedX = getRandom(5,7);
      _loc2_.speedY = getRandom(7,10);
      _loc2_._xscale = _loc2_._yscale = getRandom(80,130);
      _loc2_._alpha = getRandom(60,80);
      _loc2_.cacheAsBitmap = true;
      _loc2_.onEnterFrame = function()
      {
         var _loc2_ = this.speedX * Math.random();
         var _loc3_ = this.speedY * Math.random();
         this._y += _loc3_;
         this._x -= !this.dirX ? - _loc2_ : _loc2_;
         this._xscale = this._yscale -= 10;
         if(this._xscale < 1)
         {
            delete this.onEnterFrame;
            removeMovieClip(this);
         }
      };
      i++;
   }
};
