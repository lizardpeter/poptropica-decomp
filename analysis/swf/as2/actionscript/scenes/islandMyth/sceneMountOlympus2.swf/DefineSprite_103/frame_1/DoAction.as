function init()
{
   if(char.avatar.checkItem(1012))
   {
      char1._visible = false;
      overlay._visible = false;
      setOver();
   }
   else if(char.avatar.checkEvent("myth_beatZeus"))
   {
      char1._visible = false;
      overlay._visible = false;
      setWin();
      winning = true;
   }
   else
   {
      char2._visible = false;
      setGlows();
   }
}
function init2()
{
   if(winning)
   {
      _root.takeClick._visible = true;
      char2.onPress();
   }
}
function setOver()
{
   char2.interaction = "phrase";
   char2.talkyText = "Well done. You\nsaved Poptropica!";
}
function setWin()
{
   char2.interaction = "phrase";
   char2.talkyText = "Well done. You\nsaved Poptropica!";
   char2.sayFunction = function()
   {
      _root.manualSay(char,"What about Zeus?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char2,"He\'ll have to be satisfied\nwith ruling the Heavens of\nMythology Island for now.");
         char2.sayFunction = function()
         {
            _root.manualSay(char2,"Please take this\nreward as a token\nof my gratitude.");
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               setOver();
               _root.pickedItem = 1012;
               char.avatar.getItem(1012);
               _root.popup("congrats.swf");
               _root.takeClick._visible = false;
            };
         };
      };
   };
}
function setGlows()
{
   char1._visible = false;
   numGlows = 0;
   i = 1;
   while(i <= 4)
   {
      g = overlay["glow" + i];
      g._visible = false;
      g.onEnterFrame = checkPos;
      i++;
   }
   i = 5;
   while(i <= 6)
   {
      g = overlay["glow" + i];
      g.t = 0;
      g.onEnterFrame = pulse;
      i++;
   }
   overlay.glow7._visible = false;
}
function checkPos()
{
   this.dx = char._x - this._x;
   this.dy = char._y - 70 - this._y;
   this.r = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
   if(this.r < 100)
   {
      this._visible = true;
      this.t = 0;
      this._alpha = 0;
      this.onEnterFrame = pulse;
      checkGlows();
   }
}
function pulse()
{
   this.t += 0.1;
   this._alpha = 75 + 25 * Math.sin(this.t);
}
function checkGlows()
{
   numGlows++;
   if(numGlows >= 4)
   {
      _root.onMouseUp();
      showZeus();
   }
}
function showZeus()
{
   wait = 0;
   _root.takeClick._visible = true;
   char1._visible = true;
   char1.avatar.gotoAndStop(1304);
   char1.avatar.meanEyes();
   char1.by = char1._y;
   char1.t = 0;
   char1.electrify(13631407);
   char1.onEnterFrame = hover;
   if(char._x > char1._x)
   {
      char1._xscale *= -1;
   }
   onEnterFrame = function()
   {
      wait++;
      switch(wait)
      {
         case 50:
            panChar = char1;
            break;
         case 90:
            overlay.glow7._visible = true;
            break;
         case 120:
            delete onEnterFrame;
            zeusTalk();
         default:
            return;
      }
   };
}
function zeusTalk()
{
   if(char1._x < char._x)
   {
      char._xscale = char.charScale;
   }
   else
   {
      char._xscale = - char.charScale;
   }
   _root.manualSay(char1,"Foolish mortal! How dare\nyou trespass in my realm!?");
   char1.sayFunction = function()
   {
      _root.manualSay(char1,"Now you and my\ntreacherous brothers\nwill suffer my wrath!");
      char1.sayFunction = function()
      {
         panChar = char;
         _root.manualSay(char,"Not if I\ncan help it!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = 173;
            _root.giveTarget = char;
            _root.popup("givecard.swf");
            char.giveFunction = function()
            {
               char.avatar.hairFrame = "hades";
               char.avatar.loadPart("hair","hades");
               char.action("pop");
               _root.pickedItem = 174;
               _root.giveTarget = char;
               _root.popup("givecard.swf");
               char.giveFunction = function()
               {
                  char.avatar.itemFrame = "poseidon";
                  char.avatar.loadPart("item","poseidon");
                  char.action("pop");
                  becomeGod();
               };
            };
         };
      };
   };
}
function becomeGod()
{
   overlay.onEnterFrame = function()
   {
      if(this._alpha > 0)
      {
         this._alpha -= 5;
      }
      else
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
   char.action("salute");
   char.electrify(16777215);
   wait = 0;
   onEnterFrame = function()
   {
      if(char._yscale < 170)
      {
         char._xscale *= 1.05;
         char._yscale *= 1.05;
      }
      wait++;
      if(wait > 160)
      {
         delete onEnterFrame;
         _root.takeClick._visible = false;
         char.loadScene("MountOlympus3",char._x,char._y);
      }
      else if(wait <= 70)
      {
         if(wait > 50)
         {
            addPuff();
         }
         else if(wait == 40)
         {
            char.action("salute");
         }
      }
   };
}
function addPuff()
{
   puff = attachMovie("Puff","puff" + getNextHighestDepth(),getNextHighestDepth());
   puff._xscale = Math.random() * 40 + 80;
   puff._yscale = Math.random() * 40 + 80;
   puff.r = Math.random() * 100 + 20;
   puff.t = Math.random() * 6;
   puff._y = char._y - Math.random() * 40;
   puff._alpha = 0;
   puff.onEnterFrame = movePuff;
}
function movePuff()
{
   this.t += 0.2;
   this._x = char._x + this.r * Math.sin(this.t);
   this.tAlpha = 70 + 30 * Math.cos(this.t);
   this._alpha += (this.tAlpha - this._alpha) / 4;
}
function hover()
{
   this.t += 0.1;
   this._y = this.by + 5 * Math.sin(this.t);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16639670,16777215,"squint","shadyCop","zeus",1,"zeus","zeus","zeus","zeus","zeus","zeus","zeus");
   char1._xscale = char1._yscale = char1.charScale = 170;
   char1.avatar.nextFrame();
   char2.createNPC(0,0,0,0,"specific",0,null,15121533,0,"squint","athena","athena",1,"athena","athena","athena","athena","athena",1,"athena");
   char2._xscale = char2._yscale = char2.charScale = 130;
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1340;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mount Olympus 2";
roomNo = 286;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(2);
