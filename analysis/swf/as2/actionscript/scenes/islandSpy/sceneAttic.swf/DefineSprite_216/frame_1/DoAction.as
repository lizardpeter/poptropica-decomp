function init()
{
   if(char.avatar.checkEvent("gotClue6"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
   else
   {
      char1.targetFunction = function()
      {
         char.clickClipTarget(agentHit);
         _root.takeClick._visible = true;
         char1.targetFunction = null;
      };
      agentHit.targetFunction = function()
      {
         char.speed = 0;
         char.action("place");
         createEmptyMovieClip("saveAgent",getNextHighestDepth());
         saveAgent.wait = 0;
         saveAgent.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               char.tracking = true;
               useTargetControl = true;
               char.targetPlayer = char1;
               char1.targeted = true;
               char1.engaged = false;
               char1.interaction = "phrase";
               char1.sayFunction = function()
               {
                  _root.showSay(char1,"I have something\nthat will help you\non your mission.");
                  char1.sayFunction = function()
                  {
                     char.avatar.getItem(63);
                     _root.pickedItem = 63;
                     _root.popup("getcard.swf");
                     getFunction = function()
                     {
                        _root.showSay(char1,"I\'ve also uncovered some\ntop secret information.");
                        char1.sayFunction = function()
                        {
                           char.avatar.completeEvent("gotClue6");
                           _root.pickedItem = 68;
                           _root.popup("getcard.swf");
                           char1.sayFunction = null;
                           getFunction = function()
                           {
                              char1.checkHits = true;
                              char1.isChar = true;
                              char1.clickClipTarget(agentExit);
                              agentExit.targetFunction = function()
                              {
                                 char1._visible = false;
                                 delete char1.onEnterFrame;
                                 loader1.unloadClip(char1);
                                 _root.takeClick._visible = false;
                              };
                              getFunction = null;
                           };
                        };
                     };
                  };
               };
            }
            else if(this.wait > 15)
            {
               char1._rotation += (- char1._rotation) / 4;
               char1._x = char1.targetX += (130 - char1._x) / 4;
            }
            else if(this.wait == 15)
            {
               ropeExplode(char1);
               char1.avatar.arm1._visible = char1.avatar.arm2._visible = char1.avatar.hand1._visible = char1.avatar.hand2._visible = true;
               char1.avatar.facialFrame = char1.avatar.overshirtFrame = 1;
               char1.avatar.setParts();
               char1.action("celebrate");
            }
         };
         agentHit.targetFunction = null;
         agentHit._visible = false;
      };
   }
}
function init2()
{
}
function ropeExplode(clip)
{
   i = 1;
   while(i <= 8)
   {
      rope = Rope.duplicateMovieClip("rope" + i,getNextHighestDepth());
      rope._x = clip._x - 30;
      rope._y = clip._y - 25;
      rope._rotation = Math.random() * 360;
      rope._xscale = Math.random() * 50 + 50;
      rope.velX = Math.random() * 20 - 10;
      rope.velY = (- Math.random()) * 20;
      rope.onEnterFrame = function()
      {
         this.velY += 1;
         this._x += this.velX;
         this._y += this.velY;
         if(this._xscale > 5)
         {
            this._xscale -= 5;
         }
         else
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16769649,0,"squint",15,1,"tied","34","tux","SS",1,1,"tied",1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char1.avatar.arm1._visible = char1.avatar.arm2._visible = char1.avatar.hand1._visible = char1.avatar.hand2._visible = false;
   char1._rotation = -90;
   char1.interaction = "none";
   _root.nextFrame();
}
baseGround = 463;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1733;
upLimit = 0;
downLimit = 542;
roomName = "The Mansion Attic";
roomNo = 35;
hasItems = false;
var bgBitmap = new flash.display.BitmapData(rightLimit,downLimit,false,4294967295);
bg.attachBitmap(bgBitmap,bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var Chars = new Array();
numChars = 1;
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
