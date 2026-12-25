function init()
{
   _root.checkNPCFriend(char7);
   heliHit.id = null;
   heliHit2.id = null;
   motelRoom._visible = false;
   setDoors();
   if(char.avatar.checkEvent("rtv_wonIsland"))
   {
      setHelicopter();
      setWon();
   }
   else if(char.avatar.checkEvent("rtv_lostIsland"))
   {
      setHelicopter();
      setRejected();
   }
   else if(char.avatar.checkEvent("rtv_mailedApplication"))
   {
      setHelicopter();
      setAccepted();
   }
   else
   {
      setStart();
      setMailbox();
   }
   if(char.avatar.checkEvent("rtv_orderedPizza") && !char.avatar.checkEvent("rtv_tookPizza"))
   {
      setPizzaGirl();
   }
   else
   {
      char5._visible = false;
   }
   if(char.avatar.checkItem(151) || char.avatar.checkEvent("rtv_usedStamp"))
   {
      openMotelRoom();
   }
}
function init2()
{
   if(char.avatar.FunBrain_so.data.rtv_mailingApplication)
   {
      char.avatar.FunBrain_so.data.rtv_mailingApplication = false;
      showTextCut();
   }
}
function showTextCut()
{
   _root.takeClick._visible = true;
   char._visible = false;
   textCut._visible = true;
   textCut._alpha = 150;
   textCut.onEnterFrame = function()
   {
      this._alpha -= 1;
      if(this._alpha < 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
         helicopterIntro();
      }
   };
}
function helicopterIntro()
{
   wait = 0;
   char._visible = true;
   char._x = -50;
   char.clickTarget(200, 1092);
   useTargetControl = true;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 315)
      {
         delete onEnterFrame;
         _root.takeClick._visible = false;
         _root.manualSay(char, "I made it!!!\nI'm on the show!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            char.action("celebrate");
         };
      }
      else if(wait == 300)
      {
         panChar = char;
      }
      else if(wait == 180)
      {
         panChar = helicopter;
      }
      else if(wait == 90)
      {
         _root.manualSay(char, "I don't believe it!!!");
      }
      else if(wait == 60)
      {
         char.action("score");
      }
   };
}
function setHelicopter()
{
   helicopter._visible = true;
   heliHit.id = "hit";
   heliHit2.id = "hit";
   heliHit2.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         char._xscale *= -1;
         char._x += (this._x - char._x) / 4;
         if(char.charState == "stand")
         {
            char.action("grief");
         }
      }
   };
   heliExit._visible = true;
   helicopter.t = 0;
   helicopter.onEnterFrame = function()
   {
      this.t += 1;
      this.blade._rotation = 1 * Math.sin(this.t);
      this.backBlade._rotation += 23;
   };
   heliExit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   heliExit.targetFunction = function()
   {
      _root.takeClick._visible = true;
      heliHit.vy = 0;
      char._x = heliHit._x;
      char._y = heliHit._y;
      heliHit.onEnterFrame = function()
      {
         if(this.vy > -10)
         {
            this.vy -= 0.1;
         }
         this._y += this.vy;
         this._rotation = this.vy;
         helicopter._y = this._y;
         helicopter._rotation = this._rotation;
         if(this._y < -600)
         {
            delete this.onEnterFrame;
            char.exitRoom(heliExit);
         }
      };
   };
}
function setAccepted()
{
   char1.interaction = "phrase";
   char1.talkyText = "Wow! You're going\nto be on TV!";
   char2.interaction = "phrase";
   char2.talkyText = "You'll be famous!";
   char3.interaction = "phrase";
   char3.talkyText = "You made it on the\nshow! I'm so jealous!";
   char4.interaction = "phrase";
   char4.talkyText = "I can't believe it!\nIt's the Reality TV\nIsland helicopter!";
   char6.interaction = "phrase";
   char6.talkyText = "Congratulations! You've been selected\nas a contestant on Reality TV Island!\nPlease step into the helicopter.";
}
function setRejected()
{
   char1.interaction = "phrase";
   char1.talkyText = "I saw you on TV!";
   char2.interaction = "phrase";
   char2.talkyText = "You're famous! Too bad\nyou didn't win, though.";
   char3.interaction = "phrase";
   char3.talkyText = "You made it on the\nshow! I'm so jealous!";
   char4.interaction = "phrase";
   char4.talkyText = "You're, like... as famous\nas Bucky Lucas!";
   char6.interaction = "phrase";
   char6.talkyText = "You were voted off the island,\nbut you're invited to come\nback for another season!";
}
function setWon()
{
   for(i = 1; i <= 3; i++)
   {
      curChar = this["char" + i];
      curChar._x = curChar.targetX = roofHit._x + Math.random() * 300 - 100;
      curChar.ground = curChar._y = curChar.targetY = roofHit._y;
      curChar.maxLeft = curChar._x - 200;
      curChar.maxRight = curChar._x + 200;
      curChar.maxUp = curChar._y;
      curChar.maxDown = curChar._y;
   }
   char1.interaction = "phrase";
   char1.talkyText = "You're a superstar!";
   char2.interaction = "phrase";
   char2.talkyText = "Just talking to you\nmakes me famous!";
   char3.interaction = "phrase";
   char3.talkyText = "I'd give anything to be you!";
   char4.interaction = "phrase";
   char4.talkyText = "You're more famous\nthan Bucky Lucas!!!";
   char6.interaction = "phrase";
   char6.talkyText = "Congratulations and welcome home!\nWe'd love to have you back for\nanother season when you're up to it!";
   if(!char.avatar.checkItem(1011))
   {
      char._x = 733;
      char._y = 400;
      _root.camera._x = -400;
      init2 = function()
      {
         _root.takeClick._visible = true;
         char6.onPress();
         char6.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            char.avatar.getItem(1011);
            _root.pickedItem = 1011;
            _root.popup("congrats.swf");
         };
      };
   }
}
function setMailbox()
{
   mailbox.onRollOver = _root.useArrow;
   mailbox.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   mailbox.targetFunction = function()
   {
      char._xscale = -char.charScale;
      if(char.avatar.checkEvent("rtv_sawAddress") && char.avatar.checkEvent("rtv_usedStamp"))
      {
         _root.takeClick._visible = true;
         _root.manualSay(char, "Well, it's worth a shot!");
         char.avatar.completeEvent("rtv_mailedApplication");
         char.avatar.deleteItem(153);
         _root.giveTarget = char;
         _root.pickedItem = 153;
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.popup("givecard.swf");
         };
         char.giveFunction = function()
         {
            char.avatar.FunBrain_so.data.rtv_mailingApplication = true;
            char.loadScene("RealityMain", -50, 1092);
         };
      }
      else if(char.avatar.checkEvent("rtv_usedStamp"))
      {
         _root.manualSay(char, "I still don't know\nwhere to send this\napplication to.");
      }
      else if(char.avatar.checkEvent("rtv_sawAddress") && char.avatar.checkItem(153))
      {
         _root.manualSay(char, "The application needs\na postage stamp.");
      }
      else if(char.avatar.checkItem(153))
      {
         _root.manualSay(char, "The application needs\na postage stamp and\na mailing address.");
      }
      else
      {
         _root.manualSay(char, "I don't have anything to mail.");
      }
   };
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "Tomorrow's the first episode of the\nnew season of Reality Island!\nWhere are you gonna watch it?";
   char2.interaction = "phrase";
   char2.talkyText = "You're a nobody unless\nyou've been on TV!";
   char3.interaction = "phrase";
   char3.talkyText = "I wish I could get on\nthe Reality TV Show and\nwin the grand prize!";
   char4.interaction = "phrase";
   char4.talkyText = "I heard a famous person\nstayed here once, but\nI don't know which room!";
   char6._visible = false;
}
function setDoors()
{
   for(i = 1; i <= 5; i++)
   {
      door = this["door" + i];
      door.onRollOver = _root.useArrow;
      door.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      door.knockFunction = function()
      {
         _root.manualSay(char, "Anybody home?");
      };
      if(i == 1)
      {
         door.knockFunction = function()
         {
            if(char.avatar.checkEvent("rtv_tookPizza"))
            {
               _root.takeClick._visible = true;
               _root.manualSay(char, "Pizza!");
               char.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  delete this.sayFunction;
                  openMotelRoom();
               };
            }
            else
            {
               _root.manualSay(char, "Anybody home?");
            }
         };
      }
      door.targetFunction = function()
      {
         char._xscale = -char.charScale;
         char.action("knock");
         knockFunction = this.knockFunction;
      };
   }
}
function openMotelRoom()
{
   door1._visible = false;
   motelRoom._visible = true;
   motelDoor.onEnterFrame = function()
   {
      if(this._xscale > 70)
      {
         this._xscale += (68 - this._xscale) / 4;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function setPizzaGirl()
{
   char5.interaction = "phrase";
   char5.talkyText = "I'm supposed to deliver\nthis pizza, but I\nforgot the room number!";
   char5.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
      char5.Static = true;
   };
   char5.sayFunction = function()
   {
      _root.manualSay(char, "Want me to take care\nof that for you?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char5, "Sure! I want to get home\nand watch TV, anyway.");
         char5.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            char5.avatar.itemFrame = 1;
            char5.avatar.loadPart("item", 1);
            char5.targetX = -100;
            char.avatar.FunBrain_so.data.rtv_savedItemFrame = char.avatar.itemFrame;
            char.avatar.itemFrame = "papaPetes";
            char.avatar.loadPart("item", "papaPetes");
            char.avatar.savePartsToSO();
            char.avatar.completeEvent("rtv_tookPizza");
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 9531728, 4470824, "squint", 5, 1, 1, 6, "realityBoy", "counterRes1", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, null, 13806194, 0, "squint", 18, "bangs4", 1, "girlHair6", "realityGirl", 1, 1, 1, 1, "realityGirl");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 14193168, 2263039, 3, "teethgrin1", 1, 1, "hades", "lands_builder", "biker", "blueknight", "pSwish01", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 16106580, "open", 1, "bangs2", "curator", "girlHair1", "buckyFan", "buckyFan", 1, 1, "camera", 1);
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 0, null, 13806194, 4470824, "open", 19, 1, "papaPetes", 1, "papaPetes", "pBallerina2", 1, "papaPetes", 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 15449470, 10066329, "squint", 15, 1, "SS", 34, "SS", "SS", 1, 1, 1, 1);
   char6.avatar.nextFrame();
   _root.blankNPC(char7);
   _root.nextFrame();
}
baseGround = 1092;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 240;
hasItems = false;
textCut._visible = false;
helicopter._visible = false;
heliHit.id = null;
heliHit2.id = null;
heliExit._visible = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(7);
