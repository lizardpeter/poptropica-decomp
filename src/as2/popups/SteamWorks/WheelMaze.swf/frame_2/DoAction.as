function init()
{
   var _loc2_ = new flash.display.BitmapData(backImage._width, backImage._height, false, 16777215);
   _loc2_.draw(backImage);
   bg.attachBitmap(_loc2_, 1, null, true);
   backImage._visible = false;
   initMazeData();
   makeMazeBitmap();
   setCurMaze(0);
   wheel.onPress = grabWheel;
   wheel.onRelease = wheel.onReleaseOutside = releaseWheel;
   var _loc3_ = this.createEmptyMovieClip("winTest", 10);
   doControl();
}
function grabWheel()
{
   lx = wheel._xmouse;
   ly = wheel._ymouse;
   this._parent.onEnterFrame = dragWheel;
}
function releaseWheel()
{
   delete this._parent.onEnterFrame;
}
function dragWheel()
{
   var _loc2_ = wheel._xmouse;
   var _loc1_ = wheel._ymouse;
   var _loc3_ = _loc1_ * lx - _loc2_ * ly;
   wheel.doTurn(_loc3_ / 1000);
   lx = _loc2_;
   ly = _loc1_;
}
function doControl()
{
   w.initBall(START_X, START_Y);
   w.doStart();
   ball = w.getBall();
   winTest.onEnterFrame = testWin;
}
function onKeyDown()
{
   var _loc1_ = Key.getCode();
   if(_loc1_ == 39)
   {
      if(curMaze + 1 == mazeData.length)
      {
         setCurMaze(0);
      }
      else
      {
         setCurMaze(curMaze + 1);
      }
   }
   else if(_loc1_ == 37)
   {
      if(curMaze == 0)
      {
         setCurMaze(mazeData.length - 1);
      }
      else
      {
         setCurMaze(curMaze - 1);
      }
   }
}
function testWin()
{
   function fadeOut()
   {
      ball._alpha -= 3;
      wheel._alpha -= 3;
      mazeImage._alpha += 3;
      if(wheel._alpha <= 0)
      {
         if(nextMaze < mazeData.length)
         {
            wheel.doStop();
            setCurMaze(nextMaze);
            wheel.enabled = true;
            doControl();
            wheel._alpha = 100;
            ball._alpha = 100;
            mazeImage._visible = false;
         }
         else
         {
            delete this.onEnterFrame;
            _root.camera.scene.winMaze();
         }
      }
   }
   if(ball.getRLoc() > 22)
   {
      return;
   }
   wheel.doPause();
   wheel.enabled = false;
   var nextMaze = curMaze + 1;
   if(nextMaze < mazeData.length)
   {
      mazeImage._alpha = 0;
      mazeImage._visible = true;
      mazeImage.gotoAndStop(nextMaze + 1);
   }
   this.onEnterFrame = fadeOut;
}
function setCurMaze(n)
{
   mazeImage.gotoAndStop(n + 1);
   myImage.fillRect(new flash.geom.Rectangle(0, 0, myImage.width, myImage.height), 16777215);
   myImage.draw(mazeImage);
   curMaze = n;
   wheel.decode(mazeData[n]);
}
function makeMazeBitmap()
{
   myImage = new flash.display.BitmapData(mazeImage._width + 1, mazeImage._height + 1, true, 16777215);
   var _loc2_ = wheel.getBackground();
   var _loc1_ = _loc2_.createEmptyMovieClip("backImage", 1);
   _loc1_.attachBitmap(myImage, 1, null, true);
   _loc1_._x = -myImage.width / 2;
   _loc1_._y = -myImage.height / 2;
   mazeImage._visible = false;
}
function initMazeData()
{
   mazeData = new Array(3);
   mazeData[0] = "r226.475#0:111:1|111:155:0|155:360:1#0:89:1|89:108:0|108:157:5|157:186:2|186:206:1|206:237:4|237:257:3|257:282:0|282:360:1#0:31:4|31:49:2|49:73:1|73:89:4|89:110:7|110:127:6|127:143:2|143:157:1|157:186:1|186:205:5|205:221:3|221:237:4|237:301:3|301:315:4|315:331:2|331:346:1|346:360:0#0:31:5|31:45:2|45:58:1|58:72:4|72:95:2|95:127:5|127:141:3|141:158:4|158:174:2|174:206:1|206:221:0|221:237:5|237:252:3|252:268:0|268:315:5|315:331:2|331:346:4|346:360:2#0:18:1|18:31:4|31:44:3|44:59:4|59:72:6|72:87:3|87:108:4|108:120:2|120:136:1|136:149:0|149:158:5|158:174:2|174:206:5|206:252:7|252:268:6|268:284:2|284:300:1|300:315:4|315:331:6|331:346:6|346:360:3#0:11:5|11:59:7|59:87:7|87:120:7|120:149:7|149:268:7|268:284:7|284:331:7|331:360:3";
   mazeData[1] = "r223.55#0:43:1|43:90:0|90:360:1#0:44:5|44:75:3|75:104:4|104:133:2|133:147:1|147:168:0|168:179:5|179:209:2|209:331:1|331:360:0#0:19:6|19:74:3|74:91:0|91:133:5|133:150:2|150:169:5|169:209:7|209:230:2|230:255:5|255:285:6|285:300:2|300:330:1|330:344:0|344:360:5#0:14:2|14:45:1|45:60:0|60:75:5|75:105:7|105:120:2|120:150:5|150:180:3|180:194:0|194:225:1|225:240:4|240:255:2|255:270:1|270:285:4|285:315:3|315:330:4|330:345:3|345:360:4#0:15:4|15:30:2|30:45:4|45:60:7|60:75:2|75:90:0|90:105:5|105:120:6|120:135:2|135:150:4|150:165:2|165:180:0|180:210:1|210:225:4|225:240:7|240:255:6|255:270:6|270:285:2|285:300:1|300:315:4|315:330:3|330:345:4|345:360:2#0:30:7|30:75:7|75:90:7|90:135:7|135:165:7|165:210:7|210:270:7|270:285:7|285:345:7|345:360:7";
   mazeData[2] = "r226.475#0:90:1|90:135:0|135:360:1#0:15:4|15:35:2|35:59:0|59:90:5|90:135:6|135:164:2|164:285:5|285:314:2|314:345:1|345:360:0#0:15:5|15:36:7|36:60:6|60:75:3|75:90:0|90:135:5|135:149:2|149:195:1|195:210:4|210:241:3|241:254:0|254:315:5|315:345:6|345:360:2#0:14:0|14:30:1|30:44:0|44:60:5|60:75:2|75:90:4|90:104:2|104:120:5|120:134:2|134:150:5|150:165:2|165:180:4|180:194:2|194:210:1|210:255:4|255:270:2|270:285:4|285:300:3|300:315:0|315:330:1|330:345:4|345:360:3#0:15:2|15:30:4|30:45:7|45:60:2|60:75:5|75:90:6|90:105:3|105:119:0|119:135:5|135:150:2|150:165:5|165:180:6|180:195:2|195:210:4|210:225:6|225:240:7|240:255:7|255:270:6|270:285:2|285:300:1|300:315:4|315:330:2|330:360:5#0:15:5|15:60:7|60:105:7|105:135:7|135:150:7|150:195:7|195:210:7|210:270:7|270:285:7|285:315:7|315:330:7|330:360:3";
}
var START_X = 16;
var START_Y = -208;
var lx;
var ly;
var mazeData;
var curMaze;
var myImage;
var w = wheel;
var running = false;
var ball;
init();
