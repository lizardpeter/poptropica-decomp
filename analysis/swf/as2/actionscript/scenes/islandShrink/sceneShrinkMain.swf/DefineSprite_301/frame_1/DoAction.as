function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car",getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(400,400,0,0,"random");
   char1.avatar.nextFrame();
   char2.createNPC(400,400,0,0,"random");
   char2.avatar.nextFrame();
   _root.blankNPC(char3);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char3);
   if(char.avatar.checkEvent("shrink_gotShrunken") && !char.avatar.checkEvent("shrink_capturedSilva"))
   {
      char.loadScene("BedroomShrunk02",1436,850);
      return undefined;
   }
   if(char.avatar.checkItem(medalNum))
   {
      setEnd();
   }
   else
   {
      setStart();
   }
   setSlide();
   setSwings();
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "You should check out\nthe science fair tonight!";
   char2.interaction = "phrase";
   char2.talkyText = "This place is sweet!";
}
function setEnd()
{
   char1.interaction = "phrase";
   char1.talkyText = "Have you seen C.J.\'s\nscience project!?";
   char2.interaction = "phrase";
   char2.talkyText = "All this candy is making me see\nthings. I thought I saw a tiny\nperson drive by on a little car!";
}
function setSlide()
{
   slideHit1.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         char.airControl = true;
         char.speed += -2;
         if(char.speed < 0)
         {
            char._xscale = char.charScale;
         }
      }
   };
   slideHit2.onEnterFrame = function()
   {
      if(char.currentHit == this && char.speed < -5)
      {
         char.airControl = false;
         char.vSpeed = char.speed * 1.5;
      }
   };
}
function setSwings()
{
   i = 1;
   while(i <= 2)
   {
      swing = this["swing" + i];
      swing.hit = this["swing" + i + "Hit"];
      swing.hit.by = swing.hit._y;
      swing.t = 0;
      swing.mag = 0;
      swing.onEnterFrame = moveSwing;
      i++;
   }
}
function moveSwing()
{
   if(char.currentHit == this.hit)
   {
      if(!this.swinging)
      {
         this.swinging = true;
         this.mag = 10;
         this.t = 0;
      }
   }
   else
   {
      this.swinging = false;
   }
   this.t += 0.5;
   this._yscale = 100 + 0.7 * this.mag * Math.sin(this.t);
   this.hit._y = this.hit.by + this.mag * Math.sin(this.t);
   this.mag *= 0.9;
}
baseGround = 1464;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 467;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
