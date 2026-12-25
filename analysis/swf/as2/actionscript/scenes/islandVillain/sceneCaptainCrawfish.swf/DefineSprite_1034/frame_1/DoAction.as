function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   sharedContent.setRocking();
   sharedContent.addRockingObject(door1,"door",1);
   sharedContent.addRockingObject(door2,"door",1);
   i = 1;
   while(i <= 6)
   {
      sharedContent.addRockingObject(this["light" + i],"tilt",208,142);
      i++;
   }
   i = 1;
   while(i <= 2)
   {
      anchor = this["anchor" + i];
      sharedContent.addRockingObject(anchor,"tilt");
      anchor.id = "hit";
      anchor.funcName = "enemyHit";
      anchor.hitSpin = -10;
      anchor.hitVSpeed = -5;
      anchor.hitSpeed = 5;
      anchor.comicSound = "whack";
      i++;
   }
   bed1.pirate._visible = false;
   bed3.pirate._visible = false;
   bed5.pirate._visible = false;
   i = 1;
   while(i <= 6)
   {
      sharedContent.addRockingObject(this["bed" + i],"slide",150,186);
      if(this["bed" + i].pirate._visible)
      {
         sharedContent.setPirate(this["bed" + i].pirate);
      }
      i++;
   }
   i = 1;
   while(i <= 3)
   {
      sharedContent.addRockingObject(this["chair" + i],"chair");
      sharedContent.setPirate(this["chair" + i].pirate);
      i++;
   }
   i = 1;
   while(i <= 3)
   {
      sharedContent.setPirate(this["hammock" + i].pirate);
      i++;
   }
   if(char.avatar.checkItem(modelShipNum))
   {
      bottle._visible = ship._visible = false;
      bottleShine._visible = false;
   }
   else
   {
      setBottle();
   }
   exitClick.targetFunction = function()
   {
      sharedContent.startWakeEffect(this.desc[0],this.desc[1],this.desc[2]);
   };
}
function init2()
{
   setKeys();
   if(char.avatar.FunBrain_so.data.shrunkInBottle)
   {
      char.avatar.FunBrain_so.data.shrunkInBottle = false;
      growChar();
   }
   if(char.avatar.FunBrain_so.data.breakingBottle)
   {
      char.avatar.FunBrain_so.data.breakingBottle = false;
      breakingBottle = true;
      breakBottle();
   }
}
function setBottle()
{
   bottle.onRollOver = _root.useArrow;
   bottle.onRelease = function()
   {
      _root.manualSay(char,"There\'s a ship inside this\nlittle bottle, but I\'m much\ntoo big to fit in there.");
   };
}
function useShrinkingPotion()
{
   if(char.avatar.checkItem(modelShipNum))
   {
      _root.manualSay(char,"I already used the shrinking\npotion to get the ship.");
   }
   else if(char._x > bottleTarget._x - 20 && char._y < bottleTarget._y + 20)
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(bottleTarget);
      bottleTarget.targetFunction = shrinkChar;
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to\nshrink myself right here.");
   }
}
function shrinkChar()
{
   _root.takeClick._visible = true;
   char.speed = 0;
   createEmptyMovieClip("charShrinker",getNextHighestDepth());
   charShrinker.onEnterFrame = function()
   {
      char._xscale = char._yscale = char.charScale += -1;
      if(char._xscale < 15)
      {
         delete this.onEnterFrame;
         char.loadScene("CrawfishBottle",140,765,_root.island);
      }
   };
}
function growChar()
{
   _root.takeClick._visible = true;
   startCharScale = char.charScale;
   char._xscale = char._yscale = char.charScale = 15;
   createEmptyMovieClip("charGrower",getNextHighestDepth());
   charGrower.onEnterFrame = function()
   {
      char._xscale = char._yscale = char.charScale += 1;
      if(char._xscale > startCharScale)
      {
         delete this.onEnterFrame;
         char._xscale = char._yscale = char.charScale = startCharScale;
         _root.takeClick._visible = false;
         if(breakingBottle)
         {
            getPirateShip();
         }
      }
   };
}
function breakBottle()
{
   bottle._visible = false;
   bottleShine._visible = false;
   i = 1;
   while(i <= 15)
   {
      shard = bg.attachMovie("Shard","shard" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
      shard._x = bottle._x + Math.random() * bottle._width;
      shard._y = bottle._y + Math.random() * bottle._height;
      shard._xscale = shard._yscale = Math.random() * 50 + 100;
      shard._rotation = Math.random() * 360;
      shard._alpha = Math.random() * 20 + 40;
      shard.vx = Math.random() * 8 - 4;
      shard.vy = Math.random() * 8 - 8;
      shard.onEnterFrame = moveShard;
      i++;
   }
}
function moveShard()
{
   this.vy += 0.5;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx / 2;
   if(this._y > - _root.camera._y + 500)
   {
      this.removeMovieClip();
   }
}
function getPirateShip()
{
   ship._visible = false;
   char.avatar.getItem(modelShipNum);
   _root.pickedItem = modelShipNum;
   _root.popup("getcard.swf");
   getFunction = function()
   {
      sharedContent.startWakeEffect();
   };
}
function setKeys()
{
   keyHolder = char.avatar.item.createEmptyMovieClip("keyHolder",char.avatar.item.getNextHighestDepth());
   keyOrange.door = door1;
   keyGreen.door = door2;
   keyOrange.onEnterFrame = checkKey;
   keyGreen.onEnterFrame = checkKey;
   trunkOrange.itemNum = stopWatchNum;
   trunkGreen.itemNum = turpentineNum;
   trunkOrange.myKey = keyOrange;
   trunkGreen.myKey = keyGreen;
   trunkOrange.myLid = lidOrange;
   trunkGreen.myLid = lidGreen;
   trunkOrange.myPlatform = platformOrange;
   trunkGreen.myPlatform = platformGreen;
   trunkOrange.onRollOver = trunkGreen.onRollOver = _root.useArrow;
   trunkOrange.onRelease = trunkGreen.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   trunkOrange.targetFunction = trunkGreen.targetFunction = function()
   {
      if(curKey == this.myKey)
      {
         unlockTrunk(this);
      }
      else if(curKey != undefined)
      {
         _root.manualSay(char,"This key doesn\'t\nseem to fit.");
      }
      else
      {
         _root.manualSay(char,"It\'s locked");
      }
   };
   if(char.avatar.checkItem(stopWatchNum))
   {
      openLid(trunkOrange);
   }
   if(char.avatar.checkItem(turpentineNum))
   {
      openLid(trunkGreen);
   }
}
function checkKey()
{
   if(this._visible && this.door._xscale < 30 && this.hit.hitTest(char.avatar.hit))
   {
      if(!keyOrange.used)
      {
         keyOrange._visible = true;
      }
      if(!keyGreen.used)
      {
         keyGreen._visible = true;
      }
      this._visible = false;
      keyHolder._visible = true;
      keyHolder.loadMovie("scenes/islandVillain/assets/" + this._name + ".swf");
      curKey = this;
   }
}
function unlockTrunk(clip)
{
   if(!keyOrange.used)
   {
      keyOrange._visible = true;
   }
   if(!keyGreen.used)
   {
      keyGreen._visible = true;
   }
   keyHolder._visible = false;
   curKey = null;
   openLid(clip);
   _root.takeClick._visible = true;
   clip.wait = 0;
   clip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 30)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = false;
         _root.pickedItem = clip.itemNum;
         char.avatar.getItem(clip.itemNum);
         _root.popup("getcard.swf");
      }
   };
}
function openLid(clip)
{
   clip.myLid.play();
   clip.myPlatform.id = null;
   clip._visible = false;
   clip.myKey._visible = false;
   clip.myKey.used = true;
}
function doRetry()
{
   char.loadScene(_root.desc,1336,500,_root.island);
}
function doQuit()
{
   char.loadScene("PrisonLab",1300,900,_root.island);
}
baseGround = 1088;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Crawfish Dream 1";
roomNo = 697;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
