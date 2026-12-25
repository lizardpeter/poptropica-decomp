function init()
{
   textCut.swapDepths(getNextHighestDepth());
   if(char.avatar.checkEvent("cf_beatBoss"))
   {
      char1._visible = false;
      char2._visible = false;
      chair._visible = false;
      watch._visible = false;
   }
   else if(char.avatar.checkEvent("cf_escapedBonds"))
   {
      charBalloon.shape.onRelease();
      char2._visible = false;
      chair._visible = false;
      watch._visible = false;
      char1._x = char._x;
      char1.followPlayer(char);
      char1.interaction = "phrase";
      char1.talkyText = "Now let\'s go catch\nthe Black Widow!";
   }
   else
   {
      charBalloon.shape.onRelease();
      setChair();
   }
}
function setChair()
{
   savedPress = char1.onPress;
   delete char1.onPress;
   delete char1.onRollOver;
   savedEnterFrame = char.onEnterFrame;
   char.onEnterFrame = function()
   {
      this._x = chair._x;
      this._y = chair._y;
   };
   delete myChar.onEnterFrame;
   myChar.action("sit");
   char._xscale = - char.charScale;
   char1.avatar.loadPart("overshirt","tied");
   char1.avatar.arm1._visible = char1.avatar.arm2._visible = char1.avatar.hand1._visible = char1.avatar.hand2._visible = false;
   char1.avatar.gotoAndPlay("sit");
   myChar._xscale = myChar.charScale = -100;
   char._visible = false;
   exit._visible = false;
   exitUp._visible = false;
   savedMouth = char.avatar.head.mouth;
   savedMouthFrame = char.avatar.mouthFrame;
   savedCharScale = char.charScale;
   char.charScale = 125;
   char.avatar.mouthFrame = myChar.avatar.mouthFrame;
   char.avatar.head.mouth = myChar.avatar.head.mouth;
   chair.vx = 0;
   init2 = function()
   {
      _root.takeClick._visible = true;
      if(char.avatar.FunBrain_so.data.cf_replayingChair)
      {
         char.avatar.FunBrain_so.data.cf_replayingChair = false;
         startChair();
      }
      else
      {
         textCut._visible = true;
         textCut._x = char._x;
         textCut._alpha = 400;
         textCut.onEnterFrame = function()
         {
            this._alpha -= 3;
            if(this._alpha < 0)
            {
               delete this.onEnterFrame;
               this._visible = false;
               talkWidow();
            }
         };
      }
   };
}
function talkWidow()
{
   _root.manualSay(char,"Who ARE you?");
   char.sayFunction = function()
   {
      _root.manualSay(char2,"I am the Black Widow - the\nworld\'s greatest art thief!");
      char2.sayFunction = function()
      {
         _root.manualSay(char,"But...but...I thought\nyou were a cop!?");
         char.sayFunction = function()
         {
            _root.manualSay(char2,"Enough! I\'m asking\nthe questions here!");
            char2.sayFunction = function()
            {
               _root.manualSay(char2,"I know you spoke to that cursed\nCurator. You know where all\nthe art is being hidden! Tell me!");
               char2.sayFunction = function()
               {
                  _root.manualSay(char,"I have no idea!");
                  char.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.manualSay(char2,"Don\'t get comfortable.\nI\'ll be back!");
                     char2.sayFunction = function()
                     {
                        delete this.sayFunction;
                        moveWidow();
                     };
                  };
               };
            };
         };
      };
   };
}
function moveWidow()
{
   char2.isChar = true;
   char2.clickClipTarget(walkTarget);
   walkTarget.targetFunction = function()
   {
      char2._visible = false;
      talkShadyGuy1();
   };
}
function talkShadyGuy1()
{
   panChar = camTarget;
   _root.manualSay(char,"And you?! You set me up! Man,\nI can\'t stand anyone in this room\n– well, except for me... Me, I like.");
   char.sayFunction = function()
   {
      _root.manualSay(char1,"I\'m afraid we\'ve both\nbeen set up, my friend.");
      char1.sayFunction = function()
      {
         _root.manualSay(char1,"For years I\'ve been the\nBlack Widow\'s right hand man,\nbut now she\'s betrayed me.");
         char1.sayFunction = function()
         {
            _root.manualSay(char1,"C\'mon, see if you can\nwork your way over here\nand I will untie you.");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               delete char.sayFunction;
               panChar = char;
               startChair();
            };
         };
      };
   };
}
function startChair()
{
   _root.takeClick._visible = false;
   char2._visible = false;
   var _loc3_ = 0;
   if(_loc3_ < 0)
   {
      pivot = RIGHT;
   }
   else
   {
      pivot = LEFT;
   }
   doTilt(_loc3_);
   w = 0;
   lastx = this._xmouse - midx;
   this.onEnterFrame = balance;
   this.onMouseMove = doInput;
}
function balance()
{
   var _loc2_ = Math.abs(theta);
   if(_loc2_ >= 1.5707963267948966)
   {
      theta = (- pivot) * 1.5707963267948966;
      doTilt(theta);
      if(!winning)
      {
         delete onEnterFrame;
         _root.takeClick._visible = true;
         _root.popup("counter/lose.swf",true,false,true);
      }
      return undefined;
   }
   var _loc3_ = 0;
   if(Math.abs(theta) < 0.02)
   {
      if(Math.abs(w) <= 0.02)
      {
         w = 0;
         theta = 0;
      }
   }
   else if(theta < 0)
   {
      pivot = RIGHT;
      _loc3_ = g;
   }
   else if(theta > 0)
   {
      pivot = LEFT;
      _loc3_ = g;
   }
   w += pivot * _loc3_ * (Math.cos(_loc2_) - 1.2 * Math.sin(_loc2_)) - force;
   w *= 0.9;
   chair._x += chair.vx;
   chair.vx *= 0.8;
   midx = chair._x;
   force *= 0.6;
   theta += w;
   doTilt(theta);
   if(!winning && chair._x < chair2._x + 20)
   {
      winning = true;
      _root.takeClick._visible = true;
      delete onMouseMove;
      showTextCut();
   }
}
function doInput()
{
   var _loc2_ = this._xmouse - midx;
   var _loc3_ = getTimer() - lastt;
   if(_loc3_ < 100)
   {
      return undefined;
   }
   oldv = (_loc2_ - oldx) / _loc3_;
   if(_loc2_ * oldx <= 0)
   {
      force = oldv / 50;
      chair.vx += 8 * R * force;
      if(chair.vx <= 4 && chair.vx >= -4)
      {
         chair.vx = 0;
      }
   }
   oldx = _loc2_;
   lastt = getTimer();
}
function doTilt(phi)
{
   var _loc1_ = chair.slope;
   _loc1_._rotation = DEG_PER_RAD * phi;
   var _loc2_ = pivot * R;
   var _loc5_ = _loc2_ * Math.cos(phi);
   var _loc4_ = _loc2_ * Math.sin(phi);
   _loc1_._x = _loc2_ - _loc5_;
   _loc1_._y = _loc4_;
   theta = phi;
}
function showTextCut()
{
   textCut._alpha = 0;
   textCut.nextFrame();
   textCut._visible = true;
   textCut._x = char._x;
   textCut.onEnterFrame = function()
   {
      this._alpha += 3;
      if(this._alpha > 200)
      {
         showRealChar();
         this.onEnterFrame = function()
         {
            this._alpha -= 3;
            if(this._alpha < 0)
            {
               delete this.onEnterFrame;
               this._visible = false;
               talkShadyGuy();
            }
         };
      }
   };
}
function showRealChar()
{
   char1.onRollOver = _root.useArrow;
   char1.onPress = savedPress;
   char.avatar.completeEvent("cf_escapedBonds");
   char.onEnterFrame = savedEnterFrame;
   char.charScale = savedCharScale;
   char.avatar.mouthFrame = savedMouthFrame;
   char.avatar.head.mouth = savedMouth;
   char._xscale = char.charScale;
   myChar._visible = false;
   char._visible = true;
   exit._visible = true;
   exitUp._visible = true;
   delete onEnterFrame;
   char1._x = char1.targetX = char._x - 120;
   char1.baseGround = char1.ground = char1._y = baseGround;
   char1.avatar.loadPart("overshirt",char1.avatar.overshirtFrame);
   char1.avatar.arm1._visible = char1.avatar.arm2._visible = char1.avatar.hand1._visible = char1.avatar.hand2._visible = true;
   char1.charState = null;
   char1._xscale = - char1.charScale;
}
function talkShadyGuy()
{
   _root.manualSay(char1,"Now let\'s go catch\nthe Black Widow!");
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      char1.interaction = "phrase";
      char1.talkyText = "Now let\'s go catch\nthe Black Widow!";
      char1.followPlayer(char);
      _root.takeClick._visible = false;
   };
}
function loadChars()
{
   var Chars = new Array();
   var loader = new MovieClipLoader();
   loader.loadClip("char.swf",char);
   Chars.push(char);
   loader.loadClip("char.swf",myChar);
   Chars.push(myChar);
   loader.loadClip("char.swf",char1);
   Chars.push(char1);
   loader.loadClip("char.swf",char2);
   Chars.push(char2);
   this.createEmptyMovieClip("loadCheck",1);
   loadCheck.onEnterFrame = function()
   {
      if(Chars.length <= 0)
      {
         this.removeMovieClip();
         delete loader;
         initChars();
         return undefined;
      }
      var _loc2_ = 0;
      while(_loc2_ < Chars.length)
      {
         if(Chars[_loc2_].loadingFinished)
         {
            Chars.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ + 1;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   myChar.createBackPlayer();
   myChar.avatar.mouthFrame = 14;
   myChar.avatar.overshirtFrame = "tied";
   myChar.avatar.arm1._visible = myChar.avatar.arm2._visible = myChar.avatar.hand1._visible = myChar.avatar.hand2._visible = false;
   myChar.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,14267522,3416598,"open","shadyCop","shadyCop","shadyCop",1,"shadyCop","shadyCop",1,1,"shadyCop","shadyCop");
   char1.avatar.nextFrame();
   char2.createNPC(0,0,0,0,"specific",0,null,16506823,0,"squint","blackWidow","blackWidow2",1,"blackWidow2","blackWidow2","SS",1,1,1,"blackWidow2");
   char2.avatar.nextFrame();
   char2.avatar.meanEyes();
   _root.nextFrame();
}
baseGround = 510;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2295;
upLimit = 0;
downLimit = 580;
roomName = "Black Widow\'s Interrogation Room";
roomNo = 217;
hasItems = false;
WATCH_NUM = 141;
textCut._visible = false;
var DEG_PER_RAD = -57.29577951308232;
var LEFT = -1;
var RIGHT = 1;
var g = 0.02;
var w;
var theta;
var force = 0;
var lastx = 0;
var lastt = 0;
var oldx = 0;
var oldv = 0;
var midx = chair._x;
var slide = 0;
var by = char.slope._y;
var R = 37;
var pivot;
var myChar = chair.slope.char;
loadChars();
_root.makeBackground();
