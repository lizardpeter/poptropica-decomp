function init()
{
   if(char.avatar.checkItem(1008))
   {
      rosa.interaction = "phrase";
      rosa.talkyText = "Great work!";
   }
   diveExit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   diveExit.targetFunction = function()
   {
      if(char.avatar.facialFrame == "scuba2" && char.avatar.packFrame == "scuba2")
      {
         char.exitRoom(diveExit);
      }
      else
      {
         _root.manualSay(char,"It\'s not safe to dive\nwithout the right gear.");
      }
   };
   if(char.avatar.checkItem(92) || char.avatar.checkItem(91))
   {
      item92._visible = false;
      item92.id = null;
      delete item92.onEnterFrame;
   }
   if(char.avatar.checkItem(96))
   {
      capn.q3 = "<FONT COLOR=\'#015201\'>I have your trap!</FONT>";
      capn.a3 = "Ahoy! My lucky trap!\nHere, matey, you take\nthe goods inside as\na token of me thanks.";
      capn.chatFunction3 = function()
      {
         _root.takeClick._visible = true;
         capn.sayFunction = function()
         {
            char.avatar.deleteItem(96);
            _root.pickedItem = 96;
            _root.giveTarget = capn;
            _root.popup("givecard.swf");
            capn.giveFunction = function()
            {
               char.avatar.getItem(97);
               _root.pickedItem = 97;
               _root.popup("getcard.swf");
               getFunction = function()
               {
                  getFunction = null;
                  _root.manualSay(capn,"Yer also welcome\nto take me jet ski\nfor a ride.");
                  capn.sayFunction = function()
                  {
                     capn.sayFunction = null;
                     char.avatar.getItem(100);
                     _root.pickedItem = 100;
                     _root.popup("getcard.swf");
                     _root.takeClick._visible = false;
                  };
               };
            };
            capn.interaction = "phrase";
            capn.sayFunction = null;
         };
      };
   }
   else if(char.avatar.checkItem(97))
   {
      capn.interaction = "phrase";
   }
   if(char.avatar.checkEvent("turnedLightHouse"))
   {
      light._rotation = -180;
   }
   else
   {
      btnLight.onRollOver = _root.useArrow;
      btnLight.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnLight.targetFunction = function()
      {
         _root.manualSay(char,"I\'ll need something with\na firm grip to crank\nthat thing around.");
      };
   }
}
function useLobster()
{
   if(char.avatar.checkEvent("turnedLightHouse"))
   {
      _root.manualSay(char,"No need to\nturn it again.");
   }
   else
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(lightTarget);
      lightTarget.targetFunction = function()
      {
         _root.manualSay(char,"This lobster makes\na perfect wrench!");
         char.sayFunction = function()
         {
            char.sayFunction = null;
            light.turn = 0;
            light.onEnterFrame = function()
            {
               if(this.turn > -180)
               {
                  this.turn -= 1;
               }
               else
               {
                  this.turn = -180;
                  delete this.onEnterFrame;
                  char.avatar.completeEvent("turnedLightHouse");
                  btnLight._visible = false;
                  _root.takeClick._visible = false;
                  _root.popup("bignate_light.swf");
               }
               this._rotation = this.turn;
               crank._rotation -= 10;
            };
         };
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   capn.createNPC(0,0,0,0);
   capn.avatar.nextFrame();
   capn._xscale *= -1;
   rosa.createNPC(0,0,0,0);
   rosa.avatar.nextFrame();
   rosa._xscale *= -1;
   nate.createNPC(0,0,0,0);
   nate.avatar.nextFrame();
   nate.interaction = "none";
   nate._visible = false;
   _root.nextFrame();
}
baseGround = 2200;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1800;
upLimit = 0;
downLimit = 1970;
roomName = "Puffin Point";
roomNo = 146;
hasItems = false;
fg.swapDepths(200);
attachMovie("Nate","nate",100,{_x:1000,_y:1700});
jetTarget.hitArea = jetHit;
jetTarget.onRollOver = function()
{
   _root.pointer.gotoAndStop("exit3D");
   _root.pointer.labelFld.text = "RIDE";
};
jetTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
jetTarget.targetFunction = function()
{
   if(char.avatar.checkItem(100))
   {
      if(char.avatar.checkEvent("sawMap"))
      {
         _root.takeClick._visible = true;
         nate._visible = true;
         nate.checkHits = true;
         nate.targetX = char._x;
         nate.targetY = char._y;
         onEnterFrame = function()
         {
            if(Math.abs(nate._y - nate.targetY) < 10)
            {
               delete onEnterFrame;
               nate.targetX = nate._x;
               if(char.avatar.checkItem(98))
               {
                  _root.manualSay(nate,"So you think you\ncan beat me again?");
               }
               else
               {
                  _root.manualSay(nate,"Whatever\'s out there, I\'m\ngoing to get it first!");
               }
               nate.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  nate.sayFunction = null;
                  _root.popup("bignate_jetski.swf");
               };
            }
         };
      }
      else
      {
         _root.manualSay(char,"I don\'t see any reason\nto cruise around the\nopen sea right now.");
      }
   }
   else
   {
      _root.manualSay(char,"I\'d need the\nkeys to start it.");
   }
};
telTarget.hitArea = telArea;
telTarget.onRollOver = _root.useArrow;
telTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
telTarget.targetFunction = function()
{
   _root.popup("bignate_telescope.swf",true);
};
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
