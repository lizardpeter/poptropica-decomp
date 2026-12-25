function loadPeanutsChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandPeanuts/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("PeanutsLoadCheck",getNextHighestDepth());
   PeanutsLoadCheck.onEnterFrame = function()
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
                  changePeanutsMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changePeanutsEyes(this,this.curEyes);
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
         initPeanutsChars();
         this.removeMovieClip();
      }
   };
}
function changePeanutsAvatar(clip, newAvatar)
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
function changePeanutsMouth(clip, newMouth)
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
function changePeanutsEyes(clip, newEyes)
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
function makeNight()
{
   if(bd)
   {
      bdVector.nextFrame();
      _root.makeBackdrop();
   }
   if(bg)
   {
      bgVector.nextFrame();
      _root.makeBackground();
   }
   if(fg)
   {
      fgVector.nextFrame();
      _root.makeForeground();
   }
}
function init()
{
   char.avatar.completeEvent("peanuts_turnedNight");
   halloweenMask._visible = false;
   if(!char.avatar.checkItem(maskNum))
   {
      showHalloweenMask();
   }
   setDoor();
}
function init2()
{
}
function setDoor()
{
   door.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   door.targetFunction = function()
   {
      if(char.avatar.facialFrame == "peanutsMask")
      {
         _root.takeClick._visible = true;
         _root.manualSay(Violet,"Come on in and\njoin the party!");
         Violet.sayFunction = function()
         {
            char.avatar.FunBrain_so.data.endingPeanutsDream = true;
            char.exitRoom(door);
         };
      }
      else
      {
         _root.manualSay(Violet,"Come back when you\'re\ndressed for Halloween!");
      }
   };
}
function showHalloweenMask()
{
   halloweenMask._visible = true;
   halloweenMask.id = "hit";
   halloweenMask.item = maskNum;
   halloweenMask.funcName = "itemHit";
   halloweenMask.onRollOver = _root.useArrow;
   halloweenMask.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Snoopy,Violet]);
}
function initPeanutsChars()
{
   Snoopy.createNPC(600,600,0,0);
   Snoopy.avatar.nextFrame();
   Snoopy.interaction = "none";
   changePeanutsAvatar(Snoopy,"AvatarSneak");
   Violet.createNPC(0,0,0,0);
   Violet.avatar.nextFrame();
   Violet.interaction = "none";
   Violet._visible = false;
   Violet.talkHeight = 180;
   _root.nextFrame();
}
baseGround = 754;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "French Farmhouse";
roomNo = 357;
hasItems = false;
bagNum = 220;
suckerNum = 221;
invitationNum = 222;
blanketNum = 223;
footballNum = 224;
penNum = 225;
maskNum = 226;
candyNum = 227;
medallionNum = 1015;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
