function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16760231, 5323563, 3, 355, "z_survivalist", "z_survivalist", "z_survivalist", "z_survivalist", "pvampire_girl02", 1, 1, "z_survivalist", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkItem(medallionNum))
   {
      char1.talkyText = "I've learned my lesson,\nfrom now on, I'm just locking\nthe door and staying put.";
   }
   else if(!char.avatar.checkEvent("zombie_spokeToSurvivalist"))
   {
      savedOnPress = char1.onPress;
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
      };
      char1.sayFunction = runFirstConversation;
      char1.talkyText = "I thought the end of the world\nwould come when the machines\nbecame self-aware. But zombies?\nDidn’t see that coming.";
   }
   else
   {
      char1._visible = false;
      delete char1.onEnterFrame;
      delete char1.onPress;
      delete char1.onRollOver;
   }
   char1.interaction = "phrase";
}
function init2()
{
}
function runFirstConversation()
{
   delete char1.targetFunction;
   _root.manualSay(char, "How do you survive\nin here?");
   char.sayFunction = function()
   {
      _root.manualSay(char1, "Canned food, bottled water,\nand the companionship of a shadow\npuppet I call 'Hombre Umbra.'");
      char1.sayFunction = function()
      {
         _root.manualSay(char, "That sounds excruciating.");
         char.sayFunction = function()
         {
            _root.manualSay(char1, "I’ll be honest:\nI’d do just about anything for a\nfresh cup of coffee right about now.");
            char1.sayFunction = function()
            {
               _root.manualSay(char1, "But we all need\nsomething, I reckon.");
               char1.sayFunction = function()
               {
                  _root.manualSay(char, "Yeah! I need to get up to\nthose shipping containers,\nbut the zombies attack me every\ntime I step out of the light.");
                  char.sayFunction = function()
                  {
                     _root.manualSay(char1, "I’ll cover you, soldier.\nI’ll shine a spotlight to let\nyou climb the shipping containers.");
                     char1.sayFunction = function()
                     {
                        delete this.sayFunction;
                        _root.takeClick._visible = false;
                        char.avatar.completeEvent("zombie_spokeToSurvivalist");
                        this.talkyText = "I’ll cover you, soldier.\nI’ll shine a spotlight to let\nyou climb the shipping containers.";
                     };
                     delete this.sayFunction;
                  };
               };
            };
         };
      };
   };
}
function useCoffee()
{
   if(!char.avatar.checkItem(keycardNum) && !char.avatar.checkEvent("zombie_usedKeycard"))
   {
      if(Math.abs(char._x - char1._x) < 300)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(charTarget);
         charTarget.targetFunction = function()
         {
            char._xscale = -100;
            _root.pickedItem = coffeeNum;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               _root.manualSay(char1, "At last, fresh coffee!");
               char1.sayFunction = function()
               {
                  _root.manualSay(char1, "Now that I know you’re\nnot a government stooge,\ncheck out what I found outside.");
                  char1.sayFunction = function()
                  {
                     char.avatar.getItem(keycardNum);
                     char.avatar.deleteItem(coffeeNum);
                     _root.pickedItem = keycardNum;
                     _root.popup("getcard.swf");
                     _root.manualSay(char1, "It’s the key to the\nshipyard’s computer network!");
                     char1.sayFunction = function()
                     {
                        _root.manualSay(char1, "Who knows how deep\nthe rabbit hole goes…");
                        char1.sayFunction = function()
                        {
                           if(!char.avatar.checkEvent("zombie_spokeToSurvivalist"))
                           {
                              delete char1.targetFunction;
                              delete char1.sayFunction;
                              char.avatar.completeEvent("zombie_spokeToSurvivalist");
                           }
                           char1.talkyText = "I’ll cover you, soldier.\nI’ll shine a spotlight to let\nyou climb the shipping containers.";
                           _root.takeClick._visible = false;
                           delete this.sayFunction;
                        };
                     };
                  };
               };
            };
         };
      }
      else
      {
         _root.manualSay(char, "Bleh!\nThis coffee is\ntoo strong!");
      }
   }
   else
   {
      _root.manualSay(char, "Bleh!\nThis coffee is\ntoo strong!");
   }
}
baseGround = 435;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Survivalists Bunker";
roomNo = 751;
notebookNum = 706;
pamphletNum = 707;
mapNum = 708;
flashlightNum = 709;
carKeysNum = 710;
subwayPassNum = 711;
energyBoostNum = 712;
boltCuttersNum = 713;
lightBulbNum = 714;
cameraNum = 715;
keycardNum = 716;
cellPhoneNum = 717;
coffeeNum = 718;
blueberriesNum = 719;
medicalGunNum = 720;
superAntidote = 721;
medallionNum = 1032;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
loadSharedContent();
var savedOnPress;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
