function adPrep()
{
   adAreaHit1.id = null;
}
function init()
{
   _root.checkNPCFriend(char7);
   setStart();
   if(char.avatar.checkEvent("myth_lostHercules"))
   {
      hideLock();
      char5._visible = false;
      char2.talkyText = "Hercules is my hero!";
   }
   else if(char.avatar.checkEvent("myth_openedGate"))
   {
      hideLock();
      char5.interaction = "phrase";
      char5.talkyText = "After you...";
      char2.talkyText = "Hercules is my hero!";
   }
   else
   {
      setLock();
      char5._visible = false;
   }
   if(char.avatar.checkItem(1012))
   {
      setWin();
   }
}
function init2()
{
   if(char.avatar.FunBrain_so.data.transportingHercules)
   {
      char.avatar.FunBrain_so.data.transportingHercules = false;
      _root.takeClick._visible = true;
      setHercules();
   }
}
function setStart()
{
   char1.interaction = "phrase";
   char2.interaction = "phrase";
   char3.interaction = "phrase";
   char4.interaction = "phrase";
   char6.interaction = "phrase";
   char1.talkyText = "May the gods watch\nover you, stranger.";
   char2.talkyText = "Hercules is signing\nautographs today!";
   char3.talkyText = "Have you ever seen such\na fine looking goat?";
   char4.talkyText = "Clouds are forming.\nZeus must be\nin a bad mood.";
   char6.talkyText = "Wow! I can see Mount\nOlympus from here!";
}
function setWin()
{
   char2.talkyText = "You're my hero!";
   char3.talkyText = "Hey, aren't you the\none who defeated Zeus?";
   char4.talkyText = "Our hero has returned!";
   char6.talkyText = "I saw the entire battle\nfrom here. Awesome!";
}
function setLock()
{
   gateExit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   gateExit.targetFunction = function()
   {
      _root.manualSay(char, "It's locked, and that's\none hefty padlock!");
   };
}
function setHercules()
{
   char5._visible = true;
   char._xscale = -char.charScale;
   panChar = lock;
   _root.manualSay(char, "The gate is locked!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char5, "Locked to puny mortals\nlike you, maybe. But not\nto the mighty Hercules!");
      char5.sayFunction = function()
      {
         _root.manualSay(char5, "Watch and learn, grasshopper.");
         char5.sayFunction = function()
         {
            delete this.sayFunction;
            char5.action("attack");
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 10)
               {
                  delete onEnterFrame;
                  explodeLock();
                  hideLock();
                  char.avatar.completeEvent("myth_openedGate");
                  _root.takeClick._visible = false;
                  panChar = char;
               }
            };
         };
      };
   };
   char5.interaction = "phrase";
   char5.talkyText = "After you...";
}
function hideLock()
{
   gateExit.targetFunction = function()
   {
      char.exitRoom(this);
   };
   lock._visible = false;
}
function explodeLock()
{
   _root.showSound("boom", lock._x, lock._y - 80, 3);
   for(i = 1; i <= 10; i++)
   {
      piece = attachMovie("LockPiece", "piece" + getNextHighestDepth(), getNextHighestDepth());
      piece._x = lock._x + Math.random() * 20 - 10;
      piece._y = lock._y - 90 + Math.random() * 20;
      piece.vx = -Math.random() * 20;
      piece.vy = -Math.random() * 20 + 5;
      piece._xscale = piece._yscale = Math.random() * 50 + 75;
      piece._rotation = Math.random() * 360;
      piece.onEnterFrame = movePiece;
   }
}
function movePiece()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > baseGround)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 16703704, 16106580, "squint", "mythPes1", "mythPes6", 1, "mythPes6", "mythPes6", "mythPes6", 1, 1, 1, "mythPes6");
   char1.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15764267, "open", 1, "freckles", 1, "mythPes2", "mythPes2", "mythPes7", 1, 1, 1, "mythPes2");
   char6.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 15121533, 7489066, "squint", "leo", "zeus", 1, "mythPes3", "mythPes3", "mythPes7", 1, "shepherdStaff", "mythPes3", "mythPes3");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 16639670, 13421772, "squint", "fisherman", "fisherman2", 1, "mythPes5", "mythPes5", "mythPes5", 1, 1, 1, "mythPes5");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 15121533, 4470824, "squint", "hercules", "hercules", 1, "hercules", "bare", 1, 1, 1, "hercules", "hercules");
   char5.avatar.nextFrame();
   char5.charScale = char5._xscale = char5._yscale = 130;
   char2.createNPC(200, 200, 0, 0, "specific", 0, null, 13806194, 0, "squint", 19, "beautyMark", 1, "mythPes4", "mythPes4", "mythPes4", 1, 1, 1, "mythPes4");
   char2.avatar.nextFrame();
   _root.blankNPC(char7);
   _root.nextFrame();
}
baseGround = 1110;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5550;
upLimit = 0;
downLimit = 1140;
roomName = "Main Street";
roomNo = 270;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
_root.makeForeground();
_root.loadSceneChars(7);
