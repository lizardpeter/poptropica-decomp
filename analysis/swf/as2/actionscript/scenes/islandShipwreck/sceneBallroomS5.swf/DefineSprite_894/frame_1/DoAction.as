function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   sharedContent.makeWater(0,water);
   sharedContent.addOxygenStream(738,1127,0,-5);
   sharedContent.addOxygenStream(1300,485,10,0);
   sharedContent.addOxygenStream(1768,193,0,10);
   sharedContent.addOxygenBubble(2120,195);
   sharedContent.addOxygenBubble(1185,550);
   sharedContent.addOxygenBubble(900,420);
   sharedContent.addOxygenBubble(355,635);
   i = 0;
   while(i < 4)
   {
      this["j" + i].vx = getRandom(-12,-1);
      this["j" + i].xbase = this["j" + i]._x;
      this["j" + i].vy = getRandom(-6,-3);
      this["j" + i].ybase = this["j" + i]._y;
      i++;
   }
   this.onEnterFrame = moveJellies;
   topExit.onPress = function()
   {
      this.onEnterFrame = function()
      {
         if(char._y < 400)
         {
            delete this.onEnterFrame;
            char.loadScene("HallwayS5",1614,270,"Shipwreck");
         }
      };
   };
}
function init2()
{
}
function moveJellies()
{
   i = 0;
   while(i < 4)
   {
      this["j" + i]._x += this["j" + i].vx;
      this["j" + i].vx += 0.005 * (this["j" + i].xbase - this["j" + i]._x);
      if(Math.abs(this["j" + i].vx) > 1)
      {
         this["j" + i].vx *= 0.8;
      }
      this["j" + i]._y += this["j" + i].vy;
      this["j" + i].vy += 0.005 * (this["j" + i].ybase - this["j" + i]._y);
      if(Math.abs(this["j" + i].vy) > 1)
      {
         this["j" + i].vy *= 0.8;
      }
      i++;
   }
}
function getRandom(min, max)
{
   randno = Math.ceil(Math.random() * (max - min)) + min;
   return randno;
}
baseGround = 1203;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 579;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.loadSceneChars(0);
