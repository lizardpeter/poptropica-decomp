function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 15919833, 10066329, "squint", "Gcrone", "bags", "Gcrone", "Gboater", "Gcrone", "Gcrone", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 15919833, 10066329, "squint", "Gcrone", "bags", "Gcrone", "Gboater", "Gcrone", "Gcrone", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char2._visible = false;
   char1._xscale = -100;
   char1.interaction = "phrase";
   char1.talkyText = "Just tell Jane the Baker\nthat I sent you.";
   scrapbook._visible = false;
   if(char.avatar.checkItem(scrapbookNum))
   {
      char1._visible = false;
   }
   else if(char.avatar.checkItem(locketNum))
   {
      char1._visible = false;
      char2._visible = true;
      char2.interaction = "none";
      char2.targetFunction = function()
      {
         giveItems();
      };
   }
   else if(char.avatar.checkEvent("ghost_fionaSentYou"))
   {
      char1._visible = true;
   }
   else
   {
      char1._visible = false;
   }
   setupTelescope();
}
function init2()
{
}
function setupTelescope()
{
   telescope.onRollOver = _root.useArrow;
   telescope.onRelease = function()
   {
      char.clickClipTarget(telescopeTarget);
      telescopeTarget.targetFunction = function()
      {
         char._xscale = -100;
         _root.popup("Ghost/telescope.swf", true, true);
         if(!char.avatar.checkEvent("ghost_fionaSentYou"))
         {
            var tempRef = _root.popupClose.btnClose.onRelease;
            _root.popupClose.btnClose.onRelease = function()
            {
               closeTelescope();
            };
            _root.closePopupFunction = function()
            {
               _root.popupClose.btnClose.onRelease = tempRef;
            };
         }
      };
   };
}
function closeTelescope()
{
   if(char.avatar.checkEvent("ghost_fionaSentYou"))
   {
   }
   else
   {
      cLine.start();
   }
}
function finishTelescope()
{
   char1._xscale = -100;
   char1._visible = true;
   _root.takeClick._visible = true;
   _root.manualSay(char, "Ack!");
   char.vSpeed = -15;
   char.clickClipTarget(croneTarget);
   croneTarget.targetFunction = function()
   {
      var wait = 0;
      this.onEnterFrame = function()
      {
         if(char._xscale != 100)
         {
            char._xscale = 100;
         }
         wait++;
         if(wait > 25)
         {
            char._xscale = 100;
            _root.manualSay(char1, "I hope I didn’t frighten\nyou, Dear.");
            char1.sayFunction = function()
            {
               _root.manualSay(char, "Are you a g-g-ghost?");
               char.sayFunction = function()
               {
                  _root.manualSay(char1, "Aren’t you silly. I’m\nmerely in town to take care\nof some unfinished business.");
                  char1.sayFunction = function()
                  {
                     _root.manualSay(char1, "If you’re looking\nfor spirits, I can help\nyou get started.");
                     char1.sayFunction = function()
                     {
                        _root.manualSay(char1, "See Jane the Baker\nand tell her Fiona\nsent you.");
                        char1.sayFunction = function()
                        {
                           char.avatar.completeEvent("ghost_fionaSentYou");
                           _root.takeClick._visible = false;
                           delete char1.sayFunction;
                        };
                     };
                  };
               };
            };
            delete this.onEnterFrame;
         }
      };
   };
}
function giveItems()
{
   _root.takeClick._visible = true;
   _root.manualSay(char, "I believe these things\nmay belong to you.");
   char.sayFunction = function()
   {
      _root.pickedItem = locketNum;
      _root.giveTarget = char2;
      _root.popup("givecard.swf");
      char2.giveFunction = function()
      {
         _root.pickedItem = noteNum;
         _root.giveTarget = char2;
         _root.popup("givecard.swf");
         char2.giveFunction = function()
         {
            char.avatar.deleteItem(noteNum);
            char.avatar.deleteItem(locketNum);
            _root.manualSay(char2, "Oh, my dear Valiant, tricked\nby a forged letter and so hurt by\nthis lie that you threw my locket\nout to sea!");
            char2.sayFunction = function()
            {
               _root.manualSay(char2, "Henry, if you were\nresponsible for this,\nI have no remorse for\ndiscarding your ring.");
               char2.sayFunction = function()
               {
                  _root.manualSay(char2, "Let it sit at the bottom\nof the fountain forever!");
                  char2.sayFunction = function()
                  {
                     char2.action("cry");
                     char2.onEnterFrame = function()
                     {
                        if(char2.charState == null)
                        {
                           char2.avatar.gotoAndPlay("walk");
                           char2.newYSpeed = 8;
                           char2.newXSpeed = 1;
                           char2.onEnterFrame = function()
                           {
                              char2._x -= char2.newXSpeed;
                              if(char2.newXSpeed < 8)
                              {
                                 char2.newXSpeed += 1;
                              }
                              if(char2._x < 855)
                              {
                                 char2._y += char2.newYSpeed;
                                 char2.newYSpeed++;
                                 if(char2._y > baseGround)
                                 {
                                    char2._y = baseGround;
                                    char2._xscale = -100;
                                    char2.onEnterFrame = function()
                                    {
                                       char2._x += 10;
                                       if(char2._x > 1686)
                                       {
                                          char2._visible = false;
                                          _root.takeClick._visible = false;
                                          scrapbook._visible = true;
                                          setupScrapbook();
                                          delete char2.onEnterFrame;
                                       }
                                    };
                                 }
                              }
                           };
                        }
                     };
                  };
               };
            };
         };
      };
   };
}
function setupScrapbook()
{
   scrapbook.funcName = "itemHit";
   scrapbook.item = scrapbookNum;
   scrapbook.id = "hit";
   scrapbook.onRollOver = _root.useArrow;
   scrapbook.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
function setupScrapbookClose()
{
   _root.closePopupFunction = function()
   {
      scrapbookClosed();
      delete _root.closePopupFunction;
   };
}
function scrapbookClosed()
{
   _root.takeClick._visible = true;
   _root.manualSay(char, "So, it seems that\nthis Henry Flatbottom was\na friend of Fiona and Valiant.");
   char.sayFunction = function()
   {
      _root.manualSay(char, "But why would he\ntrick Valiant?");
      char.sayFunction = function()
      {
         _root.manualSay(char, "And what’s this ring\nFiona spoke of in the\nfountain?");
         char.sayFunction = function()
         {
            _root.takeClick._visible = false;
         };
      };
   };
}
baseGround = 799;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Crones House Upper";
roomNo = 554;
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
var cLine = new Sound(this);
cLine.attachSound("croneLine");
cLine.setPan(-100);
cLine.onSoundComplete = function()
{
   _root.closePopup();
   finishTelescope();
};
_root.loadSceneChars(2);
var charMatrix = new flash.geom.Matrix();
var charBitmap = new flash.display.BitmapData(mirrorMask._width, mirrorMask._height, true, 16777215);
charMatrix.translate(200, 200);
mirrorMask.attachBitmap(charBitmap, 1);
mirrorMask._alpha = 50;
mirrorMask.onEnterFrame = function()
{
   if(char._xscale == 100)
   {
      this._x = char._x - 180;
   }
   else
   {
      this._x = char._x + 220;
   }
   this._xscale = char._xscale;
   this._y = char._y - 200;
   charBitmap.fillRect(charBitmap.rectangle, 0);
   charBitmap.draw(this._parent.char, charMatrix);
};
