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
   loadWimpyChars([Grandpa]);
}
function initWimpyChars()
{
   Grandpa.createNPC(0,0,0,0);
   Grandpa.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   char.avatar.FunBrain_so.data.WimpyFloor = 33;
   char.avatar.completeEvent("wimpy_enteredLeisureTowers");
   Grandpa._xscale = - Grandpa._xscale;
   if(!char.avatar.checkEvent("wimpy_wokeGrandpa"))
   {
      Grandpa.avatar.gotoAndPlay("snore");
      setChat();
      chair_mc.onRollOver = _root.useArrow;
      chair_mc.onPress = function()
      {
         _root.takeClick._visible = true;
         delete chair_mc.onPress;
         delete chair_mc.onRollOver;
         moveChar(455,465,-1,2);
         char.avatar.completeEvent("wimpy_wokeGrandpa");
      };
   }
   else if(!char.avatar.checkEvent("wimpy_ateSalad"))
   {
      Grandpa.avatar.gotoAndPlay("stand");
      if(!char.avatar.checkEvent("wimpy_grandpaChat"))
      {
         setChat();
      }
      else
      {
         setGameStart();
      }
   }
   else
   {
      Grandpa.avatar.gotoAndPlay("stand");
      setReplay();
   }
}
function init2()
{
}
function closePopUp()
{
   _root.takeClick._visible = true;
   _root.manualSay(Grandpa,"Why, there he is! He\'s right\nin front of the building!");
   char.avatar.completeEvent("wimpy_flipChannels");
   char.avatar.completeEvent("wimpy_sawMannyOnScooter");
   Grandpa.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
   };
   setReplay();
   _root.savedClose();
   _root.closePopup();
}
function finishGame(bol)
{
   if(!char.avatar.checkEvent("wimpy_ateSalad"))
   {
      if(bol == true)
      {
         _root.takeClick._visible = true;
         char.avatar.completeEvent("wimpy_ateSalad");
         _root.manualSay(Grandpa,"I\'ll tell you where I\nsaw Manny... on the\nLeisure Towers security camera!");
         Grandpa.sayFunction = function()
         {
            _root.takeClick._visible = false;
            delete this.sayFunction;
            _root.popup("Wimpy/ScooterPopUp.swf",true,true);
         };
      }
      else
      {
         _root.takeClick._visible = true;
         _root.manualSay(Grandpa,"What, you don\'t like my salad?\nNow I\'ve lost my train of\nthought... I\'ll have to start\nover from the beginning!");
         Grandpa.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            setGameRetry();
         };
      }
   }
   else
   {
      _root.takeClick._visible = true;
      if(bol == true)
      {
         _root.manualSay(Grandpa,"You really like my salad!");
      }
      else
      {
         _root.manualSay(Grandpa,"You didn\'t eat it all!");
      }
      Grandpa.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         setReplay();
      };
   }
   _root.pointer._alpha = 100;
   _root.savedClose();
   _root.closePopup();
}
function setChat()
{
   Grandpa.interaction = "chat";
   Grandpa.q1 = "Who are you?";
   Grandpa.a1 = "I\'m Gregory\'s Grandpa!\nHe\'s my favorite grandson.";
   Grandpa.q2 = "Have you seen Manny?";
   Grandpa.a2 = "Why, as a matter of fact, I have!";
   Grandpa.q3 = "Where is Manny?";
   Grandpa.a3 = "I\'ll tell you over lunch!";
   Grandpa.askFunction3 = function()
   {
      delete Grandpa.askFunction3;
      _root.takeClick._visible = true;
   };
   Grandpa.chatFunction3 = function()
   {
      delete Grandpa.chatFunction3;
      char.avatar.completeEvent("wimpy_grandpaChat");
      _root.takeClick._visible = false;
      doStartGame();
   };
}
function setReplay()
{
   Grandpa.onPress = function()
   {
      _root.manualSay(Grandpa,"Still hungry?");
      Grandpa.sayFunction = function()
      {
         delete this.sayFunction;
         startMiniGame();
      };
   };
}
function setGameRetry()
{
   Grandpa.onPress = function()
   {
      _root.manualSay(Grandpa,"Want to try again?");
      Grandpa.sayFunction = function()
      {
         delete this.sayFunction;
         startMiniGame();
      };
   };
}
function doStartGame()
{
   Grandpa.interaction = "phrase";
   Grandpa.talkyText = "Have some watercress salad.";
   Grandpa.sayFunction = function()
   {
      delete this.sayFunction;
      startMiniGame();
   };
}
function setGameStart()
{
   Grandpa.onPress = function()
   {
      _root.manualSay(Grandpa,"Have some watercress salad.");
      Grandpa.sayFunction = function()
      {
         delete this.sayFunction;
         startMiniGame();
      };
   };
}
function startMiniGame()
{
   _root.takeClick._visible = false;
   _root.popup("Wimpy/lunchDown.swf",true,true);
}
function moveChar(l, r, dir, t)
{
   thescale = char._xscale;
   cnt = 0;
   if(!(char._x > l && char._x < r))
   {
      char.avatar.gotoAndPlay("walkstart");
   }
   this.onEnterFrame = function()
   {
      thescale = char._xscale;
      if(char._x >= l && char._x <= r)
      {
         if(char._xscale < 0 && dir == 1)
         {
            char._xscale = - char._xscale;
         }
         if(char._xscale > 0 && dir == -1)
         {
            char._xscale = - char._xscale;
         }
         if(t == 2)
         {
            char.avatar.gotoAndPlay("push");
            cnt++;
            if(cnt == 10)
            {
               delete this.onEnterFrame;
               Grandpa.avatar.gotoAndPlay("awake");
               char.avatar.gotoAndPlay("stand");
               _root.takeClick._visible = false;
               delete chair_mc.onRollOver;
               delete chair_mc.onPress;
            }
         }
         else if(t == 0)
         {
            char.avatar.gotoAndPlay("stand");
            chair_mc._visible = false;
            delete this.onEnterFrame;
         }
         else if(t == 1)
         {
            char.avatar.head.mouth.gotoAndStop("talk");
         }
      }
      else if(char._x < l)
      {
         thescale = char._xscale;
         if(char._xscale > 0)
         {
            char._xscale = - char._xscale;
         }
         char._x += 10;
      }
      else if(char._x > r)
      {
         thescale = char._xscale;
         if(char._xscale < 0)
         {
            char._xscale = - char._xscale;
         }
         char._x -= 10;
      }
   };
}
baseGround = 418;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Grandpas Apartment";
roomNo = 428;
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
