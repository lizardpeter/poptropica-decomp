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
   sceneSpeed = -8;
   bgWidth = 1020;
   bgHeight = downLimit;
   bgLoopX = 0;
   bg.createEmptyMovieClip("loop1", 1);
   bg.createEmptyMovieClip("loop2", 2);
   bg.loop2._x = bgWidth;
   _root.makeBitmap(bgVector, this, bg.loop1, bgWidth, bgHeight, true, 16777215);
   _root.makeBitmap(bgVector, this, bg.loop2, bgWidth, bgHeight, true, 16777215);
   bdWidth = 1150;
   bdHeight = 480;
   bdLoopX = 0;
   bdSpeedOffset = 3;
   bd.createEmptyMovieClip("loop1", 1);
   bd.createEmptyMovieClip("loop2", 2);
   bd.loop2._x = bdWidth;
   _root.makeBitmap(bdVector, this, bd.loop1, bdWidth, bdHeight, true, 16777215);
   _root.makeBitmap(bdVector, this, bd.loop2, bdWidth, bdHeight, true, 16777215);
   fgWidth = 1300;
   fgHeight = downLimit;
   fgLoopX = 0;
   fgSpeedOffset = -2;
   fg.createEmptyMovieClip("loop1", 1);
   fg.createEmptyMovieClip("loop2", 2);
   fg.loop2._x = fgWidth;
   _root.makeBitmap(fgVector, this, fg.loop1, fgWidth, fgHeight, true, 16777215);
   _root.makeBitmap(fgVector, this, fg.loop2, fgWidth, fgHeight, true, 16777215);
   createEmptyMovieClip("panDummy", getNextHighestDepth());
   panDummy._x = 320;
   panDummy._y = char._y;
   panChar = panDummy;
   onEnterFrame = function()
   {
      this._x += sceneSpeed;
      panDummy._y = char._y;
      bgLoopX += sceneSpeed;
      if(bgLoopX < -bgWidth)
      {
         bgLoopX += bgWidth;
         bg.loop1._x += bgWidth;
         bg.loop2._x += bgWidth;
      }
      bdLoopX += sceneSpeed + bdSpeedOffset;
      bd.loop1._x += bdSpeedOffset;
      bd.loop2._x += bdSpeedOffset;
      if(bdLoopX < -bdWidth)
      {
         bdLoopX += bdWidth;
         bd.loop1._x += bdWidth;
         bd.loop2._x += bdWidth;
      }
      fgLoopX += sceneSpeed + fgSpeedOffset;
      fg.loop1._x += fgSpeedOffset;
      fg.loop2._x += fgSpeedOffset;
      if(fgLoopX < -fgWidth)
      {
         fgLoopX += fgWidth;
         fg.loop1._x += fgWidth;
         fg.loop2._x += fgWidth;
      }
   };
}
baseGround = 500;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 0;
_root.loadSceneChars(1);
