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
   loadWimpyChars([Rowley]);
}
function initWimpyChars()
{
   Rowley.createNPC(0,0,0,0);
   Rowley.avatar.nextFrame();
   changeWimpyAvatar(Rowley,"AvatarSitting");
   loadSharedContent();
}
function init()
{
   if(!char.avatar.checkItem(joshieCardNum))
   {
      this.onEnterFrame = onEF;
   }
   else
   {
      Rowley.interaction = "phrase";
      Rowley.talkyText = "Thanks for getting my game back.";
   }
   door.targetFunction = function()
   {
      _root.manualSay(char,"It\'s Mr. Jefferson\'s office...\nI\'d better not go in there!");
   };
}
function init2()
{
   Rowley.action("sit");
}
function onEF()
{
   if(Math.abs(char._x - Rowley._x) < 400)
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(talkTarget);
      talkTarget.targetFunction = function()
      {
         char.sayFunction = function()
         {
            _root.pickedItem = twistedGameNum;
            _root.giveTarget = Rowley;
            _root.popup("givecard.swf");
            Rowley.giveFunction = function()
            {
               char.avatar.deleteItem(twistedGameNum);
               Rowley.sayFunction = function()
               {
                  _root.pickedItem = joshieCardNum;
                  _root.popup("getcard.swf");
                  char.avatar.getItem(joshieCardNum);
                  Rowley.interaction = "phrase";
                  Rowley.talkyText = "Thanks for getting my game back.";
                  _root.takeClick._visible = false;
                  delete this.sayFunction;
               };
               _root.manualSay(Rowley,"Yay! Thank you! And take this\nas a thank-you gift!");
               Rowley.action("happy");
            };
            delete this.sayFunction;
         };
         Rowley.avatar.head.mouth.gotoAndStop("smiling");
         _root.manualSay(char,"I found your Rumble Bike,\nand here\'s your game back!");
      };
      delete this.onEnterFrame;
   }
}
baseGround = 450;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Rowley\'s House";
roomNo = 422;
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
_root.makeForeground();
_root.loadSceneChars(0);
