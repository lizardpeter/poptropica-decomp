function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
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
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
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
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   nessiePlatform.id = null;
}
function init2()
{
}
function startNessie()
{
   _root.panMax = 10;
   _root.manualSay(char, "There's something\nin the water!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char, "I don't believe it!");
   };
   panChar = nessieTarget;
   nessie.t = 0;
   nessie.wait = 0;
   nessie.nessie.by = nessie.nessie._y;
   nessie.onEnterFrame = function()
   {
      bubble = this.attachMovie("Bubble", "bubble" + this.getNextHighestDepth(), this.getNextHighestDepth());
      bubble._x += Math.random() * 300 - 150;
      bubble._xscale = bubble._yscale = 0;
      bubble.onEnterFrame = moveBubble;
      this.t += 0.05;
      this.nessie.neck._rotation = 4 * Math.sin(this.t);
      this.nessie.neck.head._rotation = -this.nessie.neck._rotation;
      if(tookPhoto)
      {
         if(this.nessie._y < this.nessie.by)
         {
            this.nessie._y += 2;
         }
         else
         {
            delete this.onEnterFrame;
         }
      }
      else if(this.nessie._y > 0)
      {
         this.nessie._y -= 1.5;
      }
      this.wait++;
      if(this.wait == 360)
      {
         _root.takeClick._visible = false;
         panChar = char;
         nessiePlatform.id = "hit";
      }
      if(this.wait == 450)
      {
         _root.panMax = 70;
      }
   };
   boatExitRight.savedTargetFunction = boatExitRight.targetFunction;
   boatExitRight.targetFunction = function()
   {
      _root.manualSay(char, "I shouldn't leave without\ntaking a picture!");
      boatExitRight.targetFunction = boatExitRight.savedTargetFunction;
   };
}
function moveBubble()
{
   this._xscale = this._yscale += 5;
   if(this._xscale > 100)
   {
      this.removeMovieClip();
   }
}
function useWhistle()
{
   if(usedWhistle)
   {
      _root.manualSay(char, "I already used the whistle.");
      return;
   }
   usedWhistle = true;
   char.clickClipTarget(boatExitLeft);
   boatExitLeft.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      wait = 0;
      char.avatar.loadPart("item", "satyr");
      char.action("sing");
      noteWait = 0;
      onEnterFrame = function()
      {
         if(char.charState != "action")
         {
            char.action("sing");
         }
         wait++;
         if(wait == 120)
         {
            delete onEnterFrame;
            char.avatar.loadPart("item", char.avatar.itemFrame);
            if(char.avatar.checkEvent("cryptid_haveLochPhoto3"))
            {
               _root.manualSay(char, "Looks like Nessie swam away.");
               _root.takeClick._visible = false;
            }
            else
            {
               startNessie();
            }
         }
         noteWait++;
         if(noteWait > 10)
         {
            noteWait = 0;
            addNote();
         }
      };
   };
}
function addNote()
{
   note = fg.attachMovie("MusicNote", "note" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
   note._x = char._x - 50;
   note._y = char._y - 50;
   note._xscale = note._yscale = 0;
   note._alpha = 50;
   note.vy = 0;
   note.onEnterFrame = moveNote;
}
function moveNote()
{
   this.vy += -0.2;
   this._x += -2;
   this._y += this.vy;
   if(this._xscale < 100)
   {
      this._xscale = this._yscale += 5;
   }
   this._alpha -= 1;
   if(this._alpha < 0)
   {
      this.removeMovieClip();
   }
}
function useCamera()
{
   if(!usedWhistle)
   {
      _root.manualSay(char, "There's nothing to\ntake a photo of here.");
      return;
   }
   else if(char.avatar.checkEvent("cryptid_haveLochPhoto3"))
   {
      _root.manualSay(char, "I already got a photo.");
      return;
   }
   char.clickClipTarget(boatExitLeft);
   boatExitLeft.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      char.action("takephoto");
      finishPhoto = function()
      {
         boatExitRight.targetFunction = boatExitRight.savedTargetFunction;
         char.avatar.completeEvent("cryptid_haveLochPhoto3");
         _root.pickedItem = photoNum;
         _root.popup("getcard.swf");
         _root.takeClick._visible = false;
         tookPhoto = true;
         nessiePlatform.id = null;
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   rowboat.loadMovie("scenes/islandCryptid/assets/rowboat.swf");
}
baseGround = 1000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Loch Cove";
roomNo = 368;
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
_root.makeForeground();
_root.loadSceneChars(0);
