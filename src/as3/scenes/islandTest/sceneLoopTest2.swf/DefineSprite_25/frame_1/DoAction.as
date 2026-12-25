function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
}
function init2()
{
   setLoopingScene();
}
function setLoopingScene()
{
   char1.followPlayer(char);
   bg.loopWidth = 1020;
   bg.loopHeight = downLimit;
   bgLoopX = 0;
   bg.createEmptyMovieClip("loop1", 1);
   bg.createEmptyMovieClip("loop2", 2);
   bg.leftLoop = bg.loop1;
   bg.rightLoop = bg.loop2;
   bg.loop2._x = bg.loopWidth;
   _root.makeBitmap(bgVector, this, bg.loop1, bg.loopWidth, bg.loopHeight, true, 16777215);
   _root.makeBitmap(bgVector, this, bg.loop2, bg.loopWidth, bg.loopHeight, true, 16777215);
   bd.loopWidth = 1150;
   bd.loopHeight = 480;
   bdLoopX = 0;
   bdSpeedOffset = 3;
   bd.createEmptyMovieClip("loop1", 1);
   bd.createEmptyMovieClip("loop2", 2);
   bd.leftLoop = bd.loop1;
   bd.rightLoop = bd.loop2;
   bd.loop2._x = bd.loopWidth;
   _root.makeBitmap(bdVector, this, bd.loop1, bd.loopWidth, bd.loopHeight, true, 16777215);
   _root.makeBitmap(bdVector, this, bd.loop2, bd.loopWidth, bd.loopHeight, true, 16777215);
   fg.loopWidth = 1300;
   fg.loopHeight = downLimit;
   fgLoopX = 0;
   fgSpeedOffset = -2;
   fg.createEmptyMovieClip("loop1", 1);
   fg.createEmptyMovieClip("loop2", 2);
   fg.leftLoop = fg.loop1;
   fg.rightLoop = fg.loop2;
   fg.loop2._x = fg.loopWidth;
   _root.makeBitmap(fgVector, this, fg.loop1, fg.loopWidth, fg.loopHeight, true, 16777215);
   _root.makeBitmap(fgVector, this, fg.loop2, fg.loopWidth, fg.loopHeight, true, 16777215);
   bg.onEnterFrame = bd.onEnterFrame = fg.onEnterFrame = loopBackground;
}
function loopBackground()
{
   for(i = 1; i <= 2; i++)
   {
      loop = this["loop" + i];
      if(loop == this.rightLoop && loop._x + _root.camera._x < -this.loopWidth + gameWidth)
      {
         this.leftLoop._x += this.loopWidth;
         this.rightLoop = this.leftLoop;
         this.leftLoop = loop;
      }
      else if(loop == this.leftLoop && loop._x + _root.camera._x > 0)
      {
         this.rightLoop._x -= this.loopWidth;
         this.leftLoop = this.rightLoop;
         this.rightLoop = loop;
      }
   }
}
baseGround = 500;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 6000;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 0;
gameWidth = 640;
_root.loadSceneChars(1);
