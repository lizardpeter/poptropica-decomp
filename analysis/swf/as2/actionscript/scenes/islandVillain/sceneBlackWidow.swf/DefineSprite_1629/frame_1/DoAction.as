function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function setHitBlock()
{
   hand = char.avatar.hand1;
   arm = char.avatar.arm1;
   item = char.avatar.item;
   item.savedEnterFrame = item.onEnterFrame;
   delete item.onEnterFrame;
   targetBlockX = char._x;
   targetBlockY = char._y;
   createEmptyMovieClip("pickSwinger",getNextHighestDepth());
   sprayCont = item.createEmptyMovieClip("sprayCont",getNextHighestDepth());
   sprayCont._x = -21;
   sprayCont._y = 61;
   sprayCont._rotation = 11;
   pickSwinger.mag = 0;
   pickSwinger.t = 0;
   pickSwinger.onEnterFrame = swingPick;
}
function hitBlock(clip)
{
   curGraffiti = clip;
   targetBlockX = clip._x + blockSize / 2;
   targetBlockY = clip._y + blockSize / 2;
   pickSwinger.t = 1.5707963267948966;
   pickSwinger.mag = 20;
   if(char._x > clip._x)
   {
      if(char._xscale < 0)
      {
         char._xscale *= -1;
      }
   }
   else if(char._xscale > 0)
   {
      char._xscale *= -1;
   }
   spray(clip);
}
function spray(clip)
{
   var countOffset = 0;
   cleaning = true;
   var _loc5_ = char._x - clip._x;
   var _loc4_ = char._y - clip._y;
   var dist = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
   if(dist > 400)
   {
      dist == 400;
   }
   sprayCont.onEnterFrame = function()
   {
      countOffset++;
      var _loc3_;
      var _loc2_;
      if(countOffset < 13)
      {
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            counter++;
            _loc2_ = sprayCont.attachMovie("drop","drop" + counter,sprayCont.getNextHighestDepth());
            _loc2_.speedX = randRange(-8,8);
            _loc2_.speedY = randRange(20,30);
            _loc2_.dist = dist + randRange(120,120);
            _loc2_.scaler = char._xscale;
            _loc2_.onEnterFrame = moveDrops;
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         delete this.onEnterFrame;
      }
      if(char._x > clip._x)
      {
         if(char._xscale < 0)
         {
            delete this.onEnterFrame;
            pickSwinger.mag = 0;
            cleaning = false;
         }
      }
      else if(char._xscale > 0)
      {
         delete this.onEnterFrame;
         pickSwinger.mag = 0;
         cleaning = false;
      }
   };
}
function moveDrops()
{
   if(char._xscale == this.scaler)
   {
      if(this._y < this.dist)
      {
         this._x += this.speedX;
         this._y += this.speedY;
      }
      else
      {
         this.unloadMovie();
      }
   }
   else
   {
      this.unloadMovie();
   }
}
function swingPick()
{
   if(this.mag > 0)
   {
      this.dx = char.dir * (targetBlockX - char._x);
      this.dy = targetBlockY - (char._y - char.charScale / 2);
      this.radians = Math.atan2(this.dy,this.dx);
      this.gx = arm._x + 60 * Math.cos(this.radians);
      this.gy = arm._y + 60 * Math.sin(this.radians) - Math.abs(this.mag * Math.sin(this.t));
      item._rotation = 180 * this.radians / 3.141592653589793 + 180 + Math.abs(0.1 * this.mag * Math.sin(this.t)) + 90;
      this.t += 0.4;
      if(this.t >= 12.566370614359172)
      {
         this.mag = 0;
         cleaning = false;
      }
   }
   else
   {
      this.gx = 30;
      this.gy = 30;
      item._rotation = 0;
   }
   hand._x += (this.gx - hand._x) / 2;
   hand._y += (this.gy - hand._y) / 2;
   item._x = hand._x;
   item._y = hand._y;
}
function initGraffiti()
{
   var _loc4_ = 0;
   var _loc3_;
   while(_loc4_ < graffitis.length)
   {
      _loc3_ = graffitis[_loc4_];
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = function()
      {
         if(char.avatar.itemFrame == "sv_sprayer")
         {
            if(firstClick)
            {
               setHitBlock();
               firstClick = false;
            }
            hitBlock(this);
            char.action("saluteend");
         }
         else
         {
            _root.manualSay(char,"I need to clean\nthis up.");
         }
      };
      _loc3_.onEnterFrame = graffitiEF;
      _loc3_.removed = false;
      _loc4_ = _loc4_ + 1;
   }
}
function graffitiEF()
{
   if(Math.abs(this._x - char._x) < 200 && Math.abs(this._y - char._y) < 200)
   {
      if(cleaning)
      {
         if(curGraffiti == this)
         {
            if(!isFinalGraffiti)
            {
               if(this._alpha > 20)
               {
                  this._alpha -= 1;
               }
               else
               {
                  this._visible = false;
                  this.removed = true;
                  delete this.onRollOver;
                  delete this.onPress;
                  delete this.onEnterFrame;
               }
            }
            else if(this.aNum > 20)
            {
               this.aNum -= 1;
            }
            else if(this.painting._currentframe == 1)
            {
               this.painting.gotoAndPlay(2);
            }
         }
      }
   }
}
function startSpiders()
{
   var _loc2_ = 0;
   while(_loc2_ < spiders.length)
   {
      spiders[_loc2_].box = this["track" + (_loc2_ + 1)];
      moveSpider(spiders[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   spider1.onEnterFrame = testSpiders;
}
function moveSpider(s)
{
   s.dlay = Math.random() * 2;
   s.targ = randRange(s.box._y,s.box._y + s.box._height);
   caurina.transitions.Tweener.addTween(s,{_y:s.targ,time:2,delay:s.dlay,transition:"easeOutElastic",onComplete:moveSpider,onCompleteParams:[s]});
}
function testSpiders()
{
   var _loc2_ = 0;
   while(_loc2_ < spiders.length)
   {
      if(this._parent.spiders[_loc2_].hit.hitTest(char.hit))
      {
         ouch(this._parent.spiders[_loc2_]);
      }
      _loc2_ = _loc2_ + 1;
   }
}
function removeSpiders()
{
   delete spider1.onEnterFrame;
   var _loc1_ = 0;
   while(_loc1_ < spiders.length)
   {
      caurina.transitions.Tweener.addTween(spiders[_loc1_],{_y:-55,time:8,delay:0,transition:"easeInOutSine"});
      _loc1_ = _loc1_ + 1;
   }
}
function ouch(h)
{
   var _loc1_;
   if(!paintingClicked)
   {
      _loc1_ = 0;
      if(h._x < char._x)
      {
         _loc1_ = 15;
      }
      else
      {
         _loc1_ = -15;
      }
      char.enemyHit(char,-2,-15,_loc1_,"ouch");
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",0,"undefined",16506823,0,"squint","blackWidow","blackWidow2",1,"blackWidow2","blackWidow2","SS",1,1,1,"blackWidow2");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   savedOnRollOver = char1.onRollOver;
   savedOnPress = char1.onPress;
   savedOnEnterFrame = char1.onEnterFrame;
   picassoExit.targetFunction = clickPainting;
   monetExit.targetFunction = clickPainting;
   vanGoghExit.targetFunction = clickPainting;
   savedPExit = picassoExit.targetFunction;
   savedVExit = vanGoghExit.targetFunction;
   savedMExit = monetExit.targetFunction;
   totem._visible = false;
   if(char.avatar.checkEvent("villain_picassoClean"))
   {
      mark1._visible = false;
   }
   if(char.avatar.checkEvent("villain_vanGoghClean"))
   {
      mark2._visible = false;
   }
   if(char.avatar.checkEvent("villain_monetClean"))
   {
      mark3._visible = false;
   }
   if(char.avatar.checkEvent("villain_widowClean"))
   {
      char1._visible = false;
      delete char1.onRelease;
      delete char1.onPress;
      graffiti0._visible = false;
      setupTotem();
   }
   else if(char.avatar.checkEvent("villain_picassoClean") && char.avatar.checkEvent("villain_vanGoghClean") && char.avatar.checkEvent("villain_monetClean"))
   {
      if(char.avatar.itemFrame == "sv_sprayer")
      {
         startFinalConversation();
      }
      else
      {
         char.avatar.itemFrame = "sv_sprayer";
         char.avatar.setParts();
         char.avatar.savePartsToSO();
         startFinalConversation();
      }
   }
   else if(char.avatar.checkEvent("villain_usedTurpentine"))
   {
      if(char.avatar.itemFrame == "sv_sprayer")
      {
         startWidowMad();
      }
      else
      {
         useTurpentine();
         startWidowMad();
      }
   }
   else if(char.avatar.checkEvent("villain_spokeToWidow"))
   {
      startWidowFollow();
      removePaintingExits();
   }
   else
   {
      removePaintingExits();
      setupFirstConversation();
   }
   exitClick.targetFunction = function()
   {
      sharedContent.startWakeEffect("PrisonLab",1307,891);
   };
}
function init2()
{
}
function setupFirstConversation()
{
   var asked1 = false;
   var asked2 = false;
   var asked3 = false;
   char1.interaction = "chat";
   char1.q1 = "What happened here?";
   char1.a1 = "I\'ve finally got\nmy exhibition here for\nall to see!";
   char1.q2 = "Did you make\nall this mess?";
   char1.a2 = "Mess? I\'ve made\nthis place better!";
   char1.q3 = "Who painted all\nthese paintings?";
   char1.a3 = "The only one worth\nlooking at is this one\nI painted here!";
   char1.askFunction1 = function()
   {
      asked1 = true;
      if(asked1 && asked2 && asked3)
      {
         startWidowFollow();
         delete char1.chatFunction1;
         delete char1.chatFunction2;
         delete char1.chatFunction3;
         delete char1.askFunction1;
         delete char1.askFunction2;
         delete char1.askFunction3;
      }
   };
   char1.askFunction2 = function()
   {
      asked2 = true;
      if(asked1 && asked2 && asked3)
      {
         startWidowFollow();
         delete char1.chatFunction1;
         delete char1.chatFunction2;
         delete char1.chatFunction3;
         delete char1.askFunction1;
         delete char1.askFunction2;
         delete char1.askFunction3;
      }
   };
   char1.askFunction3 = function()
   {
      asked3 = true;
      if(asked1 && asked2 && asked3)
      {
         startWidowFollow();
         delete char1.chatFunction1;
         delete char1.chatFunction2;
         delete char1.chatFunction3;
         delete char1.askFunction1;
         delete char1.askFunction2;
         delete char1.askFunction3;
      }
   };
   char1.chatFunction1 = function()
   {
      char1.action("proud");
   };
   char1.chatFunction2 = function()
   {
      char1.action("laugh");
   };
   char1.chatFunction3 = function()
   {
      char1.action("proud");
   };
}
function startWidowFollow()
{
   if(!char.avatar.checkEvent("villain_spokeToWidow"))
   {
      char.avatar.completeEvent("villain_spokeToWidow");
   }
   char1.interaction = "phrase";
   char1.talkyText = "What are you\nlooking at?";
   char1.sayFunction = function()
   {
      _root.manualSay(char1,"There\'s nothing else\n here worth seeing\nbut my masterpiece!");
      delete this.sayFunction;
   };
}
function widowFollow()
{
   followWait++;
   if(followWait > 150)
   {
      followWait = 0;
      this.onEnterFrame = widowFollow2;
   }
   else if(char._xscale == 100)
   {
      this._parent.clickTarget(char._x - 100,char._y);
   }
   else
   {
      this._parent.clickTarget(char._x + 100,char._y);
   }
}
function widowFollow2()
{
   if(this._parent.charState != "stand")
   {
      this._parent.clickTarget(this._parent._x,this._parent._y);
      if(Math.abs(char._x - this._parent._x) < 50 && char._y > this._parent._y + 30)
      {
         this._parent.platformOff();
      }
   }
   else
   {
      _root.manualSay(char1,"What are you\nlooking at?");
      char1.sayFunction = function()
      {
         _root.manualSay(char1,"There\'s nothing else\n here worth seeing\nbut my masterpiece!");
         char1.sayFunction = function()
         {
            this.onRollOver = savedOnRollOver;
            this.onPress = savedOnPress;
            this.interaction = "phrase";
            this.talkyText = "What are you\nlooking at?";
            delete this.sayFunction;
         };
      };
      this.onEnterFrame = faceChar;
   }
}
function faceChar()
{
   if(char._x < char1._x)
   {
      char1._xscale = 100;
   }
   else
   {
      char1._xscale = -100;
   }
}
function startWidowMad()
{
   _root.hideSay();
   _root.hideChat();
   _root.takeClick._visible = true;
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         if(char._x < char1._x)
         {
            char1._xscale = 100;
            char._xscale = -100;
         }
         else
         {
            char1._xscale = -100;
            char._xscale = 100;
         }
         char1.action("angry");
         this.onEnterFrame = function()
         {
            panChar = char1;
            if(char1.charState == "stand")
            {
               _root.manualSay(char1,"You\'re just like all\nthe rest! But you won\'t\nignore my genius!");
               char1.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  panChar = char;
                  char1.interaction = "phrase";
                  char1.talkyText = "You won\'t ignore my genius!";
                  startSpiders();
                  picassoExit.targetFunction = savedPExit;
                  vanGoghExit.targetFunction = savedVExit;
                  monetExit.targetFunction = savedMExit;
                  delete this.sayFunction;
               };
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function startFinalConversation()
{
   _root.takeClick._visible = true;
   if(char._x < char1._x)
   {
      char1._xscale = 100;
      char._xscale = -100;
   }
   else
   {
      char1._xscale = -100;
      char._xscale = 100;
   }
   char1.action("angry");
   this.onEnterFrame = function()
   {
      panChar = char1;
      if(char1.charState == "stand")
      {
         initGraffiti();
         startSpiders();
         _root.manualSay(char1,"I won\'t let you\ndestroy my work!");
         char1.sayFunction = function()
         {
            _root.takeClick._visible = false;
            char1.canRun = true;
            char1.checkHits = true;
            char1.runMaxSpeed = 18;
            char1.maxSpeed = char1.runMaxSpeed - 6;
            delete char1.onRollOver;
            delete char1.onPress;
            char1.chase = c1ChaseEF;
            char1.hit.onEnterFrame = char1.chase;
            panChar = char;
            delete this.sayFunction;
         };
         this.onEnterFrame = onEF;
      }
   };
}
function c1ChaseEF()
{
   if(this._parent.hitTest(char.hit))
   {
      ouch(this._parent);
      this.onEnterFrame = laughEF;
   }
   else
   {
      this._parent.clickTarget(char._x,char._y);
      if(Math.abs(char._x - this._parent._x) < 50 && char._y > this._parent._y + 30)
      {
         this._parent.platformOff();
      }
   }
}
function laughEF()
{
   if(this._parent.charState != "stand")
   {
      this._parent.clickTarget(this._parent._x,this._parent._y);
   }
   else
   {
      this._parent.action("laugh");
      this.onEnterFrame = waitForChaseEF;
   }
}
function waitForChaseEF()
{
   if(this._parent.charState != "action")
   {
      this.onEnterFrame = this._parent.chase;
   }
}
function onEF()
{
   if(graffiti0.removed)
   {
      sayClean();
      delete this.onEnterFrame;
   }
}
function sayClean()
{
   removeSpiders();
   _root.takeClick._visible = true;
   _root.manualSay(char,"I did it.\nShe\'s gone!");
   char1.hit.onEnterFrame = fadeOutWidow;
   setupTotem();
   char.avatar.completeEvent("villain_widowClean");
   char.sayFunction = function()
   {
      _root.takeClick._visible = false;
      delete this.sayFunction;
   };
}
function useTurpentine()
{
   if(char.avatar.checkEvent("villain_spokeToWidow") && !char.avatar.checkEvent("villain_usedTurpentine"))
   {
      char.avatar.itemFrame = "sv_sprayer";
      char.avatar.setParts();
      char.avatar.savePartsToSO();
      char.avatar.completeEvent("villain_usedTurpentine");
      startWidowMad();
   }
   else if(char.avatar.checkEvent("villain_spokeToWidow") && char.avatar.checkEvent("villain_usedTurpentine"))
   {
      if(char.avatar.itemFrame == "sv_sprayer")
      {
         _root.manualSay(char,"I\'ve already got\nthe Turpentine ready.");
      }
      else
      {
         char.avatar.itemFrame = "sv_sprayer";
         char.avatar.setParts();
         char.avatar.savePartsToSO();
      }
   }
   else
   {
      _root.manualSay(char,"Maybe I should talk to\nthe Black Widow first...");
   }
}
function setupTotem()
{
   if(char.avatar.checkItem(paintBrushNum))
   {
      totem._visible = false;
   }
   else
   {
      totem._visible = true;
      totem.funcName = "itemHit";
      totem.item = paintBrushNum;
      totem.id = "hit";
      totem.onRollOver = _root.useArrow;
      totem.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      totem.getItemFunction = function()
      {
         var wait = 0;
         totem.onEnterFrame = function()
         {
            wait++;
            if(wait > 90)
            {
               sharedContent.startWakeEffect("PrisonLab",1307,891);
               delete this.onEnterFrame;
            }
         };
      };
   }
}
function removePaintingExits()
{
   picassoExit.targetFunction = sayVandalizedLine;
   vanGoghExit.targetFunction = sayVandalizedLine;
   monetExit.targetFunction = sayVandalizedLine;
}
function sayVandalizedLine()
{
   _root.manualSay(char,"These paintings have all\nbeen vandalized. They\nneed to be cleaned up.");
}
function clickPainting()
{
   delete char.onEnterFrame;
   var ease = 0.08;
   var clicked = this;
   paintingClicked = true;
   char.onEnterFrame = function()
   {
      char.avatar._rotation += 15;
      char._xscale += (- char._xscale) * ease;
      char._yscale += (- char._yscale) * ease;
      char._x += (this._x - char._x) * ease;
      char._y += (620 - char._y) * ease;
      if(Math.abs(620 - char._y) < 5)
      {
         if(clicked == picassoExit)
         {
            char.loadScene("Picasso",940,449,"Villain");
         }
         if(clicked == vanGoghExit)
         {
            char.loadScene("VanGogh",195,529,"Villain");
         }
         if(clicked == monetExit)
         {
            char.loadScene("Monet",1550,402,"Villain");
         }
         delete this.onEnterFrame;
      }
   };
}
function fadeOutWidow()
{
   if(this._parent.charState != "stand")
   {
      this._parent.clickTarget(this.widow._x,this._parent._y);
   }
   else
   {
      this._parent.action("cry");
      this.onEnterFrame = function()
      {
         this._parent._alpha -= 1;
         if(this._parent._alpha <= 0)
         {
            this._parent._visible = false;
            delete this.onEnterFrame;
         }
      };
   }
}
baseGround = 800;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Black Widow";
roomNo = 694;
var followWait = 0;
var savedPExit;
var savedVExit;
var savedMExit;
var paintingClicked = false;
var graffitis = [graffiti0];
var spiders = [spider1,spider2,spider3,spider4,spider5,spider6,spider7,spider8,spider9,spider10,spider11,spider12,spider13];
var firstSay = true;
var savedOnRollOver;
var savedOnPress;
var savedOnEnterFrame;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
var curGraffiti;
var cleaning = false;
var blockSize = 50;
var firstClick = true;
var hand;
var arm;
var item;
var targetBlockX;
var targetBlockY;
var sprayCont;
var isFinalGraffiti = false;
if(roomName == "Black Widow")
{
   isFinalGraffiti = true;
   graffiti0.aNum = 100;
}
var counter = 0;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
exitClick.targetFunction = function()
{
   sharedContent.startWakeEffect("PrisonLab",1307,891);
};
