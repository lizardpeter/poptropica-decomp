function init()
{
   setOlive();
   if(char.avatar.checkItem(1012))
   {
      char1._visible = char2._visible = char3._visible = char4._visible = statue1._visible = statue2._visible = false;
   }
   else if(char.avatar.checkEvent("myth_lostItems"))
   {
      setAthenaStolen();
      statue1._visible = statue2._visible = false;
   }
   else if(char.avatar.checkItem(162) && char.avatar.checkItem(163) && char.avatar.checkItem(164) && char.avatar.checkItem(165) && char.avatar.checkItem(166))
   {
      setHaveItems();
      getClues = true;
   }
   else if(char.avatar.checkItem(APPLE_NUM))
   {
      setAteFruit();
      if(!char.avatar.checkEvent("myth_talkedToAthena"))
      {
         olive._visible = false;
         talkToAthena = true;
      }
   }
   else
   {
      setStart();
   }
   char4._visible = false;
   lightning._visible = false;
   i = 1;
   while(i <= 4)
   {
      this["item" + i]._visible = false;
      i++;
   }
}
function init2()
{
   if(talkToAthena)
   {
      transformAthena();
   }
   else if(getClues)
   {
      _root.takeClick._visible = true;
      char2.onPress();
   }
}
function setOlive()
{
   olive.onRollOver = _root.useArrow;
   olive.onRelease = function()
   {
      _root.athenaText = "Look to the olive trees if you need my help.";
      _root.popup("Myth/athena.swf",true,true);
   };
}
function growOlive()
{
   olive._xscale = olive._yscale = 0;
   olive._visible = true;
   olive.onEnterFrame = function()
   {
      if(this._xscale < 100)
      {
         this._xscale = this._yscale += 2;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function setStart()
{
   statue1.interaction = statue2.interaction = "phrase";
   statue1.talkyText = "I dare you to\npick an apple!";
   statue2.talkyText = "I double dare you\nto pick an apple!";
   char1.interaction = "phrase";
   char1.talkyText = "Things are not always\nwhat they seem to be.";
   char2._visible = false;
   char3.interaction = "phrase";
   char3.talkyText = "I wouldn\'t cross this\nbridge right now. The\nSphinx is in a foul mood!";
   createEmptyMovieClip("checkPos",getNextHighestDepth());
   checkPos.onEnterFrame = function()
   {
      if(char._x < char3._x)
      {
         char3.onPress();
      }
   };
   olive._visible = false;
}
function setAteFruit()
{
   statue1.interaction = statue2.interaction = "phrase";
   statue1.talkyText = "Uh oh, you shouldn\'t\nhave picked that apple!";
   statue2.talkyText = "We\'re just statues. Why\nwould you listen to us?";
   char1._visible = false;
   char2._visible = false;
   char3._visible = false;
}
function setHaveItems()
{
   statue1.interaction = statue2.interaction = "phrase";
   statue1.talkyText = "Did you complete\nyour quest yet?";
   statue2.talkyText = "Welcome back.";
   char2._xscale = char2._yscale = char2.charScale = 130;
   char2.interaction = "phrase";
   char2.talkyText = "I see you have\nthe five objects.";
   char2.sayFunction = function()
   {
      _root.manualSay(char2,"I have learned something about\nthem. They are dangerous!");
      char2.sayFunction = function()
      {
         _root.manualSay(char,"What do you mean?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            char2.talkyText = "Take a closer look\nat those clues...";
            char2.onPress();
            char2.sayFunction = function()
            {
               _root.takeClick._visible = false;
               _root.popup("Myth/scramble.swf",true);
            };
         };
      };
   };
   char1._visible = false;
   char3._visible = false;
}
function transformAthena()
{
   char1._visible = true;
   char2._visible = true;
   char2._alpha = 0;
   char1.targetHor = false;
   char1._x = char1.targetX = char2._x;
   char1._xscale = 100;
   char1.Static = true;
   char2.interaction = "chat";
   char2.q1 = "Who are you?";
   char2.a1 = "I am Athena. Be careful\ndealing with my father.\nHe isn\'t honest.";
   char2.q2 = "Can you help me?";
   char2.a2 = "Look to the olive trees\nif you need my help.";
   char2.q3 = "Thanks. Anything else\nI should know?";
   char2.a3 = "My brother Hercules\nmight help you, if\nyou can convince him.";
   char2.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = false;
      char.avatar.completeEvent("myth_talkedToAthena");
   };
   char2.askFunction2 = function()
   {
      delete this.askFunction2;
      growOlive();
   };
   panChar = char2;
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 100)
      {
         delete onEnterFrame;
         char2._alpha = 100;
         char1._visible = false;
         panChar = char;
         char2.onPress();
         char1.unElectrify();
         char2.unElectrify();
         char2.charScale = 130;
      }
      else if(wait > 40)
      {
         if(char2._alpha < 100)
         {
            char1._alpha -= 4;
            char2._alpha += 4;
         }
         if(char1._xscale < 130)
         {
            char1._xscale = char1._yscale += 2;
            char2._xscale = char2._yscale = char1._xscale;
         }
      }
      else if(wait == 35)
      {
         char1.electrify(16777215);
         char2.electrify(16777215);
         char1.action("salute");
         char2.action("salute");
      }
   };
}
function doGameWin()
{
   _root.popupBack.btnClose.onRelease();
   _root.takeClick._visible = true;
   _root.manualSay(char,"It says, \'\'Whoever wields the\nfive sacred objects will\nrule all of Poptropica!\'\'");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      showZeus();
   };
   delete char2.sayFunction;
}
function showZeus()
{
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      switch(wait)
      {
         case 10:
            lightning._visible = true;
            break;
         case 15:
            lightning._visible = false;
            break;
         case 20:
            lightning.bolts._xscale *= -1;
            lightning._visible = true;
            char4._visible = true;
            char4.action("laugh");
            break;
         case 22:
            lightning._visible = false;
            break;
         case 24:
            lightning._visible = true;
            break;
         case 26:
            delete onEnterFrame;
            lightning.nextFrame();
            lightning._alpha = 75;
            lightning.onEnterFrame = function()
            {
               this._alpha -= 1;
               if(this._alpha <= 0)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
                  char._xscale = char.charScale;
                  stealItems();
               }
            };
            char4.action("laugh");
            panChar = zeusPan;
         default:
            return;
      }
   };
}
function stealItems()
{
   char4.action("salute");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      switch(wait)
      {
         case 10:
            showItem(item1);
            break;
         case 20:
            showItem(item2);
            break;
         case 30:
            showItem(item3);
            break;
         case 40:
            showItem(item4);
            break;
         case 50:
            showItem(item5);
            delete onEnterFrame;
         default:
            return;
      }
   };
}
function showItem(clip)
{
   clip._xscale = clip._yscale = 0;
   clip._x = char._x;
   clip._y = char._y - 50;
   clip._visible = true;
   clip.vx = 0;
   clip.onEnterFrame = moveItem;
}
function moveItem()
{
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this.vx -= 1;
   this._x += this.vx;
   if(this._x <= char4._x)
   {
      delete this.onEnterFrame;
      this._visible = false;
      if(this == item5)
      {
         zeusTalk();
      }
   }
}
function zeusTalk()
{
   _root.manualSay(char4,"Thank you! Now\nI can control\nall of Poptropica!");
   char4.sayFunction = function()
   {
      _root.manualSay(char,"What about my immortality?");
      char.sayFunction = function()
      {
         _root.manualSay(char4,"Foolish mortal!\nI was just using you.");
         char4.sayFunction = function()
         {
            _root.manualSay(char,"Give them back!!!");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char4,"Not a chance! By midnight\nall of Poptropica will\nbe under my control!");
               char4.sayFunction = function()
               {
                  hideZeus();
               };
            };
         };
      };
   };
}
function hideZeus()
{
   char4.action("laugh");
   lightning.prevFrame();
   lightning._alpha = 100;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      switch(wait)
      {
         case 10:
            lightning._visible = true;
            break;
         case 15:
            lightning._visible = false;
            break;
         case 20:
            lightning.bolts._xscale *= -1;
            lightning._visible = true;
            char4._visible = false;
            break;
         case 22:
            lightning._visible = false;
            break;
         case 24:
            lightning._visible = true;
            break;
         case 26:
            delete onEnterFrame;
            lightning.nextFrame();
            lightning._alpha = 75;
            lightning.onEnterFrame = function()
            {
               this._alpha -= 1;
               if(this._alpha <= 0)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
                  char.avatar.completeEvent("myth_lostItems");
                  _root.takeClick._visible = false;
                  setAthenaStolen();
                  char2.onPress();
                  panChar = char;
               }
            };
         default:
            return;
      }
   };
}
function setAthenaStolen()
{
   char2._xscale = char2._yscale = char2.charScale = 130;
   char2.interaction = "chat";
   char2.q1 = "This is not good.";
   char2.a1 = "Only the power of\nPoseidon and Hades\ncan stop my father.";
   char2.q2 = "What do I do?";
   char2.a2 = "Hercules can help\nyou reach them.";
   char2.q3 = "But he won\'t help!";
   char2.a3 = "Ask him again.\nYou must hurry!";
   char1._visible = false;
   char3._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,15121533,13421772,"squint","athena","wrinkles","athenaOld",1,"athenaOld","athena","athenaOld",1,"athenaOld","athenaOld");
   char1.avatar.nextFrame();
   char2.createNPC(0,0,0,0,"specific",0,null,15121533,0,"squint","athena","athena",1,"athena","athena","athena","athena","athena",1,"athena");
   char2.avatar.nextFrame();
   char3.createNPC(0,0,0,0,"specific",1,null,16239983,3379118,"open","astroGuard1","satyr",1,"satyr","bare","satyr","satyr","satyr",1,1);
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0,0,0,0,"specific",1,null,16639670,16777215,"squint","shadyCop","zeus",1,"zeus","zeus","zeus","zeus","zeus","zeus","zeus");
   char4.avatar.nextFrame();
   char4._xscale = char4._yscale = char4.charScale = 170;
   char4._xscale *= -1;
   statue1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1318;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Tree Bottom";
roomNo = 271;
hasItems = false;
APPLE_NUM = 160;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
