function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
   setStart();
}
function init2()
{
}
function setStart()
{
   if(!char.avatar.checkItem(badgeNum))
   {
      char1.action("sitsleep");
      char1.avatar.head._rotation = 30;
      delete char1.onPress;
      char1.onRelease = function()
      {
         moveChar(260, 280, -1, 0);
         _root.manualSay(char1, "Zzz...");
         char1.action("sitsleep");
      };
   }
   else
   {
      char1._visible = false;
   }
   char5.action("sit");
   delete char5.onPress;
   char5.onRelease = function()
   {
      moveChar(270, 290, 1, 0);
      _root.manualSay(char5, "*Hiccup*");
      char5.action("sit");
   };
   if(!char.avatar.checkEvent("west_talkedBartender"))
   {
      char4.interaction = "chat";
      char4.q3 = "I’m looking for Marshal Taylor.";
      char4.a3 = "I’m just the bartender.\nI’m paid to serve root beer\nand keep my trap shut.";
      char4.sayFunction = function()
      {
         char4.interaction = "phrase";
         char4.talkyText = "Take a walk, friend.";
         char.avatar.completeEvent("west_talkedBartender");
      };
   }
   else
   {
      char4.interaction = "phrase";
      char4.talkyText = "Take a walk, friend.";
   }
   if(!char.avatar.checkEvent("west_wonGumSpit"))
   {
      setGumSpit();
   }
   else
   {
      setGumWon();
   }
}
function doGetBadge()
{
   char1.onRelease = function()
   {
      delete char1.onRelease;
      moveChar(260, 280, -1, 1);
      _root.takeClick._visible = true;
      char1.avatar.head._rotation = 0;
      char1.avatar.head.mouth.gotoAndStop("van");
      char1.avatar.head.eyes.gotoAndStop("squint");
      _root.manualSay(char, "I have a letter for you.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = letterNum;
         char.avatar.completeEvent("west_usedLetter");
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            _root.manualSay(char1, "Ugh... Words are all blurry.\nCan you read it to me?");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char, "Marshal Taylor, help! We just\ngot word El Mustachio and\nhis gang are targeting our\nbank for a big heist! \n- Manager, McGready’s Bank");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char1, "Sorry kid, I can’t help.");
                  char1.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.manualSay(char, "What do you mean? You’re\nthe famous Marshal Taylor!");
                     char.sayFunction = function()
                     {
                        delete this.sayFunction;
                        _root.manualSay(char1, "I’m no Marshal, not anymore.\nSee, I got into a gunfight\nwith life, and life won.");
                        char1.sayFunction = function()
                        {
                           delete this.sayFunction;
                           _root.manualSay(char, "Well, Marshal, I have\nto do something!");
                           char.sayFunction = function()
                           {
                              delete this.sayFunction;
                              _root.manualSay(char1, "Kid, take this. Go do\nwhat I never could – take\ndown that Mustachio gang.");
                              char1.sayFunction = function()
                              {
                                 delete this.sayFunction;
                                 char1.avatar.item._visible = false;
                                 _root.pickedItem = badgeNum;
                                 char.avatar.getItem(badgeNum);
                                 char.avatar.completeEvent("west_gotBadge");
                                 _root.popup("getcard.swf");
                                 getFunction = function()
                                 {
                                    delete getFunction;
                                    char1._visible = false;
                                    char6._visible = true;
                                    char6.interaction = "none";
                                    char6.Static = true;
                                    char6.clickTarget(-100);
                                    _root.takeClick._visible = false;
                                 };
                              };
                           };
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function finishGum(bol)
{
   if(!char.avatar.checkEvent("west_wonGumSpit"))
   {
      if(bol == true)
      {
         _root.takeClick._visible = true;
         char.avatar.completeEvent("west_wonGumSpit");
         _root.manualSay(char3, "Not bad, young’n, not bad.\nThere’s your Marshal Taylor,\nsnoring like a steam train.");
         char3.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char1;
            pauseIt = setInterval(function()
            {
               clearInterval(pauseIt);
               _root.takeClick._visible = false;
               panChar = char;
               setGumWon();
            }, 3000);
         };
      }
      else if(char.avatar.checkEvent("west_wonGumSpit"))
      {
         setGumWon();
      }
      else
      {
         _root.manualSay(char2, "Want to try again?");
         setGumSpit();
      }
   }
   else
   {
   }
   _root.pointer._alpha = 100;
   _root.savedClose();
   _root.popupClose.btnClose.onRelease();
}
function setGumWon()
{
   char2.onPress = function()
   {
      moveChar(1620, 1640, 1, 0);
      _root.takeClick._visible = true;
      _root.manualSay(char2, "Want a rematch, eh? You’re on.");
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         startGumGame();
      };
   };
   char3.onPress = function()
   {
      moveChar(1620, 1640, 1, 0);
      _root.takeClick._visible = true;
      _root.manualSay(char3, "Want a rematch, eh? You’re on.");
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         startGumGame();
      };
   };
   doGetBadge();
}
function moveChar(l, r, dir, t)
{
   thescale = char._xscale;
   if(char._x > l && char._x < r)
   {
   }
   else
   {
      char.avatar.gotoAndPlay("walkstart");
   }
   this.onEnterFrame = function()
   {
      thescale = char._xscale;
      if(char._x > l && char._x < r)
      {
         if(char._xscale < 0 && dir == 1)
         {
            char._xscale = -char._xscale;
         }
         if(char._xscale > 0 && dir == -1)
         {
            char._xscale = -char._xscale;
         }
         char.avatar.gotoAndPlay("standStart");
         if(t == 1)
         {
            char.avatar.head.mouth.gotoAndStop("talk");
         }
         delete this.onEnterFrame;
      }
      else if(char._x < l)
      {
         thescale = char._xscale;
         if(char._xscale > 0)
         {
            char._xscale = -char._xscale;
         }
         char._x += 10;
      }
      else if(char._x > r)
      {
         thescale = char._xscale;
         if(char._xscale < 0)
         {
            char._xscale = -char._xscale;
         }
         char._x -= 10;
      }
   };
}
function setGumSpit()
{
   if(!char.avatar.checkEvent("west_gumInteraction"))
   {
      char2.onPress = char3.onPress = function()
      {
         moveChar(1620, 1640, 1, 1);
         _root.takeClick._visible = true;
         _root.manualSay(char, "You fellas know where I could\nfind Marshal Flint Taylor?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char2, "Hey kid, can’t you see we’re\nin the middle of a game here?");
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char, "What’s the game?");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char3, "We spit our gum into that\nthere bucket. Whoever gets\nit in furthest wins.");
                  char3.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.manualSay(char, "Can I join in?");
                     char.sayFunction = function()
                     {
                        delete this.sayFunction;
                        _root.manualSay(char2, "You think you can compete with\nus? Ha! I’ll tell you what, you\nwin, I’ll tell you where to\nfind that marshal of yours.");
                        char2.sayFunction = function()
                        {
                           delete this.sayFunction;
                           char3.onPress = char2.onPress = letsPlayGame;
                           char.avatar.completeEvent("west_gumInteraction");
                           startGumGame();
                        };
                     };
                  };
               };
            };
         };
      };
   }
   else
   {
      char3.onPress = char2.onPress = letsPlayGame;
   }
}
function letsPlayGame()
{
   char2.interaction = "phrase";
   _root.manualSay(char2, "Back for another whuppin’, are you?");
   char2.sayFunction = startGumGame;
}
function startGumGame()
{
   delete this.sayFunction;
   _root.takeClick._visible = false;
   _root.pointer.gotoAndStop("target");
   _root.popup("West/gumSpit.swf", true, true);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 6709083, "casual", 60, "wwMarshal", "wwMarshal", "wwMarshal", "wwMarshal", "wwMarshal", 1, 1, "wwMarshal", "wwMarshal");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 7692628, "casual", "wwGambler", "wwSlouch01", 1, "wwSlouch01", "wwSlouch01", "wwMarshal", 1, 1, 1, "wwGSEvil");
   char2.avatar.nextFrame();
   char2.interaction = "phrase";
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 9531728, 12563612, "casual", "astroKing", "wwRough", "wwRough", "wwInvisible", "wwRough", "wwMarshal", 1, 1, 1, "wwRough");
   char3.avatar.nextFrame();
   char3.interaction = "phrase";
   char4.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 13419181, "squint", "wwRuby", "wwRuby", 1, "wwRuby", "wwRuby", "wwRuby", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char4.interaction = "phrase";
   char5.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16703704, 4470824, "open", "fisherman", "handlebar", 1, "wwGenericGuy", "wwGenericGuy", "wwGenericGuy", 1, 1, 1, "wwGSEvil");
   char5.avatar.nextFrame();
   char5.interaction = "phrase";
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 6709083, "casual", 60, "wwMarshal", "wwMarshal", "wwMarshal", "wwMarshal", "wwMarshal", 1, 1, "wwMarshal", "wwMarshal");
   char6.avatar.nextFrame();
   char6._visible = false;
   _root.nextFrame();
}
baseGround = 615;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ruby's Saloon";
roomNo = 401;
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
