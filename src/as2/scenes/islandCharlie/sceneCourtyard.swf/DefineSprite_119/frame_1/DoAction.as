function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 7489323, "open", "wkgloop01", "wkgloop01", 1, "wkgloop01", "wkgloop01", "wkgloop01", 1, 1, "wkgloop01", 1);
   char1.avatar.nextFrame();
   char1._xscale = -100;
   char1.isMasked = true;
   char7.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 7489323, "open", "wkmsgloop", "freckles", 1, "wkmsgloop", "wkmsgloop", 1, 1, 1, "wkmsgloop", 1);
   char7.avatar.nextFrame();
   char7._xscale = -100;
   char7.isMasked = true;
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 10701575, "casual", "mthfemwar", "astroprincess", 1, "wkveruca01", "wkveruca01", "wkveruca01", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale = -100;
   char2.isMasked = true;
   char8.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 10719620, "open", "wkmrveruca01", "mthbonsaiwoman", 1, "wkmrveruca01", "mtrich01", "mtrich01", 1, 1, 1, 1);
   char8.avatar.nextFrame();
   char8._xscale = -100;
   char8.isMasked = true;
   char3.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 15327059, "open", "pGum1", "pmunster", 1, "wkviolet01", "wkviolet01", "wkviolet01", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale = -100;
   char3.isMasked = true;
   char9.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 14598743, "open", "mttwain", "beardmed4", 1, "butler", "wkmrviolet", "astrofarmer", 1, 1, 1, 1);
   char9.avatar.nextFrame();
   char9._xscale = -100;
   char9.isMasked = true;
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char4.avatar.nextFrame();
   char4._xscale = -100;
   char4.isMasked = true;
   char10.createNPC(0, 0, 0, 0, "specific", 0, 1, 16441545, 5320220, "casual", 333, "beautymark", 1, "wkmsteavee", "wkmsteavee", "hero3", 1, 1, "wkmsteavee", 1);
   char10.avatar.nextFrame();
   char10._xscale = -100;
   char10.isMasked = true;
   char11.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 14408667, "open", "wkgrmpa", "mtcleveland", 1, "wkgrmpa", "wkgrmpa", "astromanure", 1, 1, "wkgrmpa", 1);
   char11.avatar.nextFrame();
   char11._xscale = -100;
   char11.isMasked = true;
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char5.avatar.nextFrame();
   char5._xscale = -100;
   char5.isMasked = true;
   char6.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 7829367, "open", "wkwonka", "wkwonka", 1, "wkwonka", "wkwonka", "wkwonka", 1, "wkwonka", 1, 1);
   char6.avatar.nextFrame();
   char6._visible = false;
   char6.isMasked = true;
   _root.nextFrame();
}
function init()
{
   if(!char.avatar.checkEvent("charlie_metWonka"))
   {
      char1.interaction = "none";
      char2.interaction = "none";
      char3.interaction = "none";
      char4.interaction = "none";
      char5.interaction = "none";
      char1.onPress = CheckSays1;
      char2.onPress = CheckSays2;
      char3.onPress = CheckSays3;
      char4.onPress = CheckSays4;
      char5.onPress = CheckSays5;
      char6.interaction = "none";
      char7.interaction = "phrase";
      char7.talkyText = "Augustus!\nWipe your mouth!";
      char8.interaction = "phrase";
      char8.talkyText = "My little princess Veruca.\nWhat she wants,\nshe gets!";
      char9.interaction = "phrase";
      char9.talkyText = "I am so proud of Violet!\nThere is nothing\nshe can't do!";
      char10.interaction = "phrase";
      char10.talkyText = "My son Mike is going\nto be a movie star one day.\nYou just watch!";
      char11.interaction = "phrase";
      char11.talkyText = "This is going to be the\ngreatest day of Charlie's life!";
      doorEnter._visible = false;
   }
   else
   {
      char1._visible = false;
      char2._visible = false;
      char3._visible = false;
      char4._visible = false;
      char5._visible = false;
      char6._visible = false;
      char7._visible = false;
      char8._visible = false;
      char9._visible = false;
      char10._visible = false;
      char11._visible = false;
      door.gotoAndStop("open");
   }
}
function init2()
{
}
function checkCostumizer(curNPC)
{
   if(_root.useWardrobe)
   {
      char.targetPlayer = curNPC;
      _root.popup("wardrobe.swf", false);
      _root.useWardrobe = false;
      _root.navBar.wardrobeSelect._visible = false;
      _root.navBar.wardrobeDim._visible = false;
      return true;
   }
}
function CheckSays1()
{
   if(checkCostumizer(this))
   {
      return;
   }
   _root.trc("*");
   char.clickClipTarget(PlayerApproachPoint(char1));
   PlayerApproachPoint(char1).targetFunction = function()
   {
      _root.manualSay(char1, "All you can eat chocolate!\nCan you imagine eating\nall the chocolate?");
      char1spoke = true;
   };
   for(var _loc3_ = 1; _loc3_ <= 5; _loc3_++)
   {
      _root.hideSay(_root.camera.scene["char" + _loc3_]);
   }
   char1.sayFunction = CheckAllSays;
}
function CheckSays2()
{
   if(checkCostumizer(this))
   {
      return;
   }
   _root.trc("*");
   char.clickClipTarget(PlayerApproachPoint(char2));
   PlayerApproachPoint(char2).targetFunction = function()
   {
      _root.manualSay(char2, "I thought this factory would\nbe a little fancier.\nIt's not so great.");
      char2spoke = true;
   };
   for(var _loc3_ = 1; _loc3_ <= 5; _loc3_++)
   {
      _root.hideSay(_root.camera.scene["char" + _loc3_]);
   }
   char2.sayFunction = CheckAllSays;
}
function CheckSays3()
{
   if(checkCostumizer(this))
   {
      return;
   }
   _root.trc("*");
   char.clickClipTarget(PlayerApproachPoint(char3));
   PlayerApproachPoint(char3).targetFunction = function()
   {
      _root.manualSay(char3, "I've been working on\nthe same piece of gum\nfor three years!");
      char3spoke = true;
   };
   for(var _loc3_ = 1; _loc3_ <= 5; _loc3_++)
   {
      _root.hideSay(_root.camera.scene["char" + _loc3_]);
   }
   char3.sayFunction = function()
   {
      char3.avatar.head.mouth.gotoAndPlay("gum");
      CheckAllSays();
   };
}
function CheckSays4()
{
   if(checkCostumizer(this))
   {
      return;
   }
   _root.trc("*");
   char.clickClipTarget(PlayerApproachPoint(char4));
   PlayerApproachPoint(char4).targetFunction = function()
   {
      _root.manualSay(char4, "Yippee!");
      char4.action("riflesShoot");
      char4spoke = true;
   };
   for(var _loc3_ = 1; _loc3_ <= 5; _loc3_++)
   {
      _root.hideSay(_root.camera.scene["char" + _loc3_]);
   }
   char4.sayFunction = CheckAllSays;
}
function CheckSays5()
{
   if(checkCostumizer(this))
   {
      return;
   }
   _root.trc("*");
   char.clickClipTarget(PlayerApproachPoint(char5));
   PlayerApproachPoint(char5).targetFunction = function()
   {
      _root.manualSay(char5, "What do you think\nMr. Wonka is like?\nNobody has seen him for years.");
      char5spoke = true;
   };
   for(var _loc3_ = 1; _loc3_ <= 5; _loc3_++)
   {
      _root.hideSay(_root.camera.scene["char" + _loc3_]);
   }
   char5.sayFunction = CheckAllSays;
}
function CheckAllSays()
{
   if(char1spoke == true && char2spoke == true && char3spoke == true && char4spoke == true && char5spoke == true)
   {
      _root.takeClick._visible = true;
      panChar = door;
      char._xscale = -100;
      door.play();
      return true;
   }
   else
   {
      return false;
   }
}
function PlayerApproachPoint($char)
{
   this.createEmptyMovieClip("approachPoint", this.getNextHighestDepth());
   approachPoint._y = $char._y;
   if($char._x < char._x)
   {
      approachPoint._x = $char._x + 50;
   }
   else
   {
      approachPoint._x = $char._x - 50;
   }
   return approachPoint;
}
function enterWonka()
{
   char6._visible = true;
   char6.clickClipTarget(charPoint1);
   char6.reachedTargetFunction = function()
   {
      delete char6.reachedTargetFunction;
      char6.action("disco");
      _global.setTimeout(Delegate.create(this, startEnter), 2000);
   };
}
function startEnter()
{
   char6.avatar.gotoAndPlay("stand");
   _root.manualSay(char6, "Welcome, my little friends!\nWelcome to the factory!");
   char6.sayFunction = function()
   {
      _root.manualSay(char6, "Please come forward\nwith your Golden Tickets.");
      char6.sayFunction = function()
      {
         char1.clickClipTarget(charPoint3);
         char2.clickClipTarget(charPoint4);
         char3.clickClipTarget(charPoint5);
         char4.clickClipTarget(charPoint6);
         char5.clickClipTarget(charPoint7);
         char.clickClipTarget(charPoint8);
         char1.reachedTargetFunction = function()
         {
            delete char1.reachedTargetFunction;
            _root.manualSay(char6, "Boy!\nYou certainly look hungry.");
            char6.sayFunction = function()
            {
               _root.manualSay(char6, "What would your name be?");
               char6.sayFunction = function()
               {
                  _root.manualSay(char1, "Augustus Gloop!\nIs there really all\nthe chocolate you can eat?");
                  char1.sayFunction = function()
                  {
                     _root.manualSay(char6, "There certainly is!\nGo on inside.");
                     char6.sayFunction = function()
                     {
                        char1.clickClipTarget(charPoint2);
                        char2.clickClipTarget(charPoint3);
                        char3.clickClipTarget(charPoint4);
                        char4.clickClipTarget(charPoint5);
                        char5.clickClipTarget(charPoint6);
                        char.clickClipTarget(charPoint7);
                        char2.reachedTargetFunction = function()
                        {
                           delete char2.reachedTargetFunction;
                           _root.manualSay(char6, "Hello young lady,\nwho might you be?");
                           char6.sayFunction = function()
                           {
                              _root.manualSay(char2, "Veruca Salt\nand I think my daddy's\nfactory is bigger.");
                              char2.sayFunction = function()
                              {
                                 _root.manualSay(char6, "Maybe so!\nI humbly welcome you!");
                                 char6.sayFunction = function()
                                 {
                                    char2.clickClipTarget(charPoint2);
                                    char3.clickClipTarget(charPoint3);
                                    char4.clickClipTarget(charPoint4);
                                    char5.clickClipTarget(charPoint5);
                                    char.clickClipTarget(charPoint6);
                                    char3.reachedTargetFunction = function()
                                    {
                                       delete char3.reachedTargetFunction;
                                       _root.manualSay(char6, "And you miss--");
                                       char6.sayFunction = function()
                                       {
                                          _root.manualSay(char3, "Violet Beauregarde!\nGum chewing record holder\nthree years in a row!");
                                          char3.sayFunction = function()
                                          {
                                             char3.avatar.head.mouth.gotoAndPlay("gum");
                                             _root.manualSay(char6, "Charmed!");
                                             char6.sayFunction = function()
                                             {
                                                char3.clickClipTarget(charPoint2);
                                                char4.clickClipTarget(charPoint3);
                                                char5.clickClipTarget(charPoint4);
                                                char.clickClipTarget(charPoint5);
                                                char4.reachedTargetFunction = function()
                                                {
                                                   delete char4.reachedTargetFunction;
                                                   _root.manualSay(char4, "Yippee!");
                                                   char4.action("riflesShoot");
                                                   char4.sayFunction = function()
                                                   {
                                                      _root.manualSay(char6, "Yahoo!\nCome on in!");
                                                      char6.action("score");
                                                      char6.sayFunction = function()
                                                      {
                                                         char4.clickClipTarget(charPoint2);
                                                         char5.clickClipTarget(charPoint3);
                                                         char.clickClipTarget(charPoint4);
                                                         char5.reachedTargetFunction = function()
                                                         {
                                                            _root.manualSay(char6, "And who's this?");
                                                            char6.sayFunction = function()
                                                            {
                                                               _root.manualSay(char5, "I'm charlie bucket, sir.");
                                                               char5.sayFunction = function()
                                                               {
                                                                  _root.manualSay(char6, "And your friend?");
                                                                  char6.sayFunction = function()
                                                                  {
                                                                     _root.manualSay(char, "I'm " + char.avatar.loadName() + ", Mr. Wonka.");
                                                                     char.sayFunction = function()
                                                                     {
                                                                        _root.manualSay(char6, char.avatar.loadName() + ", eh?\nI'll be sure\nto keep an eye on you.");
                                                                        char6.sayFunction = function()
                                                                        {
                                                                           _root.manualSay(char6, "Well, in we go!");
                                                                           char6.sayFunction = function()
                                                                           {
                                                                              char5.clickClipTarget(charPoint2);
                                                                              char6.clickClipTarget(charPoint2);
                                                                              char5.reachedTargetFunction = function()
                                                                              {
                                                                                 delete char5.reachedTargetFunction;
                                                                                 delete char6.sayFunction;
                                                                                 delete char5.sayFunction;
                                                                                 delete char4.sayFunction;
                                                                                 delete char3.sayFunction;
                                                                                 delete char2.sayFunction;
                                                                                 delete char1.sayFunction;
                                                                                 char6._visible = false;
                                                                                 char5._visible = false;
                                                                                 char4._visible = false;
                                                                                 char3._visible = false;
                                                                                 char2._visible = false;
                                                                                 char1._visible = false;
                                                                                 _root.takeClick._visible = false;
                                                                                 panChar = char;
                                                                                 doorEnter._visible = true;
                                                                                 char.avatar.completeEvent("charlie_metWonka");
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
            };
         };
      };
   };
}
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
baseGround = 1690;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Courtyard";
roomNo = 720;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(11);
var char1spoke = false;
var char2spoke = false;
var char3spoke = false;
var char4spoke = false;
var char5spoke = false;
