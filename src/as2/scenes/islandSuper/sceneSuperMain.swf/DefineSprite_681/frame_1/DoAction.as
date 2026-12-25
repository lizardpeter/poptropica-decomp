function adPrep()
{
   for(i = 1; i <= 3; i++)
   {
      this["removeHit" + i].id = null;
      this["removeHit" + i]._visible = false;
   }
   bgVector.nextFrame();
   bitmapBackground();
}
function init()
{
   _root.checkNPCFriend(char15);
   for(b = 9; b <= 14; b++)
   {
      whichBoss = "beatBoss" + (b - 8);
      if(!char.avatar.checkEvent(whichBoss))
      {
         curPrisoner = this["char" + b];
         delete curPrisoner.onEnterFrame;
         this["loader" + b].unloadClip(curPrisoner);
      }
   }
   char8.avatar.gotoAndPlay("sit");
   if(char.avatar.checkEvent("beatBosses"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I gave the Island Medallion\nto our hero, Ned Noodlehead!";
      char2.talkyText = "I think this meteor\nis a nice decoration\nfor the prison.";
      char3.talkyText = "It's a good thing those\nvillains are back in prison!";
      char3.avatar.mouthFrame = 1;
      char3.avatar.setParts();
      char4.interaction = "phrase";
      char4.talkyText = "The meteor's radioactivity\nhas worn off, so it's\nno longer a threat.";
      char5.talkyText = "Great work!";
      char6.talkyText = "Thanks, You're a real hero!";
      char7.talkyText = "Looks like the\nisland is safe again!";
      char8.talkyText = "Well done, kid.\nNot bad at all.";
      meteorGlow._visible = false;
   }
   else if(char.avatar.checkItem(53))
   {
      if(char.avatar.checkEvent("haveSuperPower"))
      {
         char8.talkyText = "Remember, with great power\ncomes great responsibility.";
      }
      else if(_root.checkBossesBeat() >= 5)
      {
         char8.talkyText = "I'm impressed at what you've\naccomplished. I think you've\ngot what it takes, kid.";
         char8.sayFunction = function()
         {
            char8.sayFunction = function()
            {
               char8.talkyText = "There's just one more thing\nyou need. You'll find\nit in the phone booth.";
               char8.sayFunction = null;
            };
            _root.showSay(char8, "There's just one more thing\nyou need. You'll find\nit in the phone booth.");
         };
      }
      else
      {
         char8.interaction = "chat";
      }
      char5.talkyText = "You're clear to go.";
      char6.talkyText = "Oh good, a new super hero!\nThat last one is just sitting\nup on the Daily Paper Building!";
      if(char.avatar.checkItem(50) && char.avatar.checkItem(51))
      {
         clearCheckPos();
      }
      else
      {
         char7.talkyText = "The prison warden and the\nscientist have some things\nfor you over at the prison.";
         char7.targetFunction = function()
         {
            _root.takeClick._visible = false;
         };
         createEmptyMovieClip("checkPos", this.getNextHighestDepth());
         checkPos.onEnterFrame = function()
         {
            if(char._x > char7._x)
            {
               _root.takeClick._visible = true;
               char7.onPress();
            }
         };
      }
   }
   else
   {
      char5.targetFunction = function()
      {
         _root.takeClick._visible = false;
      };
      char7.targetFunction = function()
      {
         _root.takeClick._visible = false;
      };
      createEmptyMovieClip("checkPos", this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x < char5._x || char._x > char7._x)
         {
            _root.takeClick._visible = true;
            if(char._x < char5._x)
            {
               char5.onPress();
            }
            else
            {
               char7.onPress();
            }
         }
      };
   }
   if(!char.avatar.checkItem(51))
   {
      char4.chatFunction3 = function()
      {
         char4.sayFunction = function()
         {
            char4.a3 = "Those handcuffs will remove\nany villain's super power.";
            char.avatar.getItem(51);
            _root.pickedItem = 51;
            _root.popup("getcard.swf");
            char4.sayFunction = null;
            if(char.avatar.checkItem(50))
            {
               clearCheckPos();
            }
         };
         char4.chatFunction3 = null;
      };
   }
   else
   {
      char4.a3 = "Those handcuffs will remove\nany villain's super power.";
   }
   if(!char.avatar.checkItem(50))
   {
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.a3 = "The rest is up\nto you. Good luck.";
            char.avatar.getItem(50);
            _root.pickedItem = 50;
            _root.popup("getcard.swf");
            char1.sayFunction = null;
            if(char.avatar.checkItem(51))
            {
               clearCheckPos();
            }
         };
         char1.chatFunction3 = null;
      };
   }
   else
   {
      char1.a3 = "The rest is up\nto you. Good luck.";
   }
   if(_root.checkBossesBeat() >= 5 && !char.avatar.checkEvent("haveSuperPower"))
   {
      phone.neg = 1;
      phone.wait = 0;
      phone.startY = phone._y;
      phone.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 50)
         {
            this.wait = 0;
            this._rotation = 0;
            this._y = this.startY;
         }
         else if(this.wait > 20)
         {
            this.neg *= -1;
            this._rotation = this.neg * 7;
            this._y = this.startY + this.neg * 1;
         }
         else if(this.wait == 20)
         {
            _root.showSound("ring", this._x + 5, this._y - 30);
         }
      };
      phone.onRollOver = _root.useArrow;
      phone.onRelease = function()
      {
         delete this.onRollOver;
         delete this.onRelease;
         delete this.onEnterFrame;
         this._rotation = 0;
         this._y = this.startY;
         _root.takeClick._visible = true;
         char8.talkyText = "Remember, with great power\ncomes great responsibility.";
         char8.sayFunction = null;
         char.avatar.completeEvent("haveSuperPower");
         char.glow.strength = 0;
         char.glow.color = 16776960;
         char.glow.inner = false;
         char.glow.blurX = char.glow.blurY = 8;
         char.avatar.head.mouth.gotoAndPlay("ooh");
         char.avatar.head.eyes.gotoAndStop("open");
         powerWait = 0;
         powerCount = 5000;
         phoneFade.onEnterFrame = function()
         {
            if(char.glow.strength < 2)
            {
               this._alpha += 5;
               char.glow.strength += 0.02;
               char.filters = char.filtersArray;
               powerWait++;
               if(powerWait > 10 && powerCount < 5005)
               {
                  powerWait = 0;
                  powerCount++;
                  powerC = powerCircle.duplicateMovieClip("powerC" + powerCount, powerCount);
                  powerC._x = char._x;
                  powerC._y = char._y - 50;
                  powerC._xscale = powerC._yscale = 1000;
                  powerC.onEnterFrame = function()
                  {
                     this._xscale = this._yscale -= 20;
                     if(this._xscale < 0)
                     {
                        this.removeMovieClip();
                     }
                  };
               }
            }
            else
            {
               char.airControl = false;
               char.action("celebrate");
               this.onEnterFrame = function()
               {
                  if(this._alpha > 0)
                  {
                     this._alpha -= 10;
                     char.glow.strength -= 0.05;
                     char.filters = char.filtersArray;
                  }
                  else
                  {
                     this._alpha = 0;
                     char.filters = null;
                     _root.takeClick._visible = false;
                     delete this.onEnterFrame;
                     _root.navBar.btnSuperPower._visible = true;
                     _root.navBar.btnSuperPower.superGlow._visible = true;
                     char.soaring = true;
                     char.avatar.FunBrain_so.data.soaring = true;
                  }
               };
            }
         };
      };
   }
}
function init2()
{
   if(char.avatar.FunBrain_so.data.beatBoss != undefined && char.avatar.FunBrain_so.data.beatBoss != null)
   {
      prisonerNum = char.avatar.FunBrain_so.data.beatBoss + 8;
      prisoner = this["char" + prisonerNum];
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan", getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 100)
         {
            _root.takeClick._visible = false;
            delete this.onEnterFrame;
            wardenTalk();
         }
         else if(panWait > 80)
         {
            panChar = char;
         }
         else if(panWait > 20 && !posedBoss)
         {
            posedBoss = true;
            prisoner.action("cry");
         }
         else if(panWait > 0)
         {
            panChar = prisoner;
         }
      };
   }
}
function wardenTalk()
{
   if(char.avatar.checkEvent("beatBosses"))
   {
      _root.takeClick._visible = true;
      char1.talkyText = "The villains are all\nback behind bars,\nthanks to Ned Noodlehead\n...oh, and you.";
      char1.sayFunction = function()
      {
         _root.showSay(char1, "I gave the Island Medallion\nto our hero, Ned Noodlehead!");
         char1.sayFunction = function()
         {
            _root.takeClick._visible = false;
            char1.talkyText = "I gave the Island Medallion\nto our hero, Ned Noodlehead!";
            char1.sayFunction = null;
         };
      };
   }
   else
   {
      switch(char.avatar.FunBrain_so.data.beatBoss)
      {
         case 1:
            char1.talkyText = "Thanks for your help! That\nCopy Cat was a real trickster.";
            break;
         case 2:
            char1.talkyText = "Looks like Speeding Spike\nwasn't fast enough\nto outrun you!";
            break;
         case 3:
            char1.talkyText = "Sir Rebral won't be\nplaying any more of\nhis mind games now!";
            break;
         case 4:
            char1.talkyText = "Thanks to you, the\nRatman is caged again!";
            break;
         case 5:
            char1.talkyText = "Excellent work! Now\nCrusher's back in his\nold stomping grounds.";
            break;
         case 6:
            char1.talkyText = "Betty Jetty has finally been\ngrounded, thanks to you!";
            break;
      }
   }
   char1.interaction = "phrase";
   char.avatar.FunBrain_so.data.beatBoss = null;
   _root.responding = false;
   char.targetHor = true;
   char.targetVer = true;
   char.tracking = true;
   useTargetControl = true;
   char.targetPlayer = char1;
   char1.targeted = true;
}
function clearCheckPos()
{
   char7.sayFunction = null;
   char7.talkyText = "Be careful out there!";
   checkPos.removeMovieClip();
}
function bitmapBackground()
{
   bgVector._visible = true;
   _root.makeBackground();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 10066329, "squint", "scuba", "mustache1", 1, 44, "warden", "policeman", 1, 1, 1, "policeman");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 4860951, "squint", 17, 1, "radioactive", "bald", "radioactive", 1, "radioactive", 1, 1, "radioactive");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, "specific", 16764057, 16551549, 3, "skullNavigator", "pPopGirl1", "pPopGirl3", "sponsorauntopal", "pPopGirl1", "pPopGirl3", 1, "pPopGirl1", "pPopGirl3", "pPopGirl3");
   char3.avatar.mouthFrame = "distressedMom";
   char3.avatar.eyesFrame = "open";
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 16769649, 15383296, "open", 10, 1, 8, 32, 7, 1, 1, 1, "labCoat", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 12025416, 4796957, "squint", 14, 1, 1, 35, "warden", "policeman", 1, 1, 1, "policeman");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char6.createNPC(100, 100, 0, 0, "specific", 0, null, 13274191, 5586989, "open", 19, 1, "policeman", 38, "policeman", "policeman", 1, 1, 1, "policeman");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 10971664, "open", "rat", "mustache2", "policeman", 44, "policeman", "policeman", 1, 1, 1, "policeman");
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 15658734, "squint", "fisherman", "bags", 1, 24, "hero1", "hero1", "hero1", 1, 1, "uBelt1");
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 0, null, 15395562, 0, "squint", "prisoner2", "beautymark", 1, "prisoner2", "prisoner1", 4, 1, 1, 1, 1);
   char9.avatar.nextFrame();
   char10.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 4835103, "squint", "prisoner4", "shadow1", 1, "prisoner6", "prisoner1", 1, 1, "moneybag", 1, 1);
   char10.avatar.nextFrame();
   char10._xscale *= -1;
   char11.createNPC(0, 0, 0, 0, "specific", 1, null, 15984849, 13469445, "squint", "prisoner1", "goatScar", "prisoner1", "prisoner1", "prisoner1", 1, 1, 1, 1, 1);
   char11.avatar.nextFrame();
   char12.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 8280105, "squint", "prisoner4", "handlebar", 1, "prisoner4", "prisoner1", 1, 1, 1, 1, 1);
   char12.avatar.nextFrame();
   char12._xscale *= -1;
   char13.createNPC(0, 0, 0, 0, "specific", 1, null, 12412992, 15383296, "squint", "prisoner3", "shadowScar", 1, "prisoner3", "prisoner1", 1, 1, 1, 1, 1);
   char13.avatar.nextFrame();
   char14.createNPC(0, 0, 0, 0, "specific", 0, null, 16769649, 16747718, "squint", "prisoner5", "bangs1", 1, "prisoner5", "prisoner1", 4, 1, 1, 1, 1);
   char14.avatar.nextFrame();
   char14._xscale *= -1;
   _root.blankNPC(char15);
   for(i = 9; i <= 14; i++)
   {
      curChar = this["char" + i];
      curChar.isMasked = true;
      curChar.interaction = "none";
      curChar.avatar.meanEyes();
      curChar.charScale = 90;
   }
   _root.nextFrame();
}
baseGround = 2200;
gravity = 1.5;
leftLimit = 0;
rightLimit = 6086;
upLimit = 0;
downLimit = 2000;
roomName = "Main Street";
roomNo = 90;
hasItems = false;
doorsOpen = false;
btnNews1.onRollOver = btnNews2.onRollOver = _root.useArrow;
btnNews1.onRelease = btnNews2.onRelease = function()
{
   _root.popup("superheadlines.swf", true);
};
doorLeft.onRollOver = doorRight.onRollOver = _root.useArrow;
doorLeft.onRelease = doorRight.onRelease = function()
{
   char.clickClipTarget(boothTarget);
};
boothTarget.targetFunction = function()
{
   if(!doorsOpen)
   {
      doorsOpen = true;
      doorLeft.onEnterFrame = doorRight.onEnterFrame = function()
      {
         this._xscale += (20 - this._xscale) / 8;
         if(this._xscale < 21)
         {
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      doorsOpen = false;
      doorLeft.onEnterFrame = doorRight.onEnterFrame = function()
      {
         this._xscale += (100 - this._xscale) / 8;
         if(this._xscale > 99)
         {
            this._xscale = 100;
            delete this.onEnterFrame;
         }
      };
   }
   if(_root.checkBossesBeat() < 5 && doorsOpen)
   {
      _root.manualSay(char, "I don't need to\nuse the phone.");
   }
};
bitmapBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 15;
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
