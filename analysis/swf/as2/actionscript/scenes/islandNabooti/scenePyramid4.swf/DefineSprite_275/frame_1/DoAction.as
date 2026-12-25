function init()
{
   item75.id = null;
   if(char.avatar.checkItem(75) || char.avatar.checkItem(1007))
   {
      clearScene();
   }
   wallHit.id = null;
   lever0.onRollOver = _root.useArrow;
   lever0.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   lever0.targetFunction = function()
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
   i = 1;
   while(i <= 4)
   {
      lever = this["l" + i];
      lever.onRollOver = _root.useArrow;
      lever.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      lever.targetFunction = function()
      {
         filling = true;
         choiceArray.push(this);
         if(choiceArray[0] == l4 && choiceArray[1] == l2 && choiceArray[2] == l3 && choiceArray[3] == l1)
         {
            won = true;
            filling = false;
         }
         this.nextFrame();
         delete this.onRollOver;
         delete this.onRelease;
         _root.takeClick._visible = true;
         wall._y = 665;
         wallHit.id = "hit";
         pot = this._parent[this._name + "_pot"];
         if(pot._x < 1500)
         {
            panChar = spout1;
         }
         else
         {
            panChar = spout2;
         }
         pot.velY = 0;
         pot.onEnterFrame = function()
         {
            this.velY += 1;
            this._y += this.velY;
            if(this._y >= 600)
            {
               this._y = 600;
               this.wait = 0;
               this.onEnterFrame = function()
               {
                  this.wait++;
                  if(this.wait > 10)
                  {
                     delete this.onEnterFrame;
                     if(won)
                     {
                        panChar = mummyHit;
                        lid.startX = lid._x;
                        lid.onEnterFrame = function()
                        {
                           this._x -= 1;
                           if(this._x < this.startX - 100)
                           {
                              item75.id = "hit";
                              delete this.onEnterFrame;
                              panChar = char;
                              _root.takeClick._visible = false;
                           }
                        };
                     }
                     else
                     {
                        panChar = char;
                        _root.takeClick._visible = false;
                     }
                  }
               };
            }
         };
      };
      lever.onEnterFrame = function()
      {
         if(sandHit._y < this._y)
         {
            delete this.onRollOver;
            delete this.onRelease;
            delete this.onEnterFrame;
         }
      };
      i++;
   }
   posY = 0;
   step = 0.5;
   sand.startY = sand._y;
   sandHit.startY = sandHit._y;
   sand.onEnterFrame = function()
   {
      if(filling)
      {
         posY -= step;
         this._y = this.startY + posY;
         sandHit._y = sandHit.startY + posY;
         if(posY < -440)
         {
            step -= 0.05;
            if(step <= 0)
            {
               delete this.onEnterFrame;
               filling = false;
            }
         }
      }
   };
}
function clearScene()
{
   lid._x -= 100;
   i = 1;
   while(i <= 4)
   {
      lever = this["l" + i];
      lever._visible = false;
      pot = this["l" + i + "_pot"];
      pot._visible = false;
      i++;
   }
   item75._visible = false;
   item75.id = null;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,16769649,15383296,"squint",10,1,1,"agentGirl","agent1",1,1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1300;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2695;
upLimit = 0;
downLimit = 1090;
roomName = "Pyramid 4";
roomNo = 128;
hasItems = false;
spout2._xscale *= -1;
choiceArray = [];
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
