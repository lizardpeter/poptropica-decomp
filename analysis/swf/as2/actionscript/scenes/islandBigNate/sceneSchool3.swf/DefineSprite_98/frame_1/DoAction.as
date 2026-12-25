function init()
{
   if(char.avatar.checkItem(1008))
   {
      nate.removeMovieClip();
   }
   nate.interaction = "phrase";
   nate.talkyText = "I may not be much\nhelp here. I usually\nsleep through science.";
   if(char.avatar.checkEvent("madeStinkBomb"))
   {
      bottle._visible = false;
   }
   else
   {
      labTarget.hitArea = labHit;
      labTarget.onRollOver = _root.useArrow;
      labTarget.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      labTarget.targetFunction = function()
      {
         _root.popup("bignate_lab.swf",true);
      };
   }
}
function init2()
{
   nate._x = char._x;
}
function getStinkBomb()
{
   bottle.nextFrame();
   _root.takeClick._visible = true;
   _root.manualSay(nate,"Wow, a stink bomb!\nNow that\'s what I\ncall a science project!");
   nate.sayFunction = function()
   {
      nate.sayFunction = null;
      char.avatar.getItem(94);
      char.avatar.completeEvent("madeStinkBomb");
      _root.pickedItem = 94;
      _root.popup("getcard.swf");
      _root.takeClick._visible = false;
      bottle._visible = false;
      labTarget._visible = false;
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   francis.createNPC(0,0,0,0);
   francis.avatar.nextFrame();
   francis._xscale *= -1;
   nate.createNPC(300,-100,0,0);
   nate.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 470;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1607;
upLimit = 0;
downLimit = 552;
roomName = "School Science Lab";
roomNo = 150;
hasItems = false;
attachMovie("Nate","nate",getNextHighestDepth(),{_x:1200,_y:baseGround});
_root.makeBackground();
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
