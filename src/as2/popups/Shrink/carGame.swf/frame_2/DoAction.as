function sidewalkHit(hitClip)
{
   if(!jumping)
   {
      if(ySpeedOffset < 2)
      {
         if(hitClip.hitTest(jeep))
         {
            if(jeep._y > roadContainer._y + hitClip._parent._y + hitClip._y)
            {
               if(_ymouse - jeep._y < 0)
               {
                  hitting = true;
                  if(jeep._currentFrame == 1)
                  {
                     jeep.gotoAndPlay("hitTop");
                  }
               }
               if(speed > 4)
               {
                  speed -= 2;
               }
               jeep._rotation = 90;
               jeep._y = roadContainer._y + hitClip._y + hitClip._parent._y + jeep.inJeep.chassis._height / 2;
            }
            else if(jeep._y > roadContainer._y + hitClip._parent._y + hitClip._y - jeep.inJeep.chassis._height / 2)
            {
               jeep._y += 15;
               if(magY == 0)
               {
                  jeep.gotoAndPlay("driveOff");
               }
               if(magY < 10)
               {
                  magY += 8;
               }
               jeep._rotation += 3;
            }
         }
      }
   }
}
function wallHit(hitClip)
{
   if(hitClip.hit.hitTest(jeep))
   {
      if(speed > 0)
      {
         speed *= -1;
      }
      if(ySpeedOffset < 20)
      {
         ySpeedOffset += 5;
      }
      if(magY < 15)
      {
         magY += 8;
      }
      jeep.play();
   }
}
function curbEdgeHit(hitClip)
{
   if(!jumping)
   {
      if(hitClip.hit.hitTest(jeep))
      {
         if(ySpeedOffset < 10)
         {
            ySpeedOffset += 4;
         }
         if(magY < 15)
         {
            magY += 8;
         }
         jeep.play();
      }
   }
}
function culvertHit(hitClip)
{
   if(!jumping)
   {
      if(hitClip.hitTest(jeep))
      {
         if(jeep._x < roadContainer.culvert01._x + hitClip._x - 20)
         {
            inCulvert = true;
         }
      }
   }
}
function jumpHit(hitClip)
{
   if(hitClip.hit.hitTest(jeep))
   {
      if(jeep._xscale < 130)
      {
         jeep._xscale += 6;
         jeep._yscale += 6;
      }
      if(!jumping)
      {
         tY2 = 0;
         magY2 = 10;
      }
      jumping = true;
   }
}
function itemHit(hitClip)
{
   if(!jumping)
   {
      if(hitClip.hit.hitTest(jeep))
      {
         ySpeedOffset = randRange(-20, 20);
         if(magY < 24)
         {
            magY += 8;
         }
         jeep.play();
      }
   }
}
function bumpHit(hitClip)
{
   if(!jumping)
   {
      if(hitClip.hitTest(jeep))
      {
         if(!inCulvert)
         {
            if(magY < 24)
            {
               magY += 8;
            }
            jeep.gotoAndPlay("driveOff");
         }
      }
   }
}
function holeHit(hitClip)
{
   if(!jumping)
   {
      if(hitClip.hit.hitTest(jeep))
      {
         inHole = true;
         hitClip.onEnterFrame = function()
         {
            if(jeep._alpha > 0)
            {
               jeep._rotation += 35;
               this.vx = (this._parent._x + this._x + this.hit._x - jeep._x) * (followEase * 2);
               this.vy = (this._parent._parent._y + this._parent._y + this._y + this.hit._y - jeep._y) * (followEase * 2);
               jeep._x += this.vx;
               jeep._y += this.vy;
               jeep._alpha -= 5;
               jeep._xscale -= 5;
               jeep._yscale -= 5;
            }
            else
            {
               jeep._rotation = 90;
               jeep._xscale = jeep._yscale = 100;
               jeep._x -= 300;
               speed = -40;
               inHole = false;
               jeep.play();
               magY = 20;
               delete this.onEnterFrame;
            }
         };
      }
   }
}
function populate(clip)
{
   for(var _loc7_ in clip)
   {
      if(clip[_loc7_].id == "hit")
      {
         clip[_loc7_].removeMovieClip();
      }
   }
   var _loc4_ = this["r" + roadNum];
   for(var _loc2_ = 0; _loc2_ < _loc4_.length; _loc2_++)
   {
      clip.attachMovie(_loc4_[_loc2_][0], "item" + nameCounter, clip.getNextHighestDepth(), {_x: _loc4_[_loc2_][1], _y: _loc4_[_loc2_][2]});
      nameCounter++;
   }
   roadNum++;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var roadArray = [roadContainer.road01, roadContainer.ramp01, roadContainer.culvert01, roadContainer.ramp01, roadContainer.ramp02, roadContainer.road01, roadContainer.grass01, roadContainer.grass02, roadContainer.grass04, roadContainer.culvert01, roadContainer.ramp01, roadContainer.grass01, roadContainer.grass02, roadContainer.grass03, roadContainer.grass04, roadContainer.ramp02, roadContainer.road01, roadContainer.culvert01, roadContainer.grass01, roadContainer.grass02, roadContainer.grass04, roadContainer.ramp01, roadContainer.road01];
var currRoad = roadArray[0];
var nextRoad = roadArray[1];
var prevRoad;
var roadNum = 0;
var speed = 0;
var maxSpeed = 23;
var followEase = 0.05;
var vx = 0;
var vy = 0;
var hitting = false;
var ySpeedOffset = 0;
var inCulvert = false;
var scaleIncrementor = 0.1;
var jumping = true;
var nameCounter = 0;
var inHole = false;
var reachedFinish = false;
tY = 0;
tY2 = 0;
tX = 0;
magY = 0;
magY2 = 0;
magX = 12;
vY = 0.3;
jeep.inJeep.chasis.by = jeep.inJeep.chasis._y;
jeep.inJeep.hull.by = jeep.inJeep.hull._y;
jeep.inJeep.top.by = jeep.inJeep.top._y;
jeep.inJeep.roof.by = jeep.inJeep.roof._y;
this.onEnterFrame = function()
{
   if(currRoad == roadContainer.culvert01 || nextRoad == roadContainer.culvert01)
   {
      culvertForeground._x = roadContainer.culvert01._x;
      culvertForeground._y = roadContainer._y - 100;
   }
   if(inCulvert)
   {
      culvertForeground._visible = true;
      if(jeep._x > roadContainer.culvert01._x + 1925)
      {
         inCulvert = false;
      }
   }
   else
   {
      culvertForeground._visible = false;
   }
   hitting = false;
   tX = (_ymouse - jeep._y) / 300;
   jeep._rotation += tX;
   if(jeep._rotation < 90)
   {
      jeep._rotation += 0.4;
   }
   if(jeep._rotation > 90)
   {
      jeep._rotation -= 0.4;
   }
   if(!jumping)
   {
      tY += vY;
      jeep.inJeep.chasis._y = jeep.inJeep.chasis.by - magY / 8 * Math.sin(tY);
      jeep.inJeep.hull._y = jeep.inJeep.hull.by + magY / 8 * Math.sin(tY);
      jeep.inJeep.top._y = jeep.inJeep.top.by + magY / 2 * Math.sin(tY);
      jeep.inJeep.roof._y = jeep.inJeep.roof.by + magY * Math.sin(tY);
      jeep.inJeep.chasis._x = (0 - magX / 8) * Math.sin(tX);
      jeep.inJeep.hull._x = magX / 8 * Math.sin(tX);
      jeep.inJeep.top._x = magX / 2 * Math.sin(tX);
      jeep.inJeep.roof._x = magX * Math.sin(tX);
      jeep.inJeep.top._yscale = 100 - magY / 2 + magY / 2 * Math.cos(tY * 2);
      jeep.inJeep.roof._yscale = 100 - magY / 4 + magY / 4 * Math.cos(tY * 2);
      jeep.inJeep.roof.windshield._yscale = 100 + magY * 6 + magY * 6 * Math.sin(tY);
   }
   else
   {
      tY2 += 0.3;
      jeep.inJeep.chasis._y = jeep.inJeep.chasis.by - magY2 / 8 * Math.sin(tY2);
      jeep.inJeep.hull._y = jeep.inJeep.hull.by + magY2 / 8 * Math.sin(tY2);
      jeep.inJeep.top._y = jeep.inJeep.top.by + magY2 / 2 * Math.sin(tY2);
      jeep.inJeep.roof._y = jeep.inJeep.roof.by + magY2 * Math.sin(tY2);
      jeep.inJeep.chasis._x = (0 - magX / 8) * Math.sin(tX);
      jeep.inJeep.hull._x = magX / 8 * Math.sin(tX);
      jeep.inJeep.top._x = magX / 2 * Math.sin(tX);
      jeep.inJeep.roof._x = magX * Math.sin(tX);
      jeep.inJeep.top._yscale = 100 - magY2 / 2 + magY2 / 2 * Math.cos(tY2 * 2);
      jeep.inJeep.roof._yscale = 100 - magY2 / 4 + magY2 / 4 * Math.cos(tY2 * 2);
      jeep.inJeep.roof.windshield._yscale = 100 + magY2 * 6 + magY * 6 * Math.sin(tY2);
   }
   for(var _loc3_ in currRoad)
   {
      if(currRoad[_loc3_].id == "hit")
      {
         switch(currRoad[_loc3_].funcName)
         {
            case "sidewalkHit":
               sidewalkHit(currRoad[_loc3_]);
               break;
            case "wallHit":
               wallHit(currRoad[_loc3_]);
               break;
            case "culvertHit":
               culvertHit(currRoad[_loc3_]);
               break;
            case "jumpHit":
               jumpHit(currRoad[_loc3_]);
               break;
            case "itemHit":
               itemHit(currRoad[_loc3_]);
               break;
            case "curbEdgeHit":
               curbEdgeHit(currRoad[_loc3_]);
               break;
            case "holeHit":
               holeHit(currRoad[_loc3_]);
               break;
            case "bumpHit":
               bumpHit(currRoad[_loc3_]);
               break;
         }
      }
   }
   for(var _loc3_ in nextRoad)
   {
      if(nextRoad[_loc3_].id == "hit")
      {
         switch(nextRoad[_loc3_].funcName)
         {
            case "sidewalkHit":
               sidewalkHit(nextRoad[_loc3_]);
               break;
            case "wallHit":
               wallHit(nextRoad[_loc3_]);
               break;
            case "culvertHit":
               culvertHit(nextRoad[_loc3_]);
               break;
            case "jumpHit":
               jumpHit(nextRoad[_loc3_]);
               break;
            case "itemHit":
               itemHit(nextRoad[_loc3_]);
               break;
            case "curbEdgeHit":
               curbEdgeHit(nextRoad[_loc3_]);
               break;
            case "holeHit":
               holeHit(nextRoad[_loc3_]);
               break;
            case "bumpHit":
               bumpHit(nextRoad[_loc3_]);
               break;
         }
      }
   }
   if(hitting)
   {
      vx = (_xmouse - jeep._x) * followEase;
      vy = 0;
   }
   else if(inCulvert)
   {
      vx = (_xmouse - jeep._x) * followEase;
      vy = (roadContainer._y + roadContainer.culvert01._y + roadContainer.culvert01.culvertHit._y - jeep._y) * followEase;
      jeep._rotation = 90;
   }
   else
   {
      vx = (_xmouse - jeep._x) * followEase;
      vy = (_ymouse - jeep._y) * followEase + ySpeedOffset;
   }
   currRoad._x -= speed;
   if(currRoad._x > prevRoad._width - 5)
   {
      currRoad._x = prevRoad._width - 5;
   }
   nextRoad._x = currRoad._x + (currRoad._width - 5);
   if(!reachedFinish)
   {
      if(nextRoad._x < 0)
      {
         prevRoad = currRoad;
         currRoad = nextRoad;
         if(roadNum == roadArray.length)
         {
            reachedFinish = true;
         }
         nextRoad = roadArray[roadNum];
         populate(nextRoad);
      }
   }
   if(currRoad._x > 0)
   {
      prevRoad._x = currRoad._x - prevRoad._width + 5;
   }
   if(!inHole)
   {
      jeep._x += vx;
      jeep._y += vy;
      if(!reachedFinish)
      {
         if(speed < maxSpeed)
         {
            speed++;
         }
      }
      else
      {
         _root.avatar.completeEvent("shrink_wonCarGame");
         _root.popup("Shrink/rampJump.swf", true, false, true);
         delete this.onEnterFrame;
      }
      roadContainer._y -= vy;
      if(jeep._y < 100 && roadContainer._y < 0)
      {
         roadContainer._y += 2;
      }
      if(jeep._y > 350 && roadContainer._y > -410)
      {
         roadContainer._y -= 2;
      }
      if(roadContainer._y > 0)
      {
         roadContainer._y = 0;
      }
      if(roadContainer._y < -410)
      {
         roadContainer._y = -410;
      }
      if(jeep._xscale > 100)
      {
         scaleIncrementor += 0.2;
         jeep._xscale -= scaleIncrementor;
      }
      else
      {
         if(jumping)
         {
            jumping = false;
            magY = 10;
            ySpeedOffset = randRange(5, 10);
         }
         jeep._xscale = 100;
         scaleIncrementor = 0.1;
      }
      jeep._yscale = jeep._xscale;
      if(jeep._alpha < 100)
      {
         jeep._alpha += 5;
      }
      else
      {
         jeep._alpha = 100;
      }
   }
   else
   {
      speed = 0;
   }
   if(magY > 0)
   {
      magY -= 0.3;
   }
   else
   {
      magY = 0;
   }
   if(ySpeedOffset > 0)
   {
      ySpeedOffset--;
   }
   else
   {
      ySpeedOffset = 0;
   }
   if(currRoad._x <= 0)
   {
      prevRoad._visible = false;
   }
   else
   {
      prevRoad._visible = true;
   }
   currRoad._visible = nextRoad._visible = true;
};
var r0 = new Array();
r0[0] = ["bike", 1876, 122];
r0[1] = ["bball", 1471, 415];
r0[2] = ["sidewalk_chalk", 786, 325];
r0[3] = ["boat", 1737, 553];
r0[4] = ["bump", 1118, 695];
r0[5] = ["pothole", 1986, 826];
var r1 = new Array();
r1[0] = ["jump03", 104, 285];
r1[1] = ["oil", 988, 640];
var r2 = new Array();
r2[0] = ["cone", 1397, 778];
r2[1] = ["manhole", 1775, 754];
r2[2] = ["hydrantOn", 1848, 336];
var r3 = new Array();
r3[0] = ["skateboard", 114, 251];
r3[1] = ["tire", 698, 677];
var r4 = new Array();
r4[0] = ["jump", 1622, 539];
r4[1] = ["pothole", 73, 797];
var r5 = new Array();
r5[0] = ["clothes", 1222, 204];
r5[1] = ["cone", 1359, 624];
r5[2] = ["manhole", 1663, 758];
r5[3] = ["jump02", 1566, 830];
r5[4] = ["sidewalk_chalk", 1764, 327];
var r6 = new Array();
r6[0] = ["construction", 223, 488];
var r7 = new Array();
r7[0] = ["mail", 187, 353];
r7[1] = ["bump", 308, 695];
r7[2] = ["bump", 1700, 695];
r7[3] = ["pothole", 674, 605];
r7[4] = ["hydrantOn", 1400, 336];
r7[5] = ["bball", 1061, 200];
r7[6] = ["chalk", 898, 888];
var r8 = new Array();
r8[0] = ["puddle", 431, 793];
r8[1] = ["trashcan", 281, 349];
var r9 = new Array();
r9[0] = ["jump", 400, 687];
r9[1] = ["oil", 1369, 780];
r9[2] = ["hydrant", 1895, 336];
var r10 = new Array();
r10[0] = ["trash", 161, 653];
r10[1] = ["pothole", 219, 825];
r10[2] = ["oil", 610, 285];
var r11 = new Array();
r11[0] = ["puddle", 554, 885];
r11[1] = ["spilledTrash", 485, 225];
var r12 = new Array();
r12[0] = ["pothole", 39, 711];
r12[1] = ["hydrantOn", 537, 336];
r12[2] = ["construction", 1550, 488];
r12[3] = ["bball", 1587, 177];
var r13 = new Array();
r13[0] = ["cone", 80, 138];
r13[1] = ["cone", 72, 444];
r13[2] = ["jump02", 302, 270];
var r14 = new Array();
r14[0] = ["cone", 52, 790];
r14[1] = ["pothole", 333, 765];
r14[2] = ["jump", 436, 233];
var r15 = new Array();
r15[0] = ["skateboard", 5, 220];
r15[1] = ["chalk", 919, 258];
r15[2] = ["manhole", 1074, 708];
r15[3] = ["puddle", 1951, 751];
var r16 = new Array();
r16[0] = ["bump", 238, 695];
r16[1] = ["bike", 1180, 124];
r16[2] = ["sidewalk_chalk", 732, 309];
r16[3] = ["jump03", 1563, 567];
r16[4] = ["trash", 1852, 640];
r16[5] = ["skateboard", 2122, 366];
r16[6] = ["oil", 1321, 821];
var r17 = new Array();
r17[0] = ["jump", 1898, 235];
r17[1] = ["cone", 76, 746];
r17[2] = ["manhole", 404, 750];
r17[3] = ["pothole", 1920, 715];
r17[4] = ["trash", 2221, 352];
r17[5] = ["sidewalk_chalk", 109, 304];
var r18 = new Array();
r18[0] = ["hydrantOn", 400, 336];
r18[1] = ["puddle", 162, 867];
var r19 = new Array();
r19[0] = ["bump", 342, 695];
r19[1] = ["bump", 1645, 695];
r19[2] = ["boat", 693, 552];
r19[3] = ["oil", 1207, 722];
r19[4] = ["jump03", 1641, 567];
r19[5] = ["clothes", 1982, 170];
r19[6] = ["mail", 1175, 345];
var r20 = new Array();
r20[0] = ["pothole", 167, 785];
var r21 = new Array();
r21[0] = ["trashcan", 272, 343];
r21[1] = ["tire", 991, 557];
var r22 = new Array();
r22[0] = ["sidewalk_chalk", 740, 320];
roadContainer.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
populate(currRoad);
populate(nextRoad);
