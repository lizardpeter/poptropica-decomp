function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("ghost_turnedOnMicroFilm"))
   {
      bgVector.gotoAndStop(2);
      _root.makeBackground();
   }
   book_mc.onRollOver = _root.useArrow;
   book_mc.onRelease = function()
   {
      char.clickClipTarget(this);
      if(char.avatar.checkEvent("ghost_toldSilasMoon"))
      {
         _root.manualSay(char, "I don't need to look in here now.");
      }
      else if(char.avatar.checkEvent("ghost_locatedSilasMoon"))
      {
         _root.manualSay(char, "I should tell the\nlodger I found Silas Moon.");
      }
      else
      {
         _root.popup("Ghost/binderArchive.swf", true, true);
      }
   };
   if(char.avatar.checkEvent("ghost_shownRingToEngraver"))
   {
      overlay_mc._alpha = 50;
      overlay_mc.onRollOver = _root.useArrow;
      overlay_mc.onRelease = function()
      {
         char.clickClipTarget(this);
         if(!char.avatar.checkEvent("ghost_turnedOnMicroFilm"))
         {
            char.avatar.completeEvent("ghost_turnedOnMicroFilm");
            _root.takeClick._visible = true;
            bgVector.gotoAndStop(2);
            _root.makeBackground();
            _root.manualSay(char, "I need to find the newspaper\nfrom August 18, 1929.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.popup("Ghost/microfilm.swf", true, true);
            };
         }
         else
         {
            _root.manualSay(char, "I need to find the newspaper\nfrom August 18, 1929.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.popup("Ghost/microfilm.swf", true, true);
            };
         }
      };
   }
}
function endMicrofilmGame()
{
   _root.takeClick._visible = false;
   if(microwon == true)
   {
      char.avatar.completeEvent("ghost_readMicrofilm");
      _root.manualSay(char, "Flatbottom is the magistrate!\nI think I know who the mysterious\ncloaked figure is now!");
   }
   else
   {
      _root.manualSay(char, "I should find that article.");
   }
}
function endArchiveGame()
{
   if(iswon == true)
   {
      char.avatar.completeEvent("ghost_locatedSilasMoon");
      _root.manualSay(char, "The lodger will be happy\nI found his uncle's grave.");
   }
   else
   {
      _root.manualSay(char, "I need to find Silas Moon.");
   }
}
function init2()
{
}
baseGround = 480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "NewspaperBasement";
roomNo = 548;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
