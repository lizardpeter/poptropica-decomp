function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket", getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   setPlatforms();
   setPullChain();
   if(char.avatar.checkEvent("steam_spinlockDone"))
   {
      closetDoors.play();
   }
   else
   {
      setPainting();
   }
   setWindows();
}
function init2()
{
   if(!char.avatar.checkEvent("steam_sprocketTalks") && char.avatar.checkEvent("steam_sprocketFollows"))
   {
      setGame();
   }
}
function initSprocket()
{
}
function setPainting()
{
   closetExit._visible = false;
   paintingHit.onRollOver = _root.useArrow;
   paintingHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   paintingHit.targetFunction = function()
   {
      _root.manualSay(sprocket, "My programming recalls\nsomething. I've seen that\nphoto somewhere else.");
   };
   lockHit.onRollOver = _root.useArrow;
   lockHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   lockHit.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.popup("SteamWorks/SpinLock.swf", true, true);
   };
}
function winLock()
{
   char.avatar.completeEvent("steam_spinlockDone");
   delete lockHit.onRollOver;
   delete lockHit.onRelease;
   closetExit._visible = true;
   closetDoors.play();
   _root.takeClick._visible = true;
   _root.manualSay(char, "Whoa, it's a\nsecret passage!");
   panChar = closetDoors;
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      panChar = char;
   };
   _root.popupClose.btnClose.onRelease();
}
function loseLock()
{
   _root.manualSay(char, "Nothing happened.\nI guess I entered the\nwrong combination.");
   _root.popupClose.btnClose.onRelease();
}
function setPlatforms()
{
   platform1.hit = platformHit1;
   platform2.hit = platformHit2;
   for(i = 1; i <= 2; i++)
   {
      p = this["platform" + i];
      p.t = i * 2;
      p.by = p._y;
      p.onEnterFrame = movePlatform;
   }
}
function movePlatform()
{
   this.t += 0.03;
   this._y = this.hit._y = this.by + 120 * Math.sin(this.t);
}
function setPullChain()
{
   windHit.id = null;
   pullChain.onRollOver = _root.useArrow;
   pullChain.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pullChain.targetFunction = function()
   {
      windHit.id = "hit";
      exitHit.id = "hit";
      char.vSpeed = -10;
      char.airControl = false;
      char.speed = 0;
      delete this.onRollOver;
      delete this.onRelease;
      this.by = this._y + 30;
      this.onEnterFrame = function()
      {
         this._y += 5;
         if(this._y > this.by)
         {
            delete this.onEnterFrame;
         }
      };
   };
}
function setWindows()
{
   for(i = 1; i <= 3; i++)
   {
      window = this["window" + i];
      window.door.closedY = window.door._y;
      window.door.openY = window.door._y - 130;
      window.glass.gotoAndStop(i);
      openWindow(window);
      window.hit.onRollOver = _root.useArrow;
      window.hit.onRelease = function()
      {
         char.clickClipTarget(this._parent);
      };
      window.targetFunction = function()
      {
         if(this.opened)
         {
            closeWindow(this);
         }
         else
         {
            openWindow(this);
         }
      };
   }
}
function setGame()
{
   _root.takeClick._visible = true;
   playingGame = true;
   gameTarget.bx = gameTarget._x;
   gameTarget.by = gameTarget._y;
   gameTarget.onEnterFrame = function()
   {
      if(sprocket.isRobot)
      {
         gameTarget.wait = 0;
         sprocket.targetClip = gameTarget;
         sprocket.targetOffset = -5;
         sprocket.changeFace(4);
         this.onEnterFrame = runGame;
      }
   };
   stopQuit.onEnterFrame = function()
   {
      if(char._x > this._x + 20)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
         char.mouseFollow = false;
      }
   };
   stopQuit.targetFunction = function()
   {
      _root.manualSay(char, "That robot needs my help!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
   };
}
function runGame()
{
   this.wait++;
   if(this.wait == 40)
   {
      _root.manualSay(char, "Yikes!!! Something's got\na hold of him!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
   }
   if(Math.random() * 20 < 1)
   {
      this._x = this.bx + Math.random() * 300 - 150;
      this._y = this.by - Math.random() * 100;
   }
   if(this._y < this.by)
   {
      this._y += 5;
   }
   drawVines();
}
function drawVines()
{
   fg.clear();
   for(v = 1; v <= 3; v++)
   {
      w = this["window" + v];
      if(!w.isClosed)
      {
         fg.lineStyle(12, 3031337);
         fg.moveTo(w._x, w._y - 175);
         fg.lineTo(sprocket._x + (v - 1) * 10, sprocket._y - 80);
         fg.lineStyle(9, 4612926);
         fg.moveTo(w._x, w._y - 175);
         fg.lineTo(sprocket._x + (v - 1) * 10, sprocket._y - 80);
      }
   }
}
function openWindow(clip)
{
   clip.opened = true;
   clip.door.onEnterFrame = function()
   {
      this._y -= 10;
      if(this._Y < this.openY)
      {
         delete this.onEnterFrame;
         this._y = this.openY;
      }
   };
}
function closeWindow(clip)
{
   if(!clip.isClosed && playingGame)
   {
      _root.showSound("whack", clip._x, clip._y - 175);
      clip.isClosed = true;
   }
   clip.opened = false;
   clip.door.onEnterFrame = function()
   {
      this._y += 10;
      if(this._Y > this.closedY)
      {
         delete this.onEnterFrame;
         this._y = this.closedY;
      }
   };
   checkWin();
}
function checkWin()
{
   if(!won && window1.isClosed && window2.isClosed && window3.isClosed)
   {
      won = true;
      doWin();
   }
}
function doWin()
{
   fg.clear();
   delete stopQuit.onEnterFrame;
   _root.takeClick._visible = true;
   gameTarget._y = window1._y;
   gameTarget._x = window1._x;
   sprocket.targetOffset = -100;
   sprocket.changeFace(2);
   gameTarget.wait = 0;
   gameTarget.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 40)
      {
         delete this.onEnterFrame;
         sprocket.interaction = "phrase";
         sprocket.talkyText = "Thank you!!";
         sprocket.onPress();
         sprocket.sayFunction = function()
         {
            delete this.sayFunction;
            setSprocketChat();
            this.onPress();
            _root.takeClick._visible = false;
            char.avatar.completeEvent("steam_sprocketTalks");
            stopPlayerFromLeaving();
         };
      }
   };
}
function setSprocketChat()
{
   sprocket.interaction = "chat";
   sprocket.q1 = "Whoa! You can\ntalk? Who are you?";
   sprocket.a1 = "Sprocket! Sidekick-Bot,\nmodel 9883. Friend to Zack.";
   sprocket.q2 = "Who's Zack and where is he?\nNo, no - where is everybody!?";
   sprocket.a2 = "Zack is my best friend. I do not\nknow where he is - he disappeared\nalong with everyone else.";
   sprocket.q3 = "Where did you\nlast see him?";
   sprocket.a3 = "He was reconstructing an old Mech.\nIt was his hobby. Please find him.\nMy gears will spin with happiness!";
   sprocket.askFunction2 = function()
   {
      sprocket.changeFace(1);
   };
   sprocket.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   sprocket.chatFunction3 = function()
   {
      this.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char, "What does Zack look like?");
         char.sayFunction = function()
         {
            sprocket.hologramCharacter(char1, char.dir);
            sprocket.hologramFunction = function()
            {
               _root.manualSay(char, "Wow! It's a\nhologram of Zack.");
               char.sayFunction = function()
               {
                  _root.manualSay(char, "OK Sprocket,\nI'm on the case!");
                  char.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.takeClick._visible = false;
                     sprocket.stopHologram(char1);
                     allowPlayerToLeave();
                     sprocket.targetClip = char;
                  };
               };
            };
         };
      };
   };
}
function stopPlayerFromLeaving()
{
   stopLeave.onEnterFrame = function()
   {
      if(char._x > this._x + 20)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
         char.mouseFollow = false;
      }
   };
   stopLeave.targetFunction = function()
   {
      _root.manualSay(char, "I should get more\ninformation from that\nrobot before I leave!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
   };
}
function allowPlayerToLeave()
{
   delete stopLeave.onEnterFrame;
}
function initChars()
{
   exitHit.id = null;
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15162414, "open", "steamZach", "freckles", 1, "steamZach1", "steamZach", "steamCaptain", 1, 1, 1, "steamZach");
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
baseGround = 1600;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Captains Tower";
roomNo = 329;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
