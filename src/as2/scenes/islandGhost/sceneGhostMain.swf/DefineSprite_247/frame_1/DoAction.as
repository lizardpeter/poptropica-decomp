function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5257770, "open", "barPatron1", "goat6", 1, "frenchman", "tourist", "hero3", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 8084542, 10066329, "open", "youngSherpa", 1, 1, "skater", 17, "camoPants", 1, "newspaperFlat", "camera", 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 16639670, 10066329, "open", "HunterGiveUp", "shadow2", 1, "prisoner1", "sacagawea", "hero2", 1, "saltShaker", "shadyCop", 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 11416341, "open", "farmerBoy", 1, "sherpa", "Gtinfoil", "Gtinfoil", "policeman", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 14601384, 6710886, "casual", "Gcrone", "MTHbasho", "MTnyReporter", "MTtownie02", "SS", "SS", 1, "cane02", 1, 1);
   char5.avatar.nextFrame();
   _root.blankNPC(char6);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char6);
   sardine._visible = false;
   sparkly._visible = false;
   char4._visible = false;
   char5._visible = false;
   newspapers._visible = false;
   if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      sharedContent.turnToNight();
   }
   setDrips(drips1);
   setDrips(drips2);
   if(char.avatar.checkItem(ringNum))
   {
      bird._visible = false;
   }
   else if(char.avatar.checkEvent("ghost_removedBird"))
   {
      bird._visible = false;
      setSparkly();
   }
   else
   {
      setBird();
   }
   if(char.avatar.checkEvent("ghost_openedBankVault"))
   {
      setNewspaper();
   }
   if(!char.avatar.checkEvent("ghost_sawNewspaper") && char.avatar.checkEvent("ghost_openedBankVault"))
   {
      setNewspaperTalk();
   }
   else
   {
      setCart();
      setVendor();
      setGlasses();
      setTourist();
      setSaltThrower();
   }
   if(char.avatar.checkItem(medalNum))
   {
      setWon();
   }
}
function init2()
{
   if(char.avatar.checkItem(cameraNum) && !char.avatar.checkItem(photoNum) && !char.avatar.checkEvent("ghost_gavePhoto"))
   {
      _root.manualSay(char, "If I want to find ghosts,\nthe best place to look is\nprobably at the cemetery.");
   }
}
function setWon()
{
   char2.interaction = "phrase";
   char2.talkyText = "Ghost sightings have gone\ndown. I wonder if this\nplace is still haunted.";
   char3.interaction = "phrase";
   char3.talkyText = "Looks like I won't\nneed this salt anymore.";
}
function setDrips(clip)
{
   clip.onEnterFrame = function()
   {
      if(Math.random() * 15 < 1)
      {
         addDrip(this);
      }
   };
}
function addDrip(clip)
{
   drip = bg.attachMovie("Drip", "drip" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   drip._x = clip._x + Math.random() * clip._width - clip._width / 2;
   drip._y = clip._y - clip._height / 2;
   drip.ground = clip._y + clip._height / 2;
   drip._xscale = drip._yscale = Math.random() * 20 + 30;
   drip.vy = 0;
   drip.onEnterFrame = moveDrip;
}
function moveDrip()
{
   this.vy += gravity;
   this._y += this.vy;
   if(this._y >= this.ground)
   {
      this.removeMovieClip();
   }
}
function setCart()
{
   for(i = 1; i <= 3; i++)
   {
      cart = this["cart" + i];
      cart.radians = 0;
      cart.vr = 0;
      cart.showingGhost = false;
   }
}
function setVendor()
{
   char1.interaction = "phrase";
   char1.talkyText = "Have a look, but make it\nquick. I can't let the\nMagistrate see this stuff.";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete this.targetFunction;
      showGhostCart();
   };
   char1.sayFunction = function()
   {
      _root.takeClick._visible = false;
      delete this.sayFunction;
      char1.interaction = "chat";
      char1.onPress();
   };
   char1.q2 = "Um... no thanks.";
   char1.a2 = "Let me know if you\nchange your mind.";
   char1.q3 = "Are there really\nghosts around here?";
   char1.a3 = "The Editor of the Herald is\npaying big bucks for hard\nevidence of ghostly sightings.";
   char1.askFunction2 = function()
   {
      delete this.askFunction2;
      hideGhostCart();
   };
}
function showGhostCart()
{
   for(i = 1; i <= 3; i++)
   {
      cart = this["cart" + i];
      cart.vr = 0.5 - i * 0.02;
      cart.targetRadians = 3.141592653589793;
      cart.onEnterFrame = spinCartSign;
   }
}
function hideGhostCart()
{
   for(i = 1; i <= 3; i++)
   {
      cart = this["cart" + i];
      cart.vr = 0.5 - i * 0.02;
      cart.targetRadians = 0;
      cart.onEnterFrame = spinCartSign;
   }
}
function spinCartSign()
{
   this.radians += this.vr;
   if(this.radians > 6.283185307179586)
   {
      this.radians -= 6.283185307179586;
   }
   if(this.vr > 0.1)
   {
      this.vr *= 0.95;
   }
   else if(Math.abs(this.radians - this.targetRadians) < 0.1)
   {
      this.radians = this.targetRadians;
      delete this.onEnterFrame;
   }
   this.curScale = 100 * Math.cos(this.radians);
   if(this.curScale < 0)
   {
      if(this._currentframe == 1)
      {
         this.nextFrame();
      }
   }
   else if(this._currentframe == 2)
   {
      this.prevFrame();
   }
   this._xscale = Math.abs(this.curScale);
}
function setTourist()
{
   char2.interaction = "phrase";
   char2.talkyText = "They say Hemlock Harbor is the most\nhaunted town in all of New England.\nI sure hope to see a ghost!";
}
function setSaltThrower()
{
   char3.interaction = "phrase";
   char3.talkyText = "A pinch of salt a day\nkeeps the spirits away.";
   if(!char.avatar.checkItem(saltNum))
   {
      char3.targetFunction = function()
      {
         delete this.targetFunction;
         _root.takeClick._visible = true;
      };
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "Here, take some. You never know\nwhen you may need it in a\ncreepy town like this.");
         char3.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char, "Uh, thanks?");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               char.avatar.getItem(saltNum);
               _root.pickedItem = saltNum;
               _root.popup("getcard.swf");
               _root.takeClick._visible = false;
            };
         };
      };
   }
   createEmptyMovieClip("saltMover", getNextHighestDepth());
   saltMover.t = 0;
   saltMover.bx = -30;
   saltMover.by = -5;
   saltMover.onEnterFrame = function()
   {
      this.t += 0.4;
      if(this.t > 31.41592653589793)
      {
         char3.avatar.hand1._x = this.bx + 50 * Math.abs(Math.sin(this.t));
         char3.avatar.hand1._y = this.by - 55 * Math.abs(Math.sin(this.t));
         if(char3.avatar.hand1._x > 0)
         {
            addSalt();
         }
      }
      else
      {
         char3.avatar.hand1._x = this.bx;
         char3.avatar.hand1._y = this.by;
      }
      if(this.t > 47.12388980384689)
      {
         this.t = 0;
      }
   };
}
function addSalt()
{
   salt = fg.attachMovie("Salt", "salt" + fg.getNextHighestDepth, fg.getNextHighestDepth());
   salt._x = char3._x;
   salt._y = char3._y - 70;
   salt.vx = char3.dir * Math.random() * 10;
   salt.vy = -Math.random() * 4;
   salt.onEnterFrame = moveSalt;
}
function moveSalt()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > baseGround)
   {
      this.removeMovieClip();
   }
}
function setGlasses()
{
   glasses.onRollOver = _root.useArrow;
   glasses.onRelease = function()
   {
      char.clickClipTarget(glassesTarget);
   };
   glassesTarget.targetFunction = function()
   {
      _root.popup("Ghost/ghostGlasses.swf", true, true);
   };
}
function setNewspaper()
{
   newspapers._visible = true;
   _root.convertToBitmap(newspapers, false);
   newspapers.onRollOver = _root.useArrow;
   newspapers.onRelease = function()
   {
      char.clickClipTarget(newspapersTarget);
   };
   newspapersTarget.targetFunction = function()
   {
      _root.popup("Ghost/newspaper.swf", true);
      if(!char5._visible && newspaperTalk)
      {
         char.avatar.completeEvent("ghost_sawNewspaper");
         _root.closePopupFunction = closeNewspaper;
      }
   };
}
function setNewspaperTalk()
{
   newspaperTalk = true;
   char1.avatar.itemFrame = "newspaperFlat";
   char1.avatar.setParts();
   char1._xscale = -char1.charScale;
   char1.interaction = "phrase";
   char1.talkyText = "This news should be\ngood for business.";
   char2.Static = true;
   char2._x = char2.targetX = char4._x - 70;
   char2._xscale = char2.charScale;
   char2.interaction = "phrase";
   char2.talkyText = "Have you seen the paper?\nThis is big news!";
   char2.sayFunction = function()
   {
      _root.takeClick._visible = false;
      _root.manualSay(char4, char4.talkyText);
   };
   char3.avatar.itemFrame = "newspaperFlat";
   char3.avatar.setParts();
   char3.Static = true;
   char3._x = char3.targetX = char1._x + 100;
   char3._xscale = -char3.charScale;
   char3.interaction = "phrase";
   char3.talkyText = "Yikes, it looks like\nI need some more salt.";
   char4.avatar.itemFrame = "newspaperFlat";
   char4.avatar.setParts();
   char4._visible = true;
   char4.interaction = "phrase";
   char4.talkyText = "I knew ghosts were real! And\npeople thought I was crazy!";
   createEmptyMovieClip("checkNewsPos", getNextHighestDepth());
   checkNewsPos.onEnterFrame = function()
   {
      if(Math.abs(char._x - char2._x) < 400)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char2.onPress();
      }
   };
}
function closeNewspaper()
{
   delete _root.closePopupFunction;
   _root.takeClick._visible = true;
   char5._visible = true;
   panChar = char5;
   char5.clickClipTarget(magistrateTarget);
   char5.reachedTargetFunction = function()
   {
      char4._xscale = -char4.charScale;
      char2._xscale = -char2.charScale;
      char._xscale = -char.charScale;
      _root.manualSay(char5, "This isn’t any proof at all!\nI’m sure it’s just another hoax.");
      char5.sayFunction = function()
      {
         _root.manualSay(char5, "Now, each and every one of you,\nget back to your place of residence\nbefore I lose my patience.");
         char5.sayFunction = function()
         {
            citizensFlee();
         };
      };
   };
}
function citizensFlee()
{
   char4.clickTarget(-100, baseGround);
   char3.clickTarget(rightLimit + 100, baseGround);
   char2.clickTarget(rightLimit + 100, baseGround);
   char1.clickTarget(-100, baseGround);
   checkNewsPos.wait = 0;
   checkNewsPos.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 60)
      {
         delete this.onEnterFrame;
         _root.manualSay(char5, "I’m keeping a very close eye\non you. I hope you’re not the\none behind this nonsense.");
         char5.sayFunction = function()
         {
            delete this.onPress;
            delete this.onRollOver;
            char5.clickTarget(rightLimit + 100, baseGround);
            checkNewsPos.wait = 0;
            checkNewsPos.onEnterFrame = function()
            {
               this.wait++;
               if(this.wait > 60)
               {
                  delete this.onEnterFrame;
                  panChar = char;
                  _root.manualSay(char, "He’s right. Maybe that wasn’t a ghost at\nall, but just someone dressed in a cloak.\nI should do some more investigating.");
                  char.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.popup("Ghost/boatArriving.swf", false);
                  };
               }
            };
         };
      }
      else if(this.wait == 40)
      {
         char5.clickTarget(char5._x - 100, char5._y);
      }
   };
}
function setBird()
{
   bird.onRollOver = _root.useArrow;
   bird.onRelease = function()
   {
      this.t = 0;
      this.curFrame = 3;
      if(!char.talking)
      {
         _root.manualSay(char, "She doesn't want me\nnear her nest.");
      }
   };
   bird.chooseTarget = function()
   {
      this.t = 0;
      this.curFrame = 3;
   };
   bird.id = "hit";
   bird.funcName = "enemyHit";
   bird.hitSpin = -4;
   bird.hitVSpeed = -5;
   bird.hitSpeed = 10;
   bird.comicSound = "ouch";
}
function useSardines()
{
   if(Math.abs(char._x - fountainPlatform._x) > 400)
   {
      _root.manualSay(char, "No point in using the\nsardines right here.");
   }
   else if(char.avatar.checkItem(scrapbookNum))
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(fountainPlatform);
      fountainPlatform.targetFunction = throwSardine;
   }
   else
   {
      _root.manualSay(char, "I should just leave the bird alone.\nThere's no good reason to search\nthe fountain, anyway.");
   }
}
function throwSardine()
{
   char.avatar.deleteItem(sardinesNum);
   char.avatar.completeEvent("ghost_removedBird");
   char._xscale = char.charScale;
   char.action("throw");
   sardine._visible = true;
   sardine.vx = -20;
   sardine.vy = -20;
   sardine.onEnterFrame = function()
   {
      this.vy += gravity;
      this._x += this.vx;
      this._y += this.vy;
      this._rotation += -5;
      if(this._y > baseGround)
      {
         setSparkly();
         delete this.onEnterFrame;
         this._visible = false;
         bird.body.gotoAndStop(4);
         bird.onEnterFrame = function()
         {
            this._x += -20;
            this._y += 5;
            if(this._x < char._x - 400)
            {
               delete this.onEnterFrame;
               this.id = null;
               this._visible = false;
               _root.takeClick._visible = false;
            }
         };
      }
   };
}
function setSparkly()
{
   sparkly._visible = true;
   sparkly.t = 0;
   sparkly.onEnterFrame = function()
   {
      this.t += 0.1;
      this._alpha = 200 * Math.sin(this.t) - 125;
      this._rotation += 13;
   };
   sparkly.onRollOver = _root.useArrow;
   sparkly.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   sparkly.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "There's something\nshiny in there.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.action("place");
         placeFunction = function()
         {
            delete placeFunction;
            char.avatar.getItem(ringNum);
            _root.pickedItem = ringNum;
            _root.popup("getcard.swf");
            sparkly._visible = false;
            _root.takeClick._visible = false;
         };
      };
   };
}
function useMoney()
{
   if(Math.abs(char._x - char1._x) < 400)
   {
      _root.manualSay(char, "I don't want to waste my money\non any of this cheap stuff.");
   }
   else
   {
      _root.manualSay(char, "There's no reason to\nuse the money here.");
   }
}
function addTwinkle(px, py, scale) /*: 5 4 3 2 */
{
   twinkle = bd.attachMovie("StarTwinkle", "twinkle" + bd.getNextHighestDepth(), bd.getNextHighestDepth());
   twinkle._x = px * _root.bdScale;
   twinkle._y = py * _root.bdScale;
   twinkle._xscale = twinkle._yscale = scale * _root.bdScale;
   twinkle.t = Math.random() * 6;
   twinkle.onEnterFrame = moveTwinkle;
}
function moveTwinkle()
{
   this.t += 0.1;
   this._rotation += 3;
   this._alpha = 200 * Math.sin(this.t) - 100;
}
baseGround = 1420;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 548;
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
