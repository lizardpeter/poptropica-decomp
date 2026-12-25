function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHgardener01", 1, "MTHgardener01", "MTHbookie", "MTHgardener01", "MTHfisherman", 1, "MTHhoe", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 200, 0, 0, "specific", 0, "undefined", 13806194, 0, "casual", "skullPirate5", 1, 1, "MTHgardener02", "MTHgardener02", "MTHgardener02", "MTHgardener02", 1, "MTHgardener02", 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 13806194, 3947580, "open", "pPharaoh", "skullMainOldMan", 1, "MTHgardener03", "MTHgardener03", "MTHfisherman", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16105299, "open", "MTHjack", 1, 1, "MTHannie", "MTHkimono04", "MTHkimono04", 1, 1, "camera", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4664853, "open", "MTHjack", "", "MTHjack", "MTHjack", "MTHkimono05", "MTHkimono05", "MTHjack", 1, "MTHjack", 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char7.avatar.nextFrame();
   char8.createNPC(100, 200, 0, 0, "specific", 0, "undefined", 16441545, 3947580, "open", "mythBeach1", 1, 1, "MTHgardener04", "MTHgardener04", "MTHgardener04", 1, "MTHbasket", 1, "MTHgardener04");
   char8.avatar.nextFrame();
   _root.nextFrame();
}
function init() /*: 6 */
{
   if(!char.avatar.checkEvent("japan_enteredGarden"))
   {
      char4._xscale = -char4._xscale;
      char5._xscale = -char5._xscale;
      _root.takeClick._visible = true;
      _root.manualSay(char4, "We’ll go on ahead. You\nshould try to find a kimono\nso you can blend in.");
      char4.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char5, "Take this magic amulet.\nIt’ll return you to the Tree\nHouse whenever you need it.");
         char5.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = amuletNum;
            char.avatar.getItem(amuletNum);
            _root.popup("getcard.swf");
            getFunction = function()
            {
               delete getFunction;
               char4._xscale = -char4._xscale;
               char5._xscale = -char5._xscale;
               char4._visible = true;
               char4.interaction = "none";
               char4.Static = true;
               char4.clickTarget(-100);
               char5._visible = true;
               char5.interaction = "none";
               char5.Static = true;
               char5.clickTarget(-100);
               pauseIt = setInterval(function()
               {
                  clearInterval(pauseIt);
                  _root.takeClick._visible = false;
                  char.avatar.completeEvent("japan_enteredGarden");
                  char4._visible = false;
                  char5._visible = false;
               }, 1500);
            };
         };
      };
   }
   else
   {
      char4._visible = false;
      char5._visible = false;
   }
   if(char.avatar.checkEvent("japan_talkedToBasho"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I haven't seen Basho. I'm bent\nover looking at dirt all day.";
      char2.interaction = "phrase";
      char2.talkyText = "I know someone named\nBashi... does that help?";
      char3.interaction = "phrase";
      char3.talkyText = "You can't just go to the store\nand buy a ninja master, you know.";
      char8.interaction = "phrase";
      char8.talkyText = "If Basho wanted you to find\nhim, believe me, you'd know it.";
   }
   else if(char.avatar.checkItem(passportNum))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Are you new here?";
      char2.interaction = "phrase";
      char2.talkyText = "Oh good, you have a passport.";
      char3.interaction = "phrase";
      char3.talkyText = "All day long, it's\nwork, work, work.";
      char8.interaction = "phrase";
      char8.talkyText = "I'd love to chat, but I've\ngot too much work to do.";
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "Go away! I can’t be\nseen near a foreigner.";
      char2.interaction = "phrase";
      char2.talkyText = "The samurai will be asking\nfor your passport. You do\nhave a passport, right?";
      char3.interaction = "phrase";
      char3.talkyText = "A gaijin! I haven’t seen\none of you in, well, ever!";
      char8.interaction = "phrase";
      char8.talkyText = "You certainly are strange looking.";
   }
   char6._xscale = -100;
   char7._xscale = -100;
   if(!char.avatar.checkEvent("japan_wentToJail"))
   {
      bgVector.gotoAndStop(2);
      _root.makeBackground();
      doorHit.onRollOver = _root.useArrow;
      hutExit._y = 2500;
      doorHit.onPress = function()
      {
         _root.manualSay(char, "Looks like this place\nis closed right now.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
         };
      };
   }
   else
   {
      doorHit._visible = false;
   }
   if(!char.avatar.checkItem(passportNum))
   {
      char6.interaction = "phrase";
      char6.talkyText = "No passport? You're coming\nwith us, foreigner!";
      char7.interaction = "phrase";
      char7.talkyText = "No passport? You're coming\nwith us, foreigner!";
      this.onEnterFrame = function() /*: 6 */
      {
         if(char._x <= char7._x + 120)
         {
            delete this.onEnterFrame;
            _root.takeClick._visible = true;
            char7.onPress();
            char6.sayFunction = char7.sayFunction = function() /*: 6 */
            {
               delete this.sayFunction;
               wallHit._y = 500;
               char7.clickTarget(-100);
               char6.clickTarget(-100);
               char.clickClipTarget(hitClip);
               pauseIt2 = setInterval(function() /*: 5 */
               {
                  clearInterval(pauseIt2);
                  var _loc2_ = ["JailCell", 318, 495];
                  _root.camera.scene.char.exitRoom({desc: _loc2_, island: "Japan"});
               }, 1500);
            };
         }
      };
   }
   else
   {
      char6.interaction = "phrase";
      char6.talkyText = "Move along, citizen!";
      char7.interaction = "phrase";
      char7.talkyText = "Move along, citizen!";
   }
}
function setPassport()
{
   delete this.onEnterFrame;
   if(char.avatar.checkEvent("japan_talkedToBasho"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I haven't seen Basho. I'm bent\nover looking at dirt all day.";
      char2.interaction = "phrase";
      char2.talkyText = "I know someone named\nBashi... does that help?";
      char3.interaction = "phrase";
      char3.talkyText = "You can't just go to the store\nand buy a ninja master, you know.";
      char8.interaction = "phrase";
      char8.talkyText = "If Basho wanted you to find\nhim, believe me, you'd know it.";
   }
   else if(char.avatar.checkItem(passportNum))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Are you new here?";
      char2.interaction = "phrase";
      char2.talkyText = "Oh good, you have a passport.";
      char3.interaction = "phrase";
      char3.talkyText = "All day long, it's\nwork, work, work.";
      char8.interaction = "phrase";
      char8.talkyText = "I'd love to chat, but I've\ngot too much work to do.";
   }
   char6.interaction = "phrase";
   char6.talkyText = "Move along, citizen!";
   char7.interaction = "phrase";
   char7.talkyText = "Move along, citizen!";
}
function init2()
{
}
baseGround = 1810;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Japan Imperial Garden";
roomNo = 446;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
