function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   fanPush.id = "nohit";
   boxHit1.id = "nohit";
   tempWall.id = "nohit";
   if(char._y > 1800)
   {
      fan._visible = false;
   }
   fanPush._visible = false;
   sharedContent.makeWater(1434,water);
   sharedContent.addOxygenBubble(398,1912);
   sharedContent.addOxygenStream(1248,1861,-3,6);
   setupFlipPlat();
   testJunk();
}
function init2()
{
   s1hit.id = "nohit";
   s4hit.id = "nohit";
   s5hit.id = "nohit";
   s6hit.id = "nohit";
   s1.startIntervalSteam();
   s2.startSteam();
   s3.startSteam();
   s4.startIntervalSteam();
   s5.startIntervalSteam();
   s6.startIntervalSteam();
}
function activateHit(s)
{
   switch(s)
   {
      case s1:
         s1hit.id = "hit";
         break;
      case s4:
         s4hit.id = "hit";
         break;
      case s5:
         s5hit.id = "hit";
         break;
      case s6:
         s6hit.id = "hit";
      default:
         return;
   }
}
function deactivateHit(s)
{
   switch(s)
   {
      case s1:
         s1hit.id = "nohit";
         break;
      case s4:
         s4hit.id = "nohit";
         break;
      case s5:
         s5hit.id = "nohit";
         break;
      case s6:
         s6hit.id = "nohit";
      default:
         return;
   }
}
function testJunk()
{
   this.onEnterFrame = function()
   {
      if(junk._y > 290)
      {
         if(char.currentHit == tempPlat)
         {
            char.ground = baseGround;
            char.currentHit = null;
         }
         junk._x += 9;
         tempPlat.id = "nohit";
         if(junk._y > 400)
         {
            delete this.onEnterFrame;
         }
      }
      else if(junk.speed > 4)
      {
         junk._x -= junk.speed;
      }
      else
      {
         junk._x -= junk.speed;
      }
      if(char.currentHit == tempPlat)
      {
         char.ground = baseGround;
         char.currentHit = null;
      }
   };
}
function waitForFanDrop()
{
   tempWall.id = "hit";
   this.onEnterFrame = function()
   {
      if(char._x < 910 && char._y > 1220)
      {
         _root.takeClick._visible = true;
         panChar = panTarget;
         fan.play();
      }
   };
}
function fanFell()
{
   tempWall.id = "nohit";
   panChar = char;
   _root.takeClick._visible = false;
   fan._visible = false;
   fanPush._visible = true;
   fanPush.id = "hit";
   boxHit1.id = "hit";
   testFan();
}
function testFan()
{
   this.onEnterFrame = function()
   {
      if(fanPush._y > 2130)
      {
         fanPlat1.id = "nohit";
         fanPush.id = "nohit";
         boxHit1.id = "nohit";
         this.onEnterFrame = function()
         {
            if(char.currentHit == fanPlat1)
            {
               char.ground = baseGround;
               char.currentHit = null;
            }
            _root.trc(fanPush._y);
            delete fanPush.onEnterFrame;
            fanPush._y++;
            if(fanPush._y < 2500)
            {
               fanPush._y += 4;
            }
            else
            {
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function setupFlipPlat()
{
   flipPlat.onEnterFrame = flipPlatWaiting;
}
function flipPlatWaiting()
{
   if(char.currentHit == flipPlatHit || char.currentHit == boxHit2)
   {
      if(timesOnFlipPlat > 2)
      {
         shakeFlipPlat();
         flipPlat.play();
         flipPlatHit.id = "nohit";
         char.currentHit = null;
         char.ground = baseGround;
         junk.currentHit = null;
         junk.ground = baseGround;
         waitForFanDrop();
         delete flipPlat.onEnterFrame;
      }
      else
      {
         timesOnFlipPlat++;
         onFlipPlat = true;
         flipPlat.onEnterFrame = flipPlatActive;
         shakeFlipPlat();
      }
   }
}
function flipPlatActive()
{
   if(char.currentHit != flipPlatHit)
   {
      onFlipPlat = false;
      flipPlat.onEnterFrame = flipPlatWaiting;
   }
}
function shakeFlipPlat()
{
   var wait = 0;
   var startX = flipPlat._x;
   var startY = flipPlat._y;
   flipPlatHit.onEnterFrame = function()
   {
      wait++;
      if(wait > 10)
      {
         flipPlat._x = startX;
         flipPlat._y = startY;
         delete flipPlatHit.onEnterFrame;
      }
      else
      {
         flipPlat._x = startX + randRange(-3,3);
         flipPlat._y = startY + randRange(-3,3);
      }
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 2200;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Engine Room S4";
roomNo = 580;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
var timesOnFlipPlat = 0;
var onFlipPlat = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
secondDropPlat.onEnterFrame = function()
{
   if(char.currentHit == secondDropPlat)
   {
      secondDropWall.id = "nohit";
   }
   else
   {
      secondDropWall.id = "hit";
   }
};
