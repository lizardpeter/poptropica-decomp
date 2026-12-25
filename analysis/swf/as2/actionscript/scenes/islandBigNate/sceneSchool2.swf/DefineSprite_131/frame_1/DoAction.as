function init()
{
   if(char.avatar.checkItem(1008))
   {
      jenny.talkyText = "Finally we can make this a\nfirst-class school again!\nAnd we owe it all to you!";
   }
   else
   {
      jenny.interaction = "none";
      jenny.targetFunction = function()
      {
         nate._xscale = -100;
         _root.manualSay(nate,"Jenny, m\'lady! Can I walk\nyou home after school?");
         nate.sayFunction = function()
         {
            nate.sayFunction = null;
            _root.manualSay(jenny,"Leave me alone, Nate. I can\'t\nlook for the time capsule\nwith you pestering me!");
         };
      };
   }
   nate.interaction = "phrase";
   nate.talkyText = "What a dump! Why does\neverybody think this\nschool is worth saving?";
   if(!char.avatar.checkEvent("openedLocker"))
   {
      btnLocker.onRollOver = _root.useArrow;
      btnLocker.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnLocker.targetFunction = function()
      {
         if(char.avatar.checkEvent("completedComic"))
         {
            _root.popup("bignate_locker.swf");
         }
         else
         {
            _root.manualSay(char,"I don\'t know\nthe combination.");
         }
      };
   }
   if(!char.avatar.checkEvent("usedStinkBomb"))
   {
      btnBlock.onRollOver = _root.useArrow;
      btnBlock.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnBlock.targetFunction = function()
      {
         _root.manualSay(char,"Detention!? I\'m not\ngoing in there!");
      };
   }
   if(char.avatar.checkEvent("openedLocker"))
   {
      junk._visible = true;
   }
   else
   {
      junk._visible = false;
   }
   junk.onRollOver = _root.useArrow;
   junk.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   junk.targetFunction = function()
   {
      if(!char.avatar.checkItem(93))
      {
         _root.takeClick._visible = true;
         _root.manualSay(char,"Hmm... what\'s this?");
         char.sayFunction = function()
         {
            char.sayFunction = null;
            _root.takeClick._visible = false;
            char.avatar.getItem(93);
            _root.pickedItem = 93;
            _root.popup("getcard.swf");
         };
      }
      else
      {
         _root.manualSay(char,"I already found\nwhat I need.");
      }
   };
}
function init2()
{
   nate._x = char._x;
}
function checkGum()
{
   if(!char.avatar.checkEvent("usedStinkBomb"))
   {
      _root.takeClick._visible = true;
      godfrey._visible = true;
      _root.panMax = 30;
      panChar = godfrey;
      onEnterFrame = function()
      {
         if(_root.camera._x > -1)
         {
            delete onEnterFrame;
            _root.manualSay(godfrey,"I smell bubble gum!\nGet over here!");
            godfrey.sayFunction = function()
            {
               char.clickClipTarget(detention);
               detention.targetFunction = function()
               {
                  char.exitRoom(detention);
               };
            };
         }
      };
   }
}
function openLocker()
{
   char._x += 800;
   char.avatar.gotoAndPlay("dizzy");
   char.avatar.completeEvent("openedLocker");
   junk._visible = true;
   btnLocker._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   jenny.createNPC(0,0,0,0);
   jenny.avatar.nextFrame();
   godfrey.createNPC(0,0,0,0);
   godfrey.avatar.nextFrame();
   godfrey._xscale *= -1;
   godfrey._visible = false;
   nate.createNPC(0,0,0,0);
   nate.avatar.nextFrame();
   nate._xscale *= -1;
   _root.nextFrame();
}
baseGround = 470;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1554;
upLimit = 0;
downLimit = 548;
roomName = "School 2";
roomNo = 149;
hasItems = false;
attachMovie("Nate","nate",getNextHighestDepth(),{_x:900,_y:baseGround});
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
