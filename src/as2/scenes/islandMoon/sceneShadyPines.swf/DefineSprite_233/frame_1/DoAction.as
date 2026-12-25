function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 10066329, 1, 131, "oldsherpa", 1, 9, "lc_alan", "lc_alan", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
function init()
{
   buzzerClick.onRollOver = _root.useArrow;
   buzzerClick.onRelease = function()
   {
      char.clickClipTarget(buzzerPoint);
      buzzerPoint.targetFunction = function()
      {
         char._xscale = -100;
         if(!char.avatar.checkEvent("moon_buzzerDeciphered"))
         {
            _root.manualSay(char, "I don't see anybody named\n'Alan Turing' on here.\nUnless it's in code...");
            char.sayFunction = function()
            {
               delete char.sayFunction;
               _root.popup("Moon/buzzer.swf", true, true, false);
            };
         }
         else
         {
            _root.popup("Moon/buzzer.swf", true, true, false);
         }
      };
   };
}
function init2()
{
}
function ClickBuzzer($button)
{
   _root.takeClick._visible = true;
   panChar = char1;
   _root.closePopup();
   switch($button)
   {
      case 1:
         _root.manualSay(char1, "Bzz!");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "Go away!");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         };
         break;
      case 2:
         _root.manualSay(char1, "Bzz!");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "Why don't you take one small\nstep away from my door,\nand one giant leap for mankind!");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         };
         break;
      case 3:
         _root.manualSay(char1, "Bzz!");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "I receive billions and\nbillions of junk mail,\nI don't want any more!");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         };
         break;
      case 4:
         _root.manualSay(char1, "Bzz!");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "Buzz off!");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         };
         break;
      case 5:
         _root.manualSay(char1, "Bzz!");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "This is my third encounter\nwith solicitors today,\nleave me alone!");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         };
         break;
      case 6:
         _root.manualSay(char1, "Bzz!");
         if(!char.avatar.checkEvent("moon_buzzerDeciphered"))
         {
            if(deciphered == false)
            {
               char1.sayFunction = function()
               {
                  _root.manualSay(char1, "I'm busy, earthling.\nCome back later!");
                  char1.sayFunction = function()
                  {
                     delete char1.sayFunction;
                     _root.takeClick._visible = false;
                     panChar = char;
                  };
               };
            }
            else
            {
               char1.sayFunction = function()
               {
                  _root.manualSay(char, "Excuse me,\nI'm looking for Alan Turing.");
                  char.sayFunction = function()
                  {
                     _root.manualSay(char1, "Now there's a name\nI've not heard for a\nlong, long time.");
                     char1.sayFunction = function()
                     {
                        _root.manualSay(char, "I need his help. We have\nthese encoded transmissions from\nan alien civilization, and -");
                        char.sayFunction = function()
                        {
                           char1._visible = true;
                           char1.clickClipTarget(buzzerPoint2);
                           _root.manualSay(char1, "An alien civilization!");
                           char1.sayFunction = function()
                           {
                              _root.manualSay(char, "That was fast.");
                              char.sayFunction = function()
                              {
                                 _root.manualSay(char1, "I never could resist a good cipher,\nbut my eyes aren't what they used to be.\nWe'll have to work together to solve them.");
                                 char1.sayFunction = function()
                                 {
                                    _root.manualSay(char, "Let's head back to mission\ncontrol and get started!");
                                    char.sayFunction = function()
                                    {
                                       char.avatar.completeEvent("moon_buzzerDeciphered");
                                       char.loadScene("MissInterior", 911, 477);
                                       delete char.sayFunction;
                                       delete char1.sayFunction;
                                    };
                                 };
                              };
                           };
                        };
                     };
                  };
               };
            }
         }
         else
         {
            char1.sayFunction = function()
            {
               _root.manualSay(char, "No one's home.");
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         }
         break;
      case 7:
         _root.manualSay(char1, "Bzz!");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "Klaatu, Barada, Nikto be quiet!\nStop barking I can't tell\nwho is at the door! Hello?");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
            };
         };
         break;
   }
}
function EnterAlan()
{
   char1._visible = true;
   _root.manualSay(char1, "blah blah blah");
   char1.sayFunction = function()
   {
   };
}
function Reset()
{
   _root.takeClick._visible = false;
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Shady Pines";
roomNo = 0;
var radioMode = "buzzer";
var deciphered = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
