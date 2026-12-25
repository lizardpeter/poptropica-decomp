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
   loadWimpyChars([OldManwCane]);
}
function initWimpyChars()
{
   OldManwCane.createNPC(200,300,0,0);
   OldManwCane.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   OldManwCane.interaction = "phrase";
   OldManwCane.talkyText = "Hey, get out of here!";
   setElevator();
   if(char.avatar.checkEvent("wimpy_enteredLeisureTowers"))
   {
      openDoor();
   }
   else
   {
      charMask.nextFrame();
      setIntercom();
      char._x = 50;
   }
   _root.makeBackground();
}
function init2()
{
   elevator.play();
}
function setElevator()
{
   elevatorHit.onRollOver = _root.useArrow;
   elevatorHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   elevatorHit.targetFunction = function()
   {
      elevator.play();
   };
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
function openDoor()
{
   doorWall.id = null;
   bgVector.nextFrame();
}
function setIntercom()
{
   intercom.coordinates = new Object();
   intercom.talkHeight = 220;
   intercom.isObject = true;
   intercom.onRollOver = _root.useArrow;
   intercom.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   intercom.targetFunction = buzzIntercom;
}
function buzzIntercom()
{
   _root.manualSay(char,"Hello. Can I come in?");
   _root.takeClick._visible = true;
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      curDialogue = dialogueArray[dialogueNum];
      dialogueNum++;
      if(dialogueNum >= dialogueArray.length)
      {
         dialogueNum = 0;
      }
      _root.manualSay(intercom,curDialogue);
   };
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Leisure Tower Lobby";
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
var curDialogue;
var dialogueArray = new Array("If you\'re selling something,\nI\'m not interested!","Go away, you\njuvenile delinquent!","I\'m gonna call the cops!","I don\'t want any visitors!","This is a retirement\ncommunity! No kids allowed!");
var dialogueNum = 0;
