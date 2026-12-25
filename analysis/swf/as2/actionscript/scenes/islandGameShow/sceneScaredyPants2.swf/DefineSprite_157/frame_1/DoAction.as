function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   cookie = char.avatar.FunBrain_so.data;
   cookie.ScaredyPantsRoundScores = [0,6000,12000];
   makeCreatures();
}
function init2()
{
   onEnterFrame = sceneEnterFrame;
}
function winGame()
{
   if(timePassed <= 50)
   {
      cookie.ScaredyPantsRoundScores = [12000,0,6000];
   }
   else if(timePassed <= 90)
   {
      cookie.ScaredyPantsRoundScores = [6000,0,12000];
   }
   endGame();
}
function endGame()
{
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete this.onEnterFrame;
         char.loadScene("ScaredyPantsIntro",100,100);
      }
   };
}
function makeCreatures()
{
   var _loc3_ = new flash.filters.DropShadowFilter(15,-120,0,0.2,0,0);
   creatures.filters = [_loc3_];
   char.filters = [_loc3_];
   j = 1;
   while(j <= numTypes)
   {
      i = 1;
      while(i <= vectorArt.creature._totalframes)
      {
         this["bm" + vectorArt._currentframe + "_" + i] = new flash.display.BitmapData(vectorArt._width,vectorArt._height,true,16777215);
         this["bm" + vectorArt._currentframe + "_" + i].draw(vectorArt);
         vectorArt.creature.nextFrame();
         i++;
      }
      vectorArt.nextFrame();
      j++;
   }
   vectorArt._visible = false;
   i = 1;
   while(i <= numCreatures)
   {
      mc = creatures.createEmptyMovieClip("mc" + i,i);
      mc.createEmptyMovieClip("art",1);
      mc._x = leftWall + Math.random() * (rightWall - leftWall);
      mc._y = baseGround - Math.random() * 20;
      mc.vx = Math.random() * 10 - 5;
      mc.vy = 0;
      mc.vr = 0;
      mc.frameNum = 1;
      mc.typeNum = i % 3 + 1;
      vectorArt.gotoAndStop(mc.typeNum);
      mc.animationFrames = vectorArt.creature._totalframes;
      mc.art._x -= vectorArt.creature._x;
      mc.art._y -= vectorArt.creature._y;
      mc.animationWait = 0;
      mc.t = 0;
      mc.onEnterFrame = moveCreature;
      mc.onRollOver = _root.useArrow;
      mc.onPress = grabCreature;
      mc.onRelease = mc.onReleaseOutside = dropCreature;
      i++;
   }
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   delete bg.onPress;
   useTargetControl = true;
   char.avatar.mouthFrame = 14;
   char.avatar.head.mouth.gotoAndStop(14);
   i = 1;
   while(i <= 3)
   {
      this["arrow" + i]._alpha = 0;
      i++;
   }
}
function sceneEnterFrame()
{
   wait++;
   if(wait > 31)
   {
      wait = 0;
      timePassed++;
      setClock();
   }
   char.targetX = _xmouse;
   char.maxSpeed = Math.abs(_xmouse - char._x) / 15;
   if(char.maxSpeed > char.runMaxSpeed)
   {
      char.maxSpeed = char.runMaxSpeed;
   }
   else if(char.maxSpeed < char.walkMaxSpeed)
   {
      char.maxSpeed = char.walkMaxSpeed;
   }
   if(Math.abs(char.speed) < 4 && char.charState != "action")
   {
      char.action("tremble");
   }
   var _loc2_ = 0;
   i = 0;
   while(i < prevXArray.length - 1)
   {
      _loc2_ += prevXArray[i] - prevXArray[i + 1];
      i++;
   }
   averageXSpeed = 0.5 * _loc2_ / (prevXArray.length - 1);
   var _loc1_ = 0;
   i = 0;
   while(i < prevYArray.length - 1)
   {
      _loc1_ += prevYArray[i] - prevYArray[i + 1];
      i++;
   }
   averageYSpeed = 0.5 * _loc1_ / (prevYArray.length - 1);
   prevXArray.unshift(_xmouse);
   prevYArray.unshift(_ymouse);
   prevXArray.length = maxPrevLength;
   prevYArray.length = maxPrevLength;
}
function setClock()
{
   minutes = Math.floor(timePassed / 60);
   if(minutes < 10)
   {
      fldDigits1.text = "0" + minutes;
   }
   else
   {
      fldDigits1.text = minutes;
   }
   seconds = timePassed % 60;
   if(seconds < 10)
   {
      fldDigits2.text = "0" + seconds;
   }
   else
   {
      fldDigits2.text = seconds;
   }
}
function removeCreature(clip)
{
   clip.removeMovieClip();
   numCreaturesLeft--;
   if(numCreaturesLeft == 0)
   {
      delete onEnterFrame;
      winGame();
   }
}
function grabCreature()
{
   this.onEnterFrame = carryCreature;
   this.vx = 0;
   this.vy = 0;
   this.onGround = false;
}
function dropCreature()
{
   this.onEnterFrame = moveCreature;
   this.vx = averageXSpeed;
   this.vy = averageYSpeed;
   this._rotation = 0;
}
function moveCreature()
{
   animateBitmaps(this);
   if(this.inBox)
   {
      this.vx = (this.inBox._x - this._x) / 4;
      this.vr = this.vx * 2;
      if(this._y > 420)
      {
         removeCreature(this);
      }
   }
   else
   {
      checkBoxHits(this);
   }
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vr;
   if(this.onGround)
   {
      this._xscale = 100 * (2 * (this.vx < 0) - 1);
   }
   if(!this.removing && this._x > rightWall)
   {
      if(numToRemove > 0)
      {
         numToRemove--;
         this.removing = true;
         this.vx = 5;
      }
      else
      {
         this._x = rightWall;
         this.vx *= -1;
      }
   }
   else if(!this.removing && this._x < leftWall)
   {
      if(numToRemove > 0)
      {
         numToRemove--;
         this.removing = true;
         this.vx = -5;
      }
      else
      {
         this._x = leftWall;
         this.vx *= -1;
      }
   }
   if(this._x < -100 || this._x > rightLimit + 100)
   {
      removeCreature(this);
   }
   if(this._y >= creatureGround)
   {
      this.onGround = true;
      this._y = creatureGround;
      if(Math.abs(this.vx) > 5)
      {
         this.vx *= 0.8;
      }
      this.vy *= -0.8;
      if(this.vy < -16)
      {
         this.vy = -16;
      }
      if(this.vy > -1)
      {
         this.dx = Math.abs(this._x - char._x);
         if(this.dx > 100)
         {
            this.dx = 100;
         }
         this.vy = (- (100 - this.dx)) / 10 - 5;
      }
   }
}
function carryCreature()
{
   animateBitmaps(this);
   this._x = _xmouse;
   this._y = _ymouse;
   this.t += 0.8;
   this._rotation = 10 * Math.sin(this.t);
}
function animateBitmaps(clip)
{
   clip.animationWait++;
   if(clip.animationWait > animationDelay)
   {
      clip.animationWait = 0;
      clip.art.attachBitmap(scene["bm" + clip.typeNum + "_" + clip.frameNum],1,false,true);
      clip.frameNum++;
      if(clip.frameNum > clip.animationFrames)
      {
         clip.frameNum = 1;
      }
   }
}
function checkBoxHits(clip)
{
   i = 1;
   while(i <= 3)
   {
      box = this["box" + i];
      if(clip.vy > 0 && clip.typeNum == i && Math.abs(clip._x - box._x) < 40 && clip.hitTest(box))
      {
         newBox = boxMask.duplicateMovieClip("boxMask" + getNextHighestDepth(),getNextHighestDepth());
         clip.setMask(newBox);
         clip.inBox = box;
         delete clip.onRollOver;
         delete clip.onPress;
         delete clip.onRelease;
         delete clip.onReleaseOutside;
         highlightBox(scene["arrow" + i]);
         if(numCreaturesLeft > 10)
         {
            numToRemove += 3;
         }
      }
      i++;
   }
}
function highlightBox(clip)
{
   clip.t = 0;
   clip.onEnterFrame = function()
   {
      this.t += 0.15707963267948966;
      this._alpha = 100 * Math.sin(this.t);
      if(this.t >= 3.141592653589793)
      {
         this._alpha = 0;
         delete this.onEnterFrame;
      }
   };
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Scaredy Pants 2";
roomNo = 522;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.navBar._visible = false;
rightWall = rightLimit - 50;
leftWall = 50;
creatureGround = baseGround - 0;
scene = this;
numCreatures = 90;
numCreaturesLeft = numCreatures;
numToRemove = 0;
numTypes = 3;
wait = 0;
timePassed = 0;
minutes = 0;
seconds = 0;
maxPrevLength = 4;
prevXArray = [0,0,0,0];
prevYArray = [0,0,0,0];
averageXSpeed = 0;
averageYSpeed = 0;
animationDelay = 1;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
