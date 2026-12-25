function init()
{
   if(char.avatar.checkEvent("beatBoss6"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   }
   char2._visible = false;
}
function init2()
{
   if(!char.avatar.checkEvent("beatBoss6"))
   {
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan", getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 170.5)
         {
            _root.takeClick._visible = false;
            char1._visible = false;
            char1.trackingClip = false;
            char1._x = char1.targetX = 852;
            char1.ground = char1._y = char1.baseGround = char1.targetY = 3120;
            char1.targetVer = char1.targetHor = false;
            char1.talkyText = "It's going to take more\nthan that to stop me!\nBwaah ha ha!!!";
            char1.sayFunction = function()
            {
               char1.action("laugh");
               char2._visible = true;
               char2.maxSpeed = char2.runMaxSpeed;
               char2.clickTarget(char1._x, char1._y);
               checkPan.onEnterFrame = function()
               {
                  if(char2.hit.hitTest(char1.hit))
                  {
                     _root.showSound("pow", char1._x, char1._y - 50);
                     char1.checkHits = true;
                     char1.hurting = true;
                     char1.ground = baseGround;
                     char1.jumping = true;
                     char1.charState = "jump";
                     char1.avatar.gotoAndPlay("hurt");
                     char1.spin = 12;
                     char1.vSpeed = -10;
                     char1.speed = -10;
                     char1.targetVer = false;
                     char1.targetHor = false;
                     char1.interaction = "none";
                     char2.speed = 0;
                     char2.targetX = char2._x;
                     char2.targetHor = false;
                     _root.manualSay(char2, "Your trusty sidekick\nhas arrived!");
                     char2.sayFunction = function()
                     {
                        _root.takeClick._visible = false;
                        char2.action("proud");
                     };
                     this.onEnterFrame = function()
                     {
                        char1.targetX = char1._x;
                        if(char1.charState == "stand")
                        {
                           char1.action("dizzy");
                           delete this.onEnterFrame;
                           bg.onPress = exitHit1.onRelease = exitHit2.onRelease = function()
                           {
                              _root.takeClick._visible = true;
                              char.targetHor = true;
                              char.targetVer = true;
                              char.tracking = true;
                              useTargetControl = true;
                              char.targetPlayer = char1;
                              char1.targeted = true;
                           };
                        }
                     };
                  }
               };
               char1.targetFunction = function()
               {
                  char.action("handcuff");
                  char.avatar.completeEvent("beatBoss6");
               };
            };
            this.onEnterFrame = function()
            {
               if(char._y < 280 && char.upIsDown)
               {
                  _root.popup("superchase.swf", false);
                  char._y = 0;
                  char.vSpeed = 0;
                  char.upIsDown = false;
               }
            };
         }
         else if(panWait > 155)
         {
            panChar = char;
         }
         else if(panWait > 46.5 && !posedBoss)
         {
            posedBoss = true;
            _root.responding = true;
            _root.showSay(char1, "Catch me if you can!");
            char1.sayFunction = function()
            {
               char1.soaring = true;
               char1.clickClipTarget(flyTarget);
            };
         }
         else if(panWait > 15)
         {
            panChar = char1;
         }
      };
   }
}
function captureVillain()
{
   _root.popup("supernews.swf", false);
}
function resetStatues()
{
   for(s = 1; s <= 3; s++)
   {
      this["statue" + s]._x = this["statue" + s].startX;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 16769649, 16747718, "squint", "prisoner5", "bangs1", 1, "prisoner5", "prisoner1", 4, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.avatar.meanEyes();
   char1.interaction = "phrase";
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 15383296, "open", "nerd", "acne", "nerd", "nerd", "nerd", "nerd", "hero7", 1, 1, "underwear");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 3400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2076;
upLimit = 0;
downLimit = 3186;
roomName = "The Skyscraper";
roomNo = 94;
hasItems = false;
for(s = 1; s <= 3; s++)
{
   this["statue" + s].startX = this["statue" + s]._x;
}
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 2;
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
