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
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("villain_vanGoghClean"))
   {
      graffiti0._visible = false;
      graffiti1._visible = false;
      graffiti2._visible = false;
      graffiti3._visible = false;
      graffiti4._visible = false;
   }
   else
   {
      initGraffiti();
      startSpiders();
   }
   if(char.avatar.checkItem(crystalKeyNum))
   {
      crystalKey._visible = false;
   }
   else
   {
      crystalKey.funcName = "itemHit";
      crystalKey.item = crystalKeyNum;
      crystalKey.id = "hit";
      crystalKey.onRollOver = _root.useArrow;
      crystalKey.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   this.onEnterFrame = onEF;
}
function init2()
{
}
function onEF()
{
   if(graffiti0.removed && graffiti1.removed && graffiti2.removed && graffiti3.removed && graffiti4.removed)
   {
      sayClean();
      delete this.onEnterFrame;
   }
}
function sayClean()
{
   removeSpiders();
   _root.takeClick._visible = true;
   _root.manualSay(char,"I did it.\nIt\'s all clean!");
   char.avatar.completeEvent("villain_vanGoghClean");
   char.sayFunction = function()
   {
      _root.takeClick._visible = false;
      delete this.sayFunction;
   };
}
function useTurpentine()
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
baseGround = 1200;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Van Gogh";
roomNo = 694;
var graffitis = [graffiti0,graffiti1,graffiti2,graffiti3,graffiti4];
var spiders = [spider1,spider2,spider3,spider4,spider5,spider6,spider7,spider8,spider9];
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
_root.loadSceneChars(0);
