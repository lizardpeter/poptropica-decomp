function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 0, "open", "astroPrincess", "VCkatya", 1, 1, "VCkatya", "VCkatya", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.isMasked = true;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16777215, 0, "open", "VCdracula", "VCdracula", 1, "VCdracula", "vampire", "vampire", "VCdracula", 1, "vampire", 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   cane._visible = false;
   char2._visible = false;
   setCageSwing();
   setPadlock();
   if(char.avatar.checkEvent("vampire_shotCount"))
   {
      glassWindow.nextFrame();
      char1._visible = false;
      openCage();
   }
   else if(char.avatar.checkItem(syringeNum))
   {
      setHaveSyringe();
   }
   else
   {
      setStart();
   }
   if(!char.avatar.checkItem(cageKeyNum))
   {
      setCloset();
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      castleExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      towersExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      day2content.LoadHunterNPC(castleExit._x, castleExit._y);
   }
   else
   {
      towersExit._visible = false;
   }
}
function init2()
{
}
function setCageSwing() /*: 3 */
{
   char1.savedEnterFrame = char1.onEnterFrame;
   delete char1.onEnterFrame;
   cage.attachments = [];
   addCageAttachment(cagePlatform);
   addCageAttachment(char1);
   cage.ar = 0;
   cage.vr = 0;
   cage.onEnterFrame = function()
   {
      if(char.currentHit == cagePlatform)
      {
         this.vr += (char._x - this._x) / 150;
      }
      this.ar = -this._rotation / 20;
      this.vr += this.ar;
      this.vr *= 0.9;
      this._rotation += this.vr;
      this.radians = 3.141592653589793 * this._rotation / 180;
      for(i = 0; i < this.attachments.length; i++)
      {
         _loc2_ = this.attachments[i];
         _loc2_._x = this._x + _loc2_.d * Math.cos(this.radians + _loc2_.offsetRadians);
         _loc2_._y = this._y + _loc2_.d * Math.sin(this.radians + _loc2_.offsetRadians);
         _loc2_._rotation = this._rotation;
      }
      cagePlatform.speed = -this.vr * 4;
   };
}
function addCageAttachment(clip)
{
   clip.dx = clip._x - cage._x;
   clip.dy = clip._y - cage._y;
   clip.d = Math.sqrt(clip.dx * clip.dx + clip.dy * clip.dy);
   clip.offsetRadians = Math.atan2(clip.dy, clip.dx);
   cage.attachments.push(clip);
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "I'm here to help.";
   char1.a1 = "Thank goodness someone’s come to\nrescue me! But we won’t get\nfar unless Count Bram is\nfirst cured of his vampirism.";
   char1.q2 = "What should I do?";
   char1.a2 = "Look for clues in his lab,\nthen bring me anything you find.";
   char1.q3 = "Why has he locked\nyou in that cage?";
   char1.a3 = "He said I remind him of someone.\nNow, hurry! Sunrise is near, and\nhe’ll soon be returning.";
   char1.targetFunction = function()
   {
      talkedToKatya = true;
      delete this.targetFunction;
   };
   if(char.avatar.checkItem(notebookNum))
   {
      char1.q2 = "I found his notebook.\nHe doesn’t know how to\nfind the ingredients.";
      char1.a2 = "There’s a book in the library that\nmay provide you with the clues\nyou need to complete the serum.";
      char1.askFunction2 = function()
      {
         _root.takeClick._visible = true;
      };
      char1.chatFunction2 = function()
      {
         delete char1.askFunction2;
         delete char1.chatFunction2;
         _root.manualSay(char1, "Look for the book “Root Causes”\nsomewhere on his bookshelf.");
         char.avatar.completeEvent("vampire_canFindBook");
         _root.takeClick._visible = false;
      };
   }
}
function setHaveSyringe()
{
   char1.interaction = "phrase";
   char1.talkyText = "You completed the serum!\nNow get me out of here!";
   cane._visible = true;
   if(!char.avatar.checkItem(cageKeyNum))
   {
      cane.shine.t = 0;
      cane.shine.onEnterFrame = function()
      {
         this.t += 0.15;
         this._rotation += 5;
         this._alpha = 150 * Math.sin(this.t) - 50;
      };
      cane.onRollOver = _root.useArrow;
      cane.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      cane.targetFunction = function()
      {
         _root.takeClick._visible = true;
         usingCane = true;
         char.clickClipTarget(closet);
      };
   }
}
function setCloset()
{
   closet.onRollOver = _root.useArrow;
   closet.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   closet.targetFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Vampire/cane.swf", true, true);
   };
}
function getKey()
{
   closet._visible = false;
   delete cane.onRollOver;
   delete cane.onRelease;
   char.avatar.getItem(cageKeyNum);
   _root.pickedItem = cageKeyNum;
   _root.closePopup();
   _root.popup("getcard.swf");
}
function setPadlock()
{
   cage.padlock.onRollOver = _root.useArrow;
   cage.padlock.onRelease = function()
   {
      _root.hideChat();
      char.clickClipTarget(cagePlatform);
   };
   cagePlatform.targetFunction = function()
   {
      char.action("place");
      if(char.avatar.checkItem(syringeNum))
      {
         _root.manualSay(char1, "It's locked, but\nmaybe the key is\nsomewhere in the room.");
      }
      else if(talkedToKatya)
      {
         _root.manualSay(char1, "Hurry and find a\ncure. You can worry\nabout me later!");
      }
      else
      {
         _root.takeClick._visible = true;
         _root.manualSay(char1, "There's no time\nfor that now!");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            this.onPress();
            _root.takeClick._visible = false;
         };
      }
   };
}
function useCageKey()
{
   if(char.avatar.checkEvent("vampire_shotCount"))
   {
      _root.manualSay(char, "I already opened the cage.");
   }
   else if(char.currentHit == cagePlatform)
   {
      char.clickClipTarget(cagePlatform);
      cagePlatform.targetFunction = function()
      {
         _root.takeClick._visible = true;
         char.action("place");
         placeFunction = function()
         {
            delete placeFunction;
            openCage();
            dropCharacters();
         };
      };
   }
   else
   {
      _root.manualSay(char, "I'll need to get\ncloser to the lock.");
   }
}
function openCage()
{
   cage.padlock._visible = false;
   delete cage.onEnterFrame;
   cagePlatform.id = null;
   cage.door1.onEnterFrame = function()
   {
      if(this._rotation < 89)
      {
         this._rotation += (90 - this._rotation) / 8;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   cage.door2.onEnterFrame = function()
   {
      if(this._rotation > -89)
      {
         this._rotation += (-90 - this._rotation) / 8;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function dropCharacters()
{
   char.airControl = false;
   char.platformOff();
   char1._rotation = 0;
   char1.onEnterFrame = char1.savedEnterFrame;
   char1.ground = char1.baseGround = stairPlatform._y;
   panChar = char1;
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for getting\nme out of there!";
   char1.onPress();
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Now we should get going.\nIt's not safe in here.");
      char1.sayFunction = function()
      {
         showBatShadow();
      };
   };
}
function showBatShadow()
{
   sharedContent.startAmuletGlow();
   batShadow.t = 0;
   batShadow._rotation = -10;
   batShadow.onEnterFrame = function()
   {
      this.t += 0.5;
      this.wing1._rotation = 60 * Math.sin(this.t);
      this.wing2._rotation = -this.wing1._rotation;
      this.wing1._xscale = this.wing2._xscale = 20 * Math.cos(this.t) + 80;
      this.wing2._xscale *= -1;
      this._x += -6;
      this._y += 2;
      this._y += -this.wing1._rotation / 20;
      if(this.t == 30)
      {
         char.action("tremble");
         char1.action("tremble");
      }
      if(this._x < char2._x)
      {
         delete this.onEnterFrame;
         this._visible = false;
         _root.manualSay(char, "What was that!?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            showCount();
         };
      }
   };
}
function showCount()
{
   char._xscale = char.charScale;
   char2._visible = true;
   panChar = char2;
   char.action("grief");
   _root.panMax = 20;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         _root.manualSay(char2, "My dear Annabelle, you shall\nnot leave me again!");
         char2.sayFunction = function()
         {
            panChar = char;
            _root.manualSay(char1, "He thinks I'm his wife.\nWe have to get out of here!");
            char1.sayFunction = function()
            {
               char2.canRun = true;
               char2.maxSpeed = char2.runSpeed;
               char2.clickClipTarget(countTarget);
               char.clickClipTarget(dummySwap1);
               char1.clickClipTarget(dummySwap2);
               char1.checkHits = true;
               checkForWindow();
            };
         };
      }
   };
}
function checkForWindow()
{
   glassWindow.onEnterFrame = function()
   {
      char.avatar.head.mouth.gotoAndStop("ooh");
      char1.avatar.head.mouth.gotoAndStop("ooh");
      if(char._y < this._y || char1._y < this._y)
      {
         windowPlatform.id = null;
         char.swapDepths(dummySwap1);
         char1.swapDepths(dummySwap2);
         char.clickClipTarget(stairPlatform);
         char1.clickClipTarget(stairPlatform);
         breakWindow();
         this.wait = 0;
         char.avatar.completeEvent("vampire_freedKatya");
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               char.loadScene("CastleTowers", 1386, 1820);
            }
         };
      }
   };
}
function breakWindow()
{
   createShards(glassWindow._x, glassWindow._y, glassWindow._width - 70, glassWindow._height - 70, 40);
   glassWindow.nextFrame();
}
function createShards(xCenter, yCenter, xSpan, ySpan, numShards) /*: 6 4 2 1 3 5 */
{
   for(i = 1; i <= numShards; i++)
   {
      shard = bg.attachMovie("GlassShard", "shard" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
      shard.gotoAndStop(Math.ceil(Math.random() * shard._totalframes));
      shard._xscale = shard._yscale = Math.random() * 50 + 50;
      shard._rotation = Math.random() * 360;
      shard._x = xCenter + Math.random() * xSpan - xSpan / 2;
      shard._y = yCenter + Math.random() * ySpan - ySpan / 2;
      shard.vx = (shard._x - xCenter) / 20;
      shard.vy = (shard._y - yCenter) / 20 - 3;
      shard.onEnterFrame = moveShard;
   }
}
function moveShard()
{
   this.vy += 0.5;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx * 5;
   if(this._y > -_root.camera._y + 500)
   {
      this.removeMovieClip();
   }
}
function useCrowbar()
{
   if(char._x > closet._x - 200 && char._y > closet._y - 200)
   {
      _root.manualSay(char, "The crowbar won't reach far.\nI'll need something longer.");
   }
   else
   {
      _root.manualSay(char, "The crowbar won't\ndo any good here.");
   }
}
baseGround = 990;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Counts Chamber";
roomNo = 613;
doRandomLightning = false;
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
