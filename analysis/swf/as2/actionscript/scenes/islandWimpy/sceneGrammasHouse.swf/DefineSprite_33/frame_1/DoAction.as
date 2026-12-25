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
   loadWimpyChars([Gramma]);
}
function initWimpyChars()
{
   Gramma.createNPC(0,0,0,0);
   Gramma.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   if(char.avatar.checkEvent("wimpy_shoveledDrive"))
   {
      Gramma._visible = false;
   }
   else
   {
      Gramma.interaction = "chat";
      Gramma.q1 = "Who are you, Ma\'am?";
      Gramma.a1 = "I\'m Greg\'s Gramma.";
      Gramma.q2 = "Have you seen Manny?";
      Gramma.a2 = "Yes, he was here earlier!\nHe seemed to be looking for\nsomething. I don\'t know what!";
      Gramma.q3 = "Can you help me\nlook for him?";
      Gramma.a3 = "I can drive around and\nlook for him if you can\nshovel my driveway!";
   }
   pic1.onRelease = function()
   {
      zoomArea = this;
      _root.popup("Wimpy/zoomIn.swf",true);
      if(Gramma._visible)
      {
         _root.closePopupFunction = function()
         {
            Gramma._xscale = 100;
            _root.manualSay(Gramma,"That\'s what my grandson\nGregory made for me!");
            delete _root.closePopupFunction;
         };
      }
   };
   pic2.onRelease = function()
   {
      zoomArea = this;
      _root.popup("Wimpy/zoomIn.swf",true);
      if(Gramma._visible)
      {
         _root.closePopupFunction = function()
         {
            Gramma._xscale = -100;
            _root.manualSay(Gramma,"I love all my\ngrandchildren the same!");
            delete _root.closePopupFunction;
         };
      }
   };
}
function init2()
{
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Grammas House";
roomNo = 424;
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
_root.makeBackground();
_root.loadSceneChars(0);
