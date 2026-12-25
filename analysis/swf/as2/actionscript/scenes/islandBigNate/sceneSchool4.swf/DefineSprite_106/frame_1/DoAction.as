function init()
{
   drawerExit._visible = false;
   if(char.avatar.checkItem(93))
   {
      drawerTarget.hitArea = drawerHit;
      drawerTarget.onRollOver = _root.useArrow;
      drawerTarget.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      drawerTarget.targetFunction = function()
      {
         if(char.avatar.checkEvent("usedStinkBomb"))
         {
            drawerTarget._visible = false;
            drawerExit._visible = true;
            drawer.onEnterFrame = function()
            {
               if(this._xscale > -30)
               {
                  this._xscale += (-31 - this._xscale) / 4;
               }
               else
               {
                  delete this.onEnterFrame;
               }
               if(this._xscale < 0)
               {
                  this.back._alpha = 100;
               }
            };
         }
      };
   }
   if(char.avatar.checkEvent("usedStinkBomb"))
   {
      godfrey._visible = false;
      stinkBomb.startSmoke();
   }
   else
   {
      stinkBomb._visible = false;
      createEmptyMovieClip("checkPos",this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x > godfrey._x)
         {
            godfrey.talkyText = "Stay away from\nthat file cabinet!";
            godfrey._xscale = godfrey.charScale;
            _root.takeClick._visible = true;
            _root.hideMenu();
            _root.hideChat();
            _root.responding = false;
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            char.trackingClip = false;
            useTargetControl = true;
            char.targetPlayer = godfrey;
            godfrey.targeted = true;
         }
      };
      godfrey.targetFunction = function()
      {
         _root.takeClick._visible = false;
      };
   }
}
function init2()
{
   if(!char.avatar.checkEvent("usedStinkBomb"))
   {
      _root.takeClick._visible = true;
      _root.manualSay(godfrey,"No gum in school!\nAnd no talking in detention!");
      godfrey.sayFunction = function()
      {
         godfrey.engaged = false;
         _root.takeClick._visible = false;
         godfrey.sayFunction = function()
         {
            godfrey.talkyText = "I said no talking!!!";
         };
      };
   }
}
function useStinkBomb()
{
   _root.takeClick._visible = true;
   placeTarget.targetFunction = function()
   {
      char._xscale = - char.charScale;
      char.action("place");
   };
   char.clickClipTarget(placeTarget);
}
function placeFunction()
{
   stinkBomb._visible = true;
   stinkBomb.startSmoke();
   char.avatar.deleteItem(94);
   char.avatar.completeEvent("usedStinkBomb");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 60)
      {
         _root.panMax = 30;
         panChar = godfrey;
      }
      else if(wait == 80)
      {
         _root.manualSay(godfrey,"Eeewh! What is\nthat awful smell?");
         godfrey.sayFunction = function()
         {
            godfrey.clickClipTarget(door);
            door.onEnterFrame = function()
            {
               if(godfrey._x < this._x + 10)
               {
                  delete this.onEnterFrame;
                  godfrey._visible = false;
                  delete checkPos.onEnterFrame;
                  panChar = char;
                  _root.takeClick._visible = false;
               }
            };
         };
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   godfrey.createNPC(50,200,0,0);
   godfrey.avatar.nextFrame();
   godfrey.engaged = true;
   _root.nextFrame();
}
baseGround = 470;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1576;
upLimit = 0;
downLimit = 592;
roomName = "School Detention";
roomNo = 151;
hasItems = false;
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
