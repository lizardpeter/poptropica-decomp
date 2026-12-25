function init()
{
   if(char.avatar.checkEvent("beatJungleBoss"))
   {
      loader1.unloadClip(char1);
      cage.nextFrame();
      btnUnicorn._visible = false;
      unicorn._visible = false;
   }
   if(!char.avatar.checkItem(128))
   {
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "I lost my weapon\non the jungle floor!\nCan you recover it?");
            char1.sayFunction = null;
         };
      };
   }
   else
   {
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "Use the laser lance\nto open the cage!");
            char1.sayFunction = null;
         };
      };
   }
   onEnterFrame = function()
   {
      birdWait++;
      if(birdWait > 30)
      {
         birdWait = 0;
         curBird++;
         if(curBird > 4)
         {
            curBird = 1;
         }
         openEgg(curBird);
      }
   };
}
function init2()
{
}
function openCage()
{
   cage.nextFrame();
   btnUnicorn._visible = false;
   unicorn.onRollOver = _root.useArrow;
   unicorn.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   unicorn.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char1._xscale = -char1.charScale;
      panChar = char1;
      _root.manualSay(char1, "Look out! The mother\nphoenix is coming!");
      char1.sayFunction = function()
      {
         char1.sayFunction = null;
         _root.popup("astro_unicorn.swf");
         _root.takeClick._visible = false;
         panChar = char;
      };
   };
}
function doLose()
{
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
}
function doRetry()
{
   doLose();
   createEmptyMovieClip("reload", getNextHighestDepth());
   reload.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      _root.popup("astro_unicorn.swf");
      this.removeMovieClip();
   };
}
function doWin()
{
   doLose();
   char.avatar.completeEvent("beatJungleBoss");
   _root.takeClick._visible = true;
   cageHit.id = null;
   char.currentHit = null;
   char.ground = char._y = baseGround;
   char1.onPress();
   char1.interaction = "phrase";
   char1.talkyText = "Another trick! The Pegasus\nwas a decoy! I will\naccompany you in your\nsearch for the Princess!";
   char1.sayFunction = function()
   {
      char.loadScene("RocketJungle", 530, 540);
   };
}
function openEgg(num) /*: 2 0 */
{
   bird = this["bird" + num];
   bird._visible = true;
   bird.hitting = false;
   bird.id = "hit";
   bird.onEnterFrame = function()
   {
      this._y += (this.targetY - this._y) / 4;
      this.top._rotation = (this.startY - this._y) / 2;
      if(this._y < this.targetY + 1)
      {
         closeEgg(this.num);
      }
   };
}
function closeEgg(num)
{
   bird = this["bird" + num];
   bird.id = null;
   bird.onEnterFrame = function()
   {
      this._y += (this.startY - this._y) / 4;
      this.top._rotation = (this.startY - this._y) / 2;
      if(this._y > this.startY - 1)
      {
         this._y = this.startY;
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 4338204, "open", 1, 1, "greenKnight", "bald", "greenKnight", "greenKnight", "greenKnight", 1, "greenKnight", "greenKnight");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1144;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2240;
upLimit = 0;
downLimit = 1440;
roomName = "Robot Jungle 2";
roomNo = 182;
hasItems = false;
curBird = 0;
birdWait = 0;
btnUnicorn.onRollOver = _root.useArrow;
btnUnicorn.onRelease = function()
{
   char.clickClipTarget(this);
};
btnUnicorn.targetFunction = function()
{
   if(char.avatar.checkItem(128))
   {
      openCage();
   }
   else
   {
      _root.manualSay(char, "It's sealed shut!");
   }
};
for(i = 1; i <= 4; i++)
{
   bird = this["bird" + i];
   bird.setMask(this["mask" + i]);
   bird._visible = false;
   bird.startY = bird._y;
   bird.targetY = bird._y - 200;
   bird.num = i;
   bird.top = this["top" + i];
   bird.id = null;
}
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 1;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
