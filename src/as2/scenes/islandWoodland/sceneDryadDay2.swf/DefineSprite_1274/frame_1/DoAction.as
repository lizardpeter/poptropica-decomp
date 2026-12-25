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
   if(!char.avatar.checkEvent("woodland_gotShard1"))
   {
      shardHit.onRollOver = _root.useArrow;
      shardHit.onRelease = function()
      {
         char.clickClipTarget(shardHit);
      };
   }
   else
   {
      bogBlockBroken = true;
      bogWeb.gotoAndStop("broken");
      shard._visible = false;
   }
}
function init2()
{
   this.onEnterFrame = Loop;
   if(!char.avatar.checkEvent("woodland_gotShard1"))
   {
      shardHit.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete shardHit.onEnterFrame;
            shardHit._visible = false;
            shard._visible = false;
            char.avatar.completeEvent("woodland_gotShard1");
            _root.pickedItem = shardsNum;
            _root.popup("getcard.swf");
            if(!char.avatar.checkItem(shardsNum))
            {
               char.avatar.getItem(shardsNum);
            }
         }
      };
      trip1.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete trip1.onEnterFrame;
            trap1.play();
            ceil1.id = null;
            ceil1._visible = false;
         }
      };
      trip2.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete trip2.onEnterFrame;
            trap2.play();
            ceil2.id = null;
            ceil2._visible = false;
         }
      };
      trip3.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete trip3.onEnterFrame;
            trap3.play();
            ceil3.id = null;
            ceil3._visible = false;
         }
      };
      trip4.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete trip4.onEnterFrame;
            trap4.play();
            ceil4.id = null;
            ceil4._visible = false;
         }
      };
   }
   else
   {
      trap1._visible = false;
      ceil1.id = null;
      ceil1._visible = false;
      trap2._visible = false;
      ceil2.id = null;
      ceil2._visible = false;
      trap3._visible = false;
      ceil3.id = null;
      ceil3._visible = false;
      trap4._visible = false;
      ceil4.id = null;
      ceil4._visible = false;
   }
   fallHit.onEnterFrame = function()
   {
      if(this.hitTest(char))
      {
         delete fallHit.onEnterFrame;
         ReloadScene("You have fallen!");
      }
   };
}
function Impact()
{
   fx.FullScreen.shake(true, _root.camera.scene, [-5, 5], 0.05, true);
}
function Loop()
{
   for(var _loc2_ = 1; _loc2_ <= 14; _loc2_++)
   {
      if(Distance(this["house" + _loc2_], char) < 200)
      {
         this["house" + _loc2_].gotoAndStop("on");
      }
   }
   if(bogBlockBroken != true)
   {
      if(sharedContent.speedEquipped)
      {
         if(char.speed > 8 || char.speed < -8)
         {
            bogBlock.id = "nohit";
            if(bogBlock.hitTest(char))
            {
               bogWeb.play();
               bogBlockBroken = true;
            }
         }
         else
         {
            bogBlock.id = "hit";
         }
      }
      else
      {
         bogBlock.id = "hit";
      }
   }
}
function Distance($target, $char) /*: 3 2 1 */
{
   return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
}
function ReloadScene($reason)
{
   loseText = $reason;
   retryText = "TRY AGAIN";
   quitText = "GIVE UP";
   cantQuit = true;
   doRetry = function()
   {
      char.loadScene(_root.desc, 96, 664, _root.island);
   };
   doQuit = function()
   {
      char.loadScene("Tunnel", 2598, 1283, _root.island);
   };
   _root.popup("Woodland/loseScreen.swf");
}
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
baseGround = 950;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "DryadDay2";
roomNo = 622;
bogBlockBroken = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
