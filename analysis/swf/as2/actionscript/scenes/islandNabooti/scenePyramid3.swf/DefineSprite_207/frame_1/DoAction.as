function init()
{
   pull.onRollOver = _root.useArrow;
   pull.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pull.targetFunction = function()
   {
      _root.takeClick._visible = true;
      this.nextFrame();
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 10)
         {
            delete this.onEnterFrame;
            char.exitRoom(this);
         }
      };
   };
   if(char.avatar.checkEvent("openedPyramidWall"))
   {
      wall._visible = false;
      wallHit.id = null;
   }
   else
   {
      createEmptyMovieClip("linkCheck",getNextHighestDepth());
      linkCheck.onEnterFrame = function()
      {
         if(brick1.linkHit.hitTest(brickHit1) && brick2.linkHit.hitTest(brickHit2) && brick3.linkHit.hitTest(brickHit3) && brick4.linkHit.hitTest(brickHit4))
         {
            char.avatar.completeEvent("openedPyramidWall");
            _root.takeClick._visible = true;
            delete this.onEnterFrame;
            panChar = wallHit;
            wall.wait = 0;
            wallHit.id = null;
            char.mouseFollow = false;
            wall.onEnterFrame = function()
            {
               if(this.wait > 15)
               {
                  if(this._y > 505)
                  {
                     this._y -= 2;
                  }
                  else
                  {
                     this.wait++;
                     if(this.wait > 30)
                     {
                        delete this.onEnterFrame;
                        panChar = char;
                        _root.takeClick._visible = false;
                     }
                  }
               }
               else
               {
                  this.wait++;
               }
            };
         }
      };
   }
   p0.onEnterFrame = p1.onEnterFrame = p2.onEnterFrame = p3.onEnterFrame = p4.onEnterFrame = p5.onEnterFrame = function()
   {
      if(char.currentHit == this && !char.jumping)
      {
         this.onEnterFrame = function()
         {
            if(char.currentHit != this || char._x < this.leftLimit || char._x > this.rightLimit)
            {
               delete this.onEnterFrame;
               char.currentHit = null;
               char.ground = baseGround;
               this.id = null;
               i = 1;
               while(i <= 4)
               {
                  piece = this._parent[this._name + "_" + i];
                  piece.velY = 0;
                  piece.wait = Math.random() * 4;
                  piece.turn = Math.random() * 6 - 3;
                  piece.mag = 8;
                  piece.onEnterFrame = function()
                  {
                     this._x += Math.random() * this.mag - this.mag / 2;
                     if(this.mag > 0)
                     {
                        this.mag -= 0.5;
                     }
                     this.wait++;
                     if(this.wait >= 4)
                     {
                        this._rotation += this.turn;
                        this.velY += 1.5;
                        this._y += this.velY;
                        if(this._y > char._y + 400)
                        {
                           delete this.onEnterFrame;
                           this._visible = false;
                        }
                     }
                  };
                  i++;
               }
            }
         };
      }
   };
   ropeDrop._visible = false;
   if(!char.avatar.checkEvent("droppedRope"))
   {
      dropCheck.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete this.onEnterFrame;
            char.avatar.completeEvent("droppedRope");
         }
      };
   }
   else
   {
      ropeDrop._visible = false;
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,16769649,15383296,"squint",10,1,1,"agentGirl","agent1",1,1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1700;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4444;
upLimit = 0;
downLimit = 1486;
roomName = "Pyramid 3";
roomNo = 127;
hasItems = false;
wall.setMask(wallMask);
btnPuzzle.onRollOver = _root.useArrow;
btnPuzzle.onRelease = function()
{
   _root.popup("nabootirubix.swf",true);
};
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
