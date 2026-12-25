function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("WimpyLoadCheck",getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function initWimpyChars()
{
   Greg.createNPC(200,100,0,0);
   Greg.avatar.nextFrame();
   TruckDriver.createNPC(100,100,0,0);
   TruckDriver.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   if(char.avatar.FunBrain_so.data.WimpyFloor)
   {
      floorNum = char.avatar.FunBrain_so.data.WimpyFloor;
   }
   setDoors();
}
function init2()
{
   elevator.play();
}
function setMirros()
{
   i = 1;
   while(i <= 2)
   {
      if(this["mirror" + i]._visible)
      {
         mirrorMask = this["mirrorMask" + i];
         mirrorClip = createEmptyMovieClip("mirrorClip" + i,getNextHighestDepth());
         mirrorClip.swapDepths(char);
         mirrorClip._x = mirrorMask._x;
         mirrorClip._y = mirrorMask._y;
         mirrorClip.mirror = this["mirror" + i];
         mirrorClip.charMatrix = new flash.geom.Matrix();
         mirrorClip.charBitmap = new flash.display.BitmapData(mirrorMask._width + 20,mirrorMask._height + 20,true,16777215);
         mirrorClip.charMatrix.translate(- mirrorClip._x + 20,- mirrorClip._y - 50);
         mirrorClip.attachBitmap(mirrorClip.charBitmap,1);
         mirrorClip._alpha = 15;
         mirrorClip.setMask(mirrorMask);
         mirrorClip.onEnterFrame = function()
         {
            this.mirror._visible = false;
            this._visible = false;
            this.charBitmap.draw(this._parent,this.charMatrix);
            this.mirror._visible = true;
            this._visible = true;
         };
      }
      else
      {
         this["mirrorMask" + i]._visible = false;
      }
      i++;
   }
}
function setDoors()
{
   i = 0;
   while(i <= 6)
   {
      door = this["door" + i];
      door.coordinates = new Object();
      door.talkHeight = 180;
      door.isObject = true;
      door.onRollOver = _root.useArrow;
      door.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      door.targetFunction = function()
      {
         curDoor = this;
         char.action("knock");
      };
      i++;
   }
   door0.targetFunction = function()
   {
      elevator.play();
   };
   i = 1;
   while(i <= 6)
   {
      door = bgVector["door" + i];
      door.fldRoom.text = floorNum + "-" + letterArray[i - 1];
      i++;
   }
   if(floorNum % 2 == 1)
   {
      mirror1.nextFrame();
      mirror2.nextFrame();
      mirrorMask1.nextFrame();
      mirrorMask2.nextFrame();
   }
   bgVector.fldFloor.text = "floor " + floorNum;
   _root.makeBackground();
   setMirros();
}
function knockFunction()
{
   curDialogue = dialogueArray[dialogueNum];
   dialogueNum++;
   if(dialogueNum >= dialogueArray.length)
   {
      dialogueNum = 0;
   }
   if(floorNum == 33 && curDoor == door3)
   {
      curDialogue = "Come in!";
      _root.takeClick._visible = true;
      curDoor.sayFunction = function()
      {
         char.loadScene("GrandpasApartment",1360,418,"Wimpy");
      };
   }
   _root.manualSay(curDoor,curDialogue);
}
function enterElevator()
{
   _root.popup("Wimpy/elevator.swf",true);
   _root.closePopupFunction = function()
   {
      elevator.play();
      delete _root.closePopupFunction;
   };
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Leisure Tower Hallways";
roomNo = 427;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
_root.loadSceneChars(0);
var curDoor;
var curDialogue;
var dialogueArray = new Array("Go away!","Not interested!","Go sell your cookies\nsomewhere else!","Hey! No kids allowed here!","You must be in\nthe wrong place!","Take a hike, kid!","I\'m taking a nap!");
var dialogueNum = 0;
var floorNum = 1;
var letterArray = new Array("A","B","C","D","E","F");
