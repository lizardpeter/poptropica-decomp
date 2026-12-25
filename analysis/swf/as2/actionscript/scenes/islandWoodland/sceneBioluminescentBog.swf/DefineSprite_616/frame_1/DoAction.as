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
   if(!char.avatar.checkEvent("woodland_enteredBog"))
   {
      _root.takeClick._visible = true;
      panChar = nokken_intro;
      nokken_intro.gotoAndPlay(2);
      char.avatar.completeEvent("woodland_enteredBog");
   }
   else
   {
      nokken_intro._visible = false;
      if(!char.avatar.checkItem(rune4Num) && !char.avatar.checkEvent("woodland_enteredCavern"))
      {
         nokkenTimer();
      }
   }
   if(!char.avatar.checkItem(rune4Num) && !char.avatar.checkEvent("woodland_enteredCavern"))
   {
      rune_mc.id = "hit";
      rune_mc.item = rune4Num;
      rune_mc.funcName = "itemHit";
      rune_mc.onRollOver = _root.useArrow;
      rune_mc.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   else
   {
      rune_mc._visible = false;
   }
   if(char.avatar.checkEvent("woodland_day2Start"))
   {
      day2Enter._y = 1018;
      day2Exit._y = 1665;
      doorhitter._visible = false;
   }
   else
   {
      doorhitter.onRollOver = _root.useArrow;
      doorhitter.onRelease = function()
      {
         char.clickClipTarget(this);
         _root.manualSay(char,"It seems to be held shut\nby some kind of force.");
      };
   }
   if(!char.avatar.checkItem(rune4Num) && !char.avatar.checkEvent("woodland_enteredCavern"))
   {
      this.onEnterFrame = function()
      {
         if(char._x > 4375 && char._y > 1440 && chaseStart != true)
         {
            chaseStart = true;
            follow_mc.play();
         }
         else if(char._x > 4375 && char._y > 1440 && chaseStart == true)
         {
            if(follow_mc.hit.hitTest(char.avatar))
            {
               _root.takeClick._visible = true;
               delete this.onEnterFrame;
               char.mouseFollow = false;
               char.airControl = false;
               nokkenPounce._rotation = 0;
               nokkenPounce._xscale = -100;
               nokkenPounce._x = char._x;
               nokkenPounce._y = char._y;
               nokkenPounce.gotoAndPlay("end2");
               follow_mc.gotoAndStop(1);
               catchChar();
            }
         }
      };
   }
}
function init2()
{
}
function finishIntro()
{
   _root.takeClick._visible = false;
   panChar = char;
   nokkenTimer();
}
function nokkenTimer()
{
   var cnt = 0;
   var mc = null;
   var xpos;
   var ypos;
   nokken1.onEnterFrame = function()
   {
      if(char._x > 960 && char._x < 1910)
      {
         mc = nokken1;
         xpos = 1400;
         nokken3.gotoAndStop(1);
         nokken3.isLooping = false;
      }
      else if(char._x > 2780 && char._x < 3970)
      {
         mc = nokken3;
         xpos = 3130;
         nokken1.gotoAndStop(1);
         nokken1.isLooping = false;
      }
      else if(char._x > 1920 && char._x < 2480)
      {
         mc = nokken2;
         ypos = 1200;
         nokken4.gotoAndStop(1);
         nokken4.isLooping = false;
      }
      else if(char._x > 4085 && char._x < 4420)
      {
         mc = nokken4;
         ypos = 1000;
         nokken2.gotoAndStop(1);
         nokken2.isLooping = false;
      }
      else
      {
         mc = null;
      }
      if(mc != null)
      {
         if(mc == nokken1 || mc == nokken3)
         {
            if(char._x > xpos && mc._currentframe == 1)
            {
               mc.gotoAndPlay("right");
               mc.isLooping = true;
            }
            else if(char._x <= xpos && mc._currentframe == 1)
            {
               mc.gotoAndPlay("left");
               mc.isLooping = true;
            }
            else if(mc.stopped == true && mc.isLooping == true)
            {
               if(cnt >= 150)
               {
                  if(mc.dir == 1)
                  {
                     mc.gotoAndPlay("left");
                  }
                  else
                  {
                     mc.gotoAndPlay("right");
                  }
                  cnt = 0;
               }
            }
         }
         else if(char._y > ypos && mc._currentframe == 1)
         {
            mc.gotoAndPlay("right");
            mc.isLooping = true;
         }
         else if(char._y <= ypos && mc._currentframe == 1)
         {
            mc.gotoAndPlay("left");
            mc.isLooping = true;
         }
         else if(mc.stopped == true && mc.isLooping == true)
         {
            if(cnt >= 150)
            {
               if(mc.dir == 1)
               {
                  mc.gotoAndPlay("left");
               }
               else
               {
                  mc.gotoAndPlay("right");
               }
               cnt = 0;
            }
         }
         curHit = mc["f" + mc.curhit];
         if(mc == nokken1 || mc == nokken3)
         {
            if(char._x < curHit._x && char._x >= curHit._x - 200 && mc.dir != 1 && char._y <= curHit._y + 20 && char._y >= curHit._y - 200)
            {
               checkHit(mc);
               nokkenPounce._rotation = 0;
               nokkenPounce._xscale = 100;
               nokkenPounce._x = char._x + 100;
               nokkenPounce._y = curHit._y;
               nokkenPounce.gotoAndPlay(2);
            }
            else if(char._x > curHit._x && char._x <= curHit._x + 200 && mc.dir == 1 && char._y <= curHit._y + 20 && char._y >= curHit._y - 200)
            {
               checkHit(mc);
               nokkenPounce._rotation = 0;
               nokkenPounce._xscale = -100;
               nokkenPounce._x = char._x - 100;
               nokkenPounce._y = curHit._y;
               nokkenPounce.gotoAndPlay(2);
            }
            else if(char.avatar.hitTest(curHit) && char._y <= curHit._y + 20 && char._y >= curHit._y - 50)
            {
               checkHit(mc);
               if(mc.dir == 1)
               {
                  nokkenPounce._xscale = -100;
               }
               else
               {
                  nokkenPounce._xscale = 100;
               }
               nokkenPounce._rotation = 0;
               nokkenPounce._x = curHit._x;
               nokkenPounce._y = curHit._y;
               nokkenPounce.gotoAndPlay("end2");
            }
         }
         else if(char._y < curHit._y && char._y >= curHit._y - 200 && mc.dir != 1 && char._x >= curHit._x - 80 && char._x <= curHit._x + 80)
         {
            v = curHit + " : " + mc.dir + " : " + char._y + " : " + curHit._y + " : " + (curHit._y - 200);
            checkHit(mc);
            nokkenPounce._rotation = -90;
            nokkenPounce._xscale = -100;
            nokkenPounce._x = curHit._x + 60;
            nokkenPounce._y = char._y + 100;
            nokkenPounce.gotoAndPlay(2);
         }
         else if(char._y > curHit._y && char._y <= curHit._y + 200 && mc.dir == 1 && char._x >= curHit._x - 120 && char._x <= curHit._x + 120)
         {
            v = curHit + " : " + mc.dir + " : " + char._y + " : " + curHit._y + " : " + (curHit._y + 200);
            checkHit(mc);
            nokkenPounce._rotation = -90;
            nokkenPounce._xscale = 100;
            nokkenPounce._x = curHit._x + 60;
            nokkenPounce._y = char._y - 100;
            nokkenPounce.gotoAndPlay(2);
         }
         else if(char.avatar.hitTest(curHit) && char._x >= curHit._x - 80 && char._x <= curHit._x + 80)
         {
            checkHit(mc);
            if(mc.dir == 1)
            {
               nokkenPounce._rotation = -90;
               nokkenPounce._xscale = 100;
            }
            else
            {
               nokkenPounce._rotation = -90;
               nokkenPounce._xscale = -100;
            }
            nokkenPounce._x = curHit._x;
            nokkenPounce._y = curHit._y;
            nokkenPounce.gotoAndPlay("end2");
         }
         cnt++;
      }
      else
      {
         nokken1.gotoAndStop(1);
         nokken1.isLooping = false;
         nokken3.gotoAndStop(1);
         nokken3.isLooping = false;
         nokken2.gotoAndStop(1);
         nokken2.isLooping = false;
         nokken4.gotoAndStop(1);
         nokken4.isLooping = false;
         cnt = 0;
      }
   };
}
function checkHit(mc)
{
   _root.takeClick._visible = true;
   delete nokken1.onEnterFrame;
   mc.stop();
   i = 0;
   while(i < 6)
   {
      mc["f" + i]._visible = false;
      i++;
   }
   char.mouseFollow = false;
   char.airControl = false;
   var cnt = 0;
   nokkenPounce.onEnterFrame = function()
   {
      if(cnt < 30 && (char.vSpeed > 90 || char.vSpeed < -90))
      {
         delete this.onEnterFrame;
         catchChar();
      }
      else if(cnt > 30)
      {
         delete this.onEnterFrame;
         mc.gotoAndStop(138);
         nokkenPounce._y = 1600;
         _root.takeClick._visible = false;
         pauseIt = setInterval(function()
         {
            clearInterval(pauseIt);
            nokkenTimer();
         }
         ,250);
      }
      cnt++;
   };
}
function catchChar()
{
   char.mouseFollow = false;
   char.airControl = false;
   char.speed = 0;
   loseWait = 0;
   createEmptyMovieClip("loseWaitClip",getNextHighestDepth());
   loseWaitClip.onEnterFrame = function()
   {
      loseWait++;
      if(loseWait > 30)
      {
         delete this.onEnterFrame;
         _root.popup("Woodland/loseScreen.swf");
      }
   };
}
function doRetry()
{
   char.loadScene("BioluminescentBog",57,849,"Woodland");
}
function doQuit()
{
   char.loadScene("TrollHills",1987,624,"Woodland");
}
baseGround = 1893;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bioluminescent Bog";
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
loseText = "The Nokken got you. Want to try again?";
