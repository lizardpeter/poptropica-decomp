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
   loadWimpyChars([FatLady,Gramma,BingoCaller,Bingo_IntimidatingLady,Bingo_FlowerLady,Bingo_TurtleLady]);
}
function initWimpyChars()
{
   FatLady.createNPC(0,0,0,0);
   FatLady.avatar.nextFrame();
   FatLady.isMasked = true;
   Gramma.createNPC(0,0,0,0);
   Gramma.avatar.nextFrame();
   Gramma.isMasked = true;
   Gramma._xscale *= -1;
   BingoCaller.createNPC(0,0,0,0);
   BingoCaller.avatar.nextFrame();
   BingoCaller.isMasked = true;
   Bingo_IntimidatingLady.createNPC(0,0,0,0);
   Bingo_IntimidatingLady.avatar.nextFrame();
   Bingo_IntimidatingLady.isMasked = true;
   Bingo_FlowerLady.createNPC(0,0,0,0);
   Bingo_FlowerLady.avatar.nextFrame();
   Bingo_FlowerLady.isMasked = true;
   Bingo_TurtleLady.createNPC(0,0,0,0);
   Bingo_TurtleLady.avatar.nextFrame();
   Bingo_TurtleLady.isMasked = true;
   loadSharedContent();
}
function init()
{
   changeWimpyAvatar(Gramma,"AvatarBingo");
   Gramma.avatar._yscale = 100;
   Gramma.talkHeight = 110;
   Gramma.interaction = "phrase";
   Gramma.talkyText = "You\'re welcome to play as my guest,\nbut you\'re going to have to find your\nown blotter... I need mine to play!";
   createEmptyMovieClip("GrammaCheck",getNextHighestDepth());
   GrammaCheck.onEnterFrame = function()
   {
      if(!Gramma.engaged && Gramma.charState != "action" && Math.random() * 90 < 1)
      {
         Gramma.action("stamp");
      }
      if(!FatLady.engaged && FatLady.charState != "action" && Math.random() * 120 < 1)
      {
         FatLady.action("blotter");
      }
      if(!BingoCaller.engaged && BingoCaller.charState != "action" && Math.random() * 120 < 1)
      {
         BingoCaller.action("spinCage");
      }
      if(!Bingo_FlowerLady.engaged && Bingo_FlowerLady.charState != "action" && Math.random() * 120 < 1)
      {
         Bingo_FlowerLady.action("blotter");
      }
      if(!Bingo_TurtleLady.engaged && Bingo_TurtleLady.charState != "action" && Math.random() * 120 < 1)
      {
         Bingo_TurtleLady.action("blotter");
      }
   };
   BingoCaller.interaction = "phrase";
   BingoCaller.talkyText = "Once you have a blotter,\nyou can start playing.";
   FatLady.interaction = "phrase";
   FatLady.talkyText = "I never get the good cards.";
   Bingo_IntimidatingLady.interaction = "phrase";
   Bingo_IntimidatingLady.talkyText = "I\'m just here as a spectator.";
   Bingo_FlowerLady.interaction = "phrase";
   Bingo_FlowerLady.talkyText = "Focus. Concentration. Domination!";
   Bingo_TurtleLady.interaction = "phrase";
   Bingo_TurtleLady.talkyText = "Bingo. How could one little\nword mean so much?";
   if(!char.avatar.checkEvent("wimpy_shoveledDrive"))
   {
      Gramma._visible = false;
      BingoCaller.talkyText = "You can\'t play unless\nyou\'re with a resident.";
   }
}
function init2()
{
}
function useBingoTroll()
{
   if(Gramma._visible)
   {
      char.clickClipTarget(bingoTarget);
      bingoTarget.targetFunction = function()
      {
         _root.popup("Wimpy/SpeedBingo.swf",true,true);
      };
   }
   else
   {
      _root.manualSay(char,"I haven\'t been\ninvited to play.");
   }
}
function wonBingoGame()
{
   if(char.avatar.checkEvent("wimpy_wonBingo"))
   {
      _root.manualSay(Gramma,"Good job, you did it\nagain! You won\'t get\nanother prize, though");
   }
   else
   {
      _root.takeClick._visible = true;
      _root.manualSay(Gramma,"Good job! You won\nthe grand prize!");
      Gramma.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char.avatar.getItem(classicalMusicNum);
         char.avatar.completeEvent("wimpy_wonBingo");
         _root.pickedItem = classicalMusicNum;
         _root.popup("getcard.swf");
      };
   }
   _root.closePopup();
}
function lostBingoGame()
{
   _root.manualSay(Gramma,"Don\'t give up hope. Maybe\nyou\'ll win next time!");
   _root.closePopup();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Bingo Hall";
roomNo = 429;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
