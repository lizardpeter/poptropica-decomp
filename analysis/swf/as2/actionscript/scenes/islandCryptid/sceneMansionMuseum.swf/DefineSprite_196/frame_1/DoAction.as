function setOverlay()
{
   createEmptyMovieClip("overlay",getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf",overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = - _root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = - _root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy,dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function init()
{
   setKiosks();
   if(char.avatar.checkItem(medallionNum))
   {
      setEnd();
   }
   else if(char.avatar.FunBrain_so.data.winningCryptidsIsland)
   {
      setWinning();
   }
   else if(char.avatar.checkEvent("cryptid_findBigfoot"))
   {
      setFindBigfoot();
   }
   else if(char.avatar.checkEvent("cryptid_givenMission"))
   {
      setGivenMission();
   }
   else if(char.avatar.checkEvent("cryptid_sawFilms"))
   {
      setIntroMonologue();
   }
   else
   {
      setStart();
   }
}
function init2()
{
   if(char.avatar.FunBrain_so.data.winningCryptidsIsland)
   {
      char.avatar.FunBrain_so.data.winningCryptidsIsland = false;
      _root.takeClick._visible = true;
      char._x = 880;
      char._y = 1154;
      char1.onPress();
   }
}
function setEnd()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank you for everything. Your\nname will go down in history!";
}
function setWinning()
{
   char1.interaction = "phrase";
   char1.talkyText = "Well done! I have the\nproof I want at last.";
   char1.sayFunction = function()
   {
      _root.manualSay(char,"What will happen\nto Bigfoot now?");
      char.sayFunction = function()
      {
         _root.manualSay(char1,"I would love to buy up the land\naround him to create a safe habitat.");
         char1.sayFunction = function()
         {
            _root.manualSay(char1,"But I\'m afraid I have spent most\nof my fortune searching for cryptids.\nThe million dollar reward is all I have.");
            char1.sayFunction = function()
            {
               _root.manualSay(char,"I don\'t need the million bucks.\nUse it to help Bigfoot instead.");
               char.sayFunction = function()
               {
                  _root.manualSay(char1,"What a generous\nperson you are!");
                  char1.sayFunction = function()
                  {
                     delete char1.sayFunction;
                     delete char.sayFunction;
                     setEnd();
                     char.avatar.getItem(medallionNum);
                     _root.pickedItem = medallionNum;
                     _root.popup("congrats.swf");
                     _root.takeClick._visible = false;
                  };
               };
            };
         };
      };
   };
}
function setFindBigfoot()
{
   char1.interaction = "phrase";
   char1.talkyText = "I just received report of a\nBigfoot sighting in the Pacific\nNorthwest! The location has been\nadded to the helicopter computer.";
}
function setGivenMission()
{
   char1._x = char1.targetX = 470;
   char1.interaction = "phrase";
   char1.talkyText = "If you find any evidence, please\nbring it back to this lab.";
}
function setIntroDialogue()
{
   char1.interaction = "chat";
   char1.q1 = "Is that why you\'re offering\na million dollar reward?";
   char1.a1 = "Yes, but so far none of the fortune\nhunters have succeeded. But I\nhave a good feeling about you.";
   char1.q2 = "What do you\nwant from me?";
   char1.a2 = "Will you hunt for the evidence\nI seek? I can offer you the\nuse of my private helicopter.";
   char1.q3 = "I\'ll do it!";
   char1.a3 = "Excellent! If you find\nany evidence, please bring\nit back to the lab. The\nhelicopter is outside.";
   char1.askFunction3 = function()
   {
      delete char1.askFunction3;
      char.avatar.completeEvent("cryptid_givenMission");
   };
}
function setIntroMonologue()
{
   char1.interaction = "phrase";
   char1.talkyText = "I have been fascinated with\nthe study of cryptids\nsince I was a child.";
   char1.targetFunction = function()
   {
      delete char1.targetFunction;
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      char1.talkyText = "The giant squid has given me hope.\nIf that creature exists, then perhaps\nother legendary beasts do too.";
      _root.manualSay(char1,char1.talkyText);
      char1.sayFunction = function()
      {
         delete char1.sayFunction;
         setIntroDialogue();
         _root.takeClick._visible = false;
         char1.onPress();
      };
   };
}
function finishFilms()
{
   char.avatar.completeEvent("cryptid_sawFilms");
   _root.takeClick._visible = true;
   setIntroMonologue();
   char1._visible = true;
   char1.clickTarget(1555,char1._y);
   char1.onPress();
}
function setKiosks()
{
   i = 1;
   while(i <= 5)
   {
      kiosk = this["kiosk" + i];
      kiosk.num = i;
      i++;
   }
   if(char.avatar.checkEvent("cryptid_usedShells"))
   {
      kiosk1.confirmed.nextFrame();
   }
   if(char.avatar.checkEvent("cryptid_usedPhoto3"))
   {
      kiosk2.confirmed.nextFrame();
   }
   if(char.avatar.checkEvent("cryptid_freedBigfoot"))
   {
      kiosk3.confirmed.nextFrame();
   }
   if(char.avatar.checkEvent("cryptid_usedTooth"))
   {
      kiosk4.confirmed.nextFrame();
   }
   kiosk5.confirmed.nextFrame();
}
function openFilm(clip)
{
   _root.CryptidFilmNum = clip.num;
   _root.popup("Cryptid/filmLoader.swf",true);
   clip.viewed = true;
   if(!char.avatar.checkEvent("cryptid_sawFilms"))
   {
      checkFilms();
   }
}
function checkFilms()
{
   finishingFilms = true;
   i = 1;
   while(i <= 5)
   {
      curKiosk = this["kiosk" + i];
      if(!curKiosk.viewed)
      {
         finishingFilms = false;
      }
      i++;
   }
   if(finishingFilms)
   {
      onEnterFrame = function()
      {
         if(!pausedGame)
         {
            delete onEnterFrame;
            finishFilms();
         }
      };
   }
}
function setStart()
{
   char1._visible = false;
   onEnterFrame = function()
   {
      if(char._x > 1600)
      {
         delete onEnterFrame;
         _root.onMouseUp();
         _root.manualSay(char,"Hmm, I don\'t see Mr. Mews anywhere.\nPerhaps I\'ll just check out all of\nthese stations while I\'m waiting.");
      }
   };
}
function showConfirmed(num)
{
   curKiosk = this["kiosk" + num];
   _root.takeClick._visible = true;
   if(num == 5)
   {
      curKiosk.wait = 90;
   }
   else
   {
      curKiosk.wait = 0;
      panChar = curKiosk;
   }
   curKiosk.onEnterFrame = function()
   {
      if(this.wait == 100)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = false;
         if(char.avatar.checkEvent("cryptid_usedShells") && char.avatar.checkEvent("cryptid_usedPhoto3") && char.avatar.checkEvent("cryptid_usedTooth") && char.avatar.checkEvent("cryptid_usedTrack"))
         {
            setFindBigfoot();
            _root.takeClick._visible = true;
            char1.onPress();
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
            };
            char.avatar.completeEvent("cryptid_findBigfoot");
         }
      }
      else if(this.wait == 80)
      {
         panChar = char;
      }
      else if(this.wait == 50)
      {
         this.confirmed.nextFrame();
      }
      this.wait++;
   };
}
function useShells()
{
   if(char._y < 700 || char._x > 1500)
   {
      _root.manualSay(char,"I should take this to the lab. I\nthink it\'s around here somewhere.");
      return undefined;
   }
   _root.takeClick._visible = true;
   char1.onPress();
   char1.interaction = "phrase";
   char1.talkyText = "These shells are unlike any\nI\'ve seen! Use the lab equipment\nto get a DNA identification.";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      _root.FunBrain_so.data.cryptidSampleState = 3;
      _root.useArrow();
      _root.popup("Cryptid/dnaGame.swf",true,false,true);
   };
}
function usePhoto()
{
   if(char.avatar.checkEvent("cryptid_usedPhoto3"))
   {
      _root.manualSay(char,"I\'ve already confirmed\nthat this is a photo of\nthe Loch Ness Monster.");
      return undefined;
   }
   if(char._y < 700 || char._x > 1500)
   {
      _root.manualSay(char,"I should take this to the lab. I\nthink it\'s around here somewhere.");
      return undefined;
   }
   _root.takeClick._visible = true;
   char1.onPress();
   if(char.avatar.checkEvent("cryptid_haveLochPhoto3"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Fantastic! That\'s the best photo\nof Nessie I\'ve ever seen! You\'ve\nconfirmed Nessie\'s existence!";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char.avatar.completeEvent("cryptid_usedPhoto3");
         showConfirmed(2);
      };
   }
   else if(char.avatar.checkEvent("cryptid_haveLochPhoto2"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Hmm, something seems fishy\nabout this photo. You should\ninvestigate further and\nsee what you can learn.";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "Ah, it looks like you\'ve\nbeen tricked. Those are just\ntruck tires, see?";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char,"Rats! I thought I had the\nevidence you needed.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char1,"Don\'t give up yet. It looks like\nthere\'s something else in that photo...\nbut we need a close-up for proof!");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
               char.avatar.completeEvent("cryptid_usedPhoto1");
            };
         };
      };
   }
}
function useFur()
{
   if(char._y < 700 || char._x > 1500)
   {
      _root.manualSay(char,"I should take this to the lab. I\nthink it\'s around here somewhere.");
      return undefined;
   }
   _root.takeClick._visible = true;
   char1.onPress();
   char1.interaction = "phrase";
   char1.talkyText = "Excellent, a fur sample!\nUse the lab equipment to\nget a DNA identification.";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      _root.FunBrain_so.data.cryptidSampleState = 2;
      _root.useArrow();
      _root.popup("Cryptid/dnaGame.swf",true,false,true);
   };
}
function useTooth()
{
   if(char._y < 700 || char._x > 1500)
   {
      _root.manualSay(char,"I should take this to the lab. I\nthink it\'s around here somewhere.");
      return undefined;
   }
   completeTooth();
}
function useTrack()
{
   if(char.avatar.checkEvent("cryptid_usedTrack"))
   {
      _root.manualSay(char,"Apparently this is just\na snowshoe print.");
      return undefined;
   }
   if(char._y < 700 || char._x > 1500)
   {
      _root.manualSay(char,"I should take this to the lab. I\nthink it\'s around here somewhere.");
      return undefined;
   }
   _root.takeClick._visible = true;
   char1.onPress();
   char1.interaction = "phrase";
   char1.talkyText = "It\'s just a snowshoe print. Hmm...\nIf the monks won\'t give you the\nYeti skull, then the Himalayas might\nnot be worth revisiting.";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      char.avatar.completeEvent("cryptid_usedTrack");
      showConfirmed(5);
   };
}
function closeLab()
{
   _root.manualSay(char1,"Make sure you follow the\ninstructions precisely. DNA\nsampling is tricky business!");
   _root.popupBack.btnClose.onRelease();
}
function winLab()
{
   switch(_root.FunBrain_so.data.cryptidSampleState)
   {
      case 1:
         completeTooth();
         break;
      case 2:
         completeFur();
         break;
      case 3:
         completeShells();
   }
   _root.popupBack.btnClose.onRelease();
}
function completeFur()
{
   char1.talkyText = "Ah, it\'s coyote fur. But don\'t\ngive up! You are close to\ngetting some real proof.\nI can feel it in my bones.";
   char1.onPress();
   char.avatar.completeEvent("cryptid_usedFur");
   char.avatar.deleteItem(furNum);
}
function completeTooth()
{
   char1.interaction = "phrase";
   char1.talkyText = "An actual Chupacabra tooth! The proof\ndoesn\'t get much better than that. I\nknew I had a good feeling about you.";
   char1.onPress();
   _root.takeClick._visible = true;
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      char.avatar.completeEvent("cryptid_usedTooth");
      char.avatar.deleteItem(toothNum);
      showConfirmed(4);
   };
}
function completeShells()
{
   char1.talkyText = "Incredible! Those shells are\nsolid proof of the existence\nof the Jersey Devil!";
   char1.onPress();
   _root.takeClick._visible = true;
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      char.avatar.completeEvent("cryptid_usedShells");
      char.avatar.deleteItem(shellsNum);
      showConfirmed(1);
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",16506827,13421772,"casual","haroldMews","haroldMews","haroldMews",1,"haroldMews","haroldMews",1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1158;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mews Mansion Museum";
roomNo = 364;
hasItems = false;
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
