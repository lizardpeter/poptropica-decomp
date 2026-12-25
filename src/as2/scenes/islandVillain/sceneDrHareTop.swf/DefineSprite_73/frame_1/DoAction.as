function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function loadLifeBar()
{
   lifeBar = _root.createEmptyMovieClip("drHareDreamLifBar", _root.navDepth - 25);
   var _loc3_ = new MovieClipLoader();
   var _loc2_ = new Object();
   _loc2_.onLoadInit = function()
   {
      initLifeBar();
   };
   _loc3_.addListener(_loc2_);
   _loc3_.loadClip("scenes/islandVillain/assets/lifeBar.swf", lifeBar);
}
function initLifeBar()
{
   lifeBar._visible = false;
   lifeBar.life = 100;
   lifeBar.onEnterFrame = function()
   {
      if(this.life < this.bar._xscale)
      {
         this.bar._xscale -= 2;
      }
      if(this.bar._xscale <= 0)
      {
         delete this.onEnterFrame;
         die();
      }
   };
}
function die()
{
   loseText = "Watch out for those ants! In a pinch, use your pickaxe to defend yourself.";
   doRetry = function()
   {
      char.loadScene(_root.desc);
   };
   doQuit = function()
   {
      _root.closePopup();
      sharedContent.startWakeEffect();
   };
   _root.popup("Villain/loseScreen.swf", true, false, true);
}
function createGrid()
{
   for(var _loc4_ = 0; _loc4_ < gridArray.length; _loc4_++)
   {
      for(_loc3_ = 0; _loc3_ < gridArray[0].length; _loc3_++)
      {
         if(this["column" + _loc3_] == undefined)
         {
            this["column" + _loc3_] = new Array();
         }
         if(gridArray[_loc4_][_loc3_] != 0)
         {
            block = grid.attachMovie("Block", "block" + _loc3_ + "_" + _loc4_, grid.getNextHighestDepth());
            blocks.push(block);
            this["column" + _loc3_].push(block);
            block.cracks._alpha = 50;
            block._x = _loc3_ * blockSize;
            block._y = surfaceY + _loc4_ * blockSize;
            block.platform = attachMovie("PlatformHit", "platform" + _loc3_ + "_" + _loc4_, getNextHighestDepth());
            block.wall = attachMovie("WallHit", "wall" + _loc3_ + "_" + _loc4_, getNextHighestDepth());
            block.ceiling = attachMovie("CeilingHit", "ceiling" + _loc3_ + "_" + _loc4_, getNextHighestDepth());
            block.platform._x = block.wall._x = block.ceiling._x = block._x + blockSize / 2;
            block.platform._alpha = block.wall._alpha = block.ceiling._alpha = 0;
            block.platform._y = block._y;
            block.platform._width = blockSize;
            block.wall._y = block._y + blockSize / 2;
            block.wall._width = blockSize + 20;
            block.wall._height = blockSize - 20;
            block.ceiling._y = block._y + blockSize;
            block.ceiling._width = blockSize - 10;
            block.ceiling._height = 30;
            if(gridArray[_loc4_][_loc3_] == 1)
            {
               block.destructable = true;
               block.gotoAndStop(1);
            }
            else if(gridArray[_loc4_][_loc3_] == 2)
            {
               block.destructable = true;
               block.gotoAndStop(2);
            }
            else if(gridArray[_loc4_][_loc3_] == 3)
            {
               block.destructable = false;
               block.gotoAndStop(3);
            }
            else if(gridArray[_loc4_][_loc3_] == 4)
            {
               block.destructable = false;
               block.gotoAndStop(4);
            }
            block.cracks._rotation = 90 * Math.floor(Math.random() * 4);
            _root.convertToBitmap(block.vectorArt, false);
         }
         else
         {
            this["column" + _loc3_].push(undefined);
         }
      }
   }
   attachMovie("WallHit", "wallLeft", getNextHighestDepth());
   attachMovie("WallHit", "wallRight", getNextHighestDepth());
   wallLeft._x = leftLimit - wallLeft._width / 2 + 10;
   wallRight._x = rightLimit + wallRight._width / 2 - 10;
   wallLeft._y = wallRight._y = downLimit / 2;
   wallLeft._height = wallRight._height = downLimit + 100;
   wallLeft._alpha = wallRight._alpha = 0;
   onEnterFrame = manageGridHits;
}
function clickBlock()
{
   hitBlock(this);
   char._xscale = char.charScale * (2 * (this._x + blockSize / 2 < char._x) - 1);
   char.action("saluteend");
   if(picking)
   {
      if(this.destructable)
      {
         crackBlock(this);
      }
   }
   else if(this._currentframe != 4)
   {
      crackBlock(this);
   }
}
function crackBlock(clip)
{
   if(clip.cracks._currentframe == clip.cracks._totalframes)
   {
      destroyBlock(clip);
   }
   else
   {
      clip.cracks.nextFrame();
   }
}
function destroyBlock(clip)
{
   if(char.currentHit == clip.platform)
   {
      char.platformOff();
   }
   removeBlockHits(clip);
   createClods(clip);
   clip.platform.removeMovieClip();
   clip.wall.removeMovieClip();
   clip.ceiling.removeMovieClip();
   clip.removeMovieClip();
}
function removeBlockHits(clip)
{
   if(clip == undefined)
   {
      return;
   }
   clip.platform.id = null;
   clip.wall.id = null;
   clip.ceiling.id = null;
   delete clip.onRollOver;
   delete clip.onRelease;
}
function activateBlockHits(clip)
{
   if(clip == undefined)
   {
      return;
   }
   if(st)
   {
      clip.platform.id = "hit";
      clip.wall.id = "hit";
      clip.ceiling.id = "hit";
   }
   clip.platform._visible = true;
   clip.wall._visible = true;
   clip.ceiling._visible = true;
   clip.onRollOver = _root.useArrow;
   clip.onRelease = clickBlock;
}
function manageGridHits()
{
   for(i = 0; i < blocks.length; i++)
   {
      if(blocks[i].wall.id != null && blocks[i] != undefined)
      {
         removeBlockHits(blocks[i]);
      }
   }
   curColumn = Math.floor(char._x / blockSize);
   curRow = Math.floor((char._y - blockSize / 2 - surfaceY) / blockSize);
   checkColumn = -1;
   checkRow = -1;
   while(checkRow < 2)
   {
      if(this["column" + (curColumn + checkColumn)][curRow + checkRow] != undefined && this["column" + (curColumn + checkColumn)][curRow + checkRow].wall.id == null)
      {
         activateBlockHits(this["column" + (curColumn + checkColumn)][curRow + checkRow]);
      }
      checkColumn++;
      if(checkColumn > 1)
      {
         checkColumn = -1;
         checkRow++;
      }
   }
}
function createClods(clip)
{
   for(i = 1; i <= 10; i++)
   {
      clod = attachMovie("Clod", "clod" + getNextHighestDepth(), getNextHighestDepth());
      clod.pixelX = Math.floor(Math.random() * (blockSize - 20) + 10);
      clod.pixelY = Math.floor(Math.random() * (blockSize - 20) + 10);
      curColor = new Color(clod);
      curColor.setRGB(clip.vectorArt.bm.getPixel(clod.pixelX, clod.pixelY));
      clod._xscale = clod._yscale = 100 + Math.random() * 100;
      clod._rotation = Math.random() * 360;
      clod._x = clod.pixelX + clip._x;
      clod._y = clod.pixelY + clip._y;
      clod.vx = (clod._x - (clip._x + blockSize / 2)) * 0.2;
      clod.vy = (clod._y - (clip._y + blockSize / 2)) * 0.2;
      clod.onEnterFrame = moveClod;
   }
}
function moveClod()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += -10;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function addAnt(clip)
{
   ant = clip;
   if(ant.col == "blue")
   {
      ant.breaks = true;
   }
   else
   {
      ant.breaks = false;
   }
   ant.ground = ant._y;
   ant.vx = 4 * (2 * (Math.random() < 0.5) - 1) + Math.random() * 2 - 1;
   ant.vy = 0;
   getGridPosition(ant);
   ant.onRollOver = _root.useArrow;
   ant.onPress = clickAnt;
   ant.onEnterFrame = moveAnt;
   ant.lineStyle(0, 0, 0);
   ant.beginFill(0, 0);
   ant.moveTo(-35, 5);
   ant.lineTo(-35, -30);
   ant.lineTo(35, -30);
   ant.lineTo(35, 5);
   ant.endFill();
}
function clickAnt()
{
   targetBlockX = this._x;
   targetBlockY = this._y;
   pickSwinger.t = 1.5707963267948966;
   pickSwinger.mag = 100;
   char._xscale = char.charScale * (2 * (this._x < char._x) - 1);
   char.action("saluteend");
   this.dx = this._x - char._x;
   this.dy = this._y - (char._y - 50);
   this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
   if(this.d < 100)
   {
      delete this.onRollOver;
      delete this.onPress;
      this.vy = -5;
      this._yscale = -100;
      this._y -= 30;
      this.swapDepths(getNextHighestDepth());
      this.onEnterFrame = dropAnt;
   }
}
function dropAnt()
{
   this.vy += gravity;
   this._y += this.vy;
   if(this._y > sizeGuide._height)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function moveAnt()
{
   if(Math.abs(this._x - char._x) < 640 * (2 - (1 - scaleFactor)) && Math.abs(this._y - char._y) < 480 * (2 - (1 - scaleFactor)))
   {
      this.vy += gravity;
      if(this.vy > 20)
      {
         this.vy = 20;
      }
      this._x += this.vx;
      this._y += this.vy;
      this._xscale = 100 * (2 * (this.vx < 0) - 1);
      if(grid["block" + this.column + "_" + (this.row + 1)] != undefined)
      {
         this.ground = this.row * blockSize + blockSize + surfaceY - 1;
      }
      else
      {
         this.ground = baseGround - 1;
      }
      if(this._y > this.ground)
      {
         this._y = this.ground;
         this.vy = 0;
      }
      if(this._x > this.column * blockSize + blockSize - 1 && grid["block" + (this.column + 1) + "_" + this.row] != undefined)
      {
         if(this.breaks)
         {
            crackBlock(grid["block" + (this.column + 1) + "_" + this.row]);
         }
         this._x = this.column * blockSize + blockSize - 1;
         this.vx *= -1;
      }
      else if(this._x < this.column * blockSize && grid["block" + (this.column - 1) + "_" + this.row] != undefined)
      {
         if(this.breaks)
         {
            crackBlock(grid["block" + (this.column - 1) + "_" + this.row]);
         }
         this._x = this.column * blockSize;
         this.vx *= -1;
      }
      if(this._x > wallRight._x - wallRight._width / 2 - 1)
      {
         if(this._y > 1650)
         {
            this._visible = false;
            delete this.onEnterFrame;
         }
         else
         {
            this.vx *= -1;
         }
      }
      else if(this._x < wallLeft._x + wallLeft._width / 2)
      {
         if(this._y > 1650)
         {
            this._visible = false;
            delete this.onEnterFrame;
         }
         else
         {
            this.vx *= -1;
         }
      }
      getGridPosition(this);
      if(!surfacing)
      {
         if(!char.hurting && this.column == curColumn && this.row == curRow && this.hitTest(char.avatar.hit))
         {
            char.hitChar(-4, -15, 10);
            lifeBar.life -= 25;
            lifeBar._visible = true;
         }
      }
      if(this._y > baseGround)
      {
         delete this.onEnterFrame;
      }
   }
}
function getGridPosition(clip)
{
   clip.column = Math.floor(clip._x / blockSize);
   clip.row = Math.floor((clip._y - surfaceY) / blockSize);
}
function setHitBlock()
{
   hand = char.avatar.hand1;
   arm = char.avatar.arm1;
   item = char.avatar.item;
   item.savedEnterFrame = item.onEnterFrame;
   delete item.onEnterFrame;
   targetBlockX = char._x;
   targetBlockY = char._y;
   createEmptyMovieClip("pickSwinger", getNextHighestDepth());
   pickSwinger.mag = 0;
   pickSwinger.t = 0;
   pickSwinger.onEnterFrame = swingPick;
}
function hitBlock(clip)
{
   targetBlockX = clip._x + blockSize / 2;
   targetBlockY = clip._y + blockSize / 2;
   pickSwinger.t = 1.5707963267948966;
   pickSwinger.mag = 100;
}
function swingPick()
{
   if(this.mag > 0)
   {
      this.dx = char.dir * (targetBlockX - char._x);
      this.dy = targetBlockY - (char._y - char.charScale / 2);
      this.radians = Math.atan2(this.dy, this.dx);
      this.gx = arm._x + 100 * Math.cos(this.radians);
      this.gy = arm._y + 100 * Math.sin(this.radians) - Math.abs(this.mag * Math.sin(this.t));
      if(picking)
      {
         item._rotation = 180 * this.radians / 3.141592653589793 + 180 + Math.abs(0.8 * this.mag * Math.sin(this.t)) + 30;
      }
      else
      {
         item._rotation = 180 * this.radians / 3.141592653589793 + 180 + Math.abs(0.1 * this.mag * Math.sin(this.t)) + 70;
      }
      this.t += 0.4;
      if(this.t >= 6.283185307179586)
      {
         this.mag = 0;
      }
   }
   else
   {
      this.gx = 30;
      this.gy = 30;
      item._rotation = 0;
   }
   hand._x += (this.gx - hand._x) / 2;
   hand._y += (this.gy - hand._y) / 2;
   item._x = hand._x;
   item._y = hand._y;
}
function useDrill()
{
   if(char.avatar.itemFrame == "sv_drill")
   {
      char.avatar.itemFrame = 1;
      char.avatar.setParts();
      char.avatar.savePartsToSO();
      char.avatar.itemFrame = "pick";
      char.avatar.setParts();
      picking = true;
   }
   else
   {
      char.avatar.itemFrame = "sv_drill";
      char.avatar.setParts();
      char.avatar.savePartsToSO();
      picking = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char._xscale = char._yscale = char.charScale = 90;
   char1.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 4860951, "squint", "drHare", 1, "drHare", 31, "drHare", 1, "drHare", 1, 1, "drHare");
   char1._xscale = char1._yscale = char1.charScale = 80;
   char1._xscale *= -1;
   char1._rotation = -30;
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 4860951, "squint", "drHare", 1, "drHare", 31, "drHare", 1, "drHare", 1, 1, "drHare");
   char2._xscale = char2._yscale = char2.charScale = 80;
   char2._xscale *= -1;
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   bg.mc0_0._xscale = 100 / scaleFactor;
   bg.mc0_0._yscale = 100 / scaleFactor;
   bd.mc0_0._xscale = 100 / scaleFactor;
   bd.mc0_0._yscale = 100 / scaleFactor;
   volcano._visible = false;
   if(char.avatar.itemFrame != "sv_drill")
   {
      char.avatar.itemFrame = "pick";
      char.avatar.setParts();
   }
   else
   {
      picking = false;
   }
   if(char.avatar.checkEvent("villain_sawHare"))
   {
      topAnts.unloadMovie();
      char1._visible = false;
      delete char1.onRollOver;
      delete char1.onPress;
      delete char1.onEnterFrame;
   }
   else
   {
      showTopAnts();
   }
   char.hit.onEnterFrame = checkBottom;
   setHitBlock();
   if(char._y > 2000)
   {
      surface();
   }
   else
   {
      char2._visible = false;
      delete char2.onEnterFrame;
      delete char2.onPress;
      delete char2.onRelease;
   }
   exitClick.targetFunction = function()
   {
      sharedContent.startWakeEffect("PrisonLab", 1307, 891);
   };
}
function init2()
{
   for(i = 0; i < 16; i++)
   {
      addAnt(this["ant" + i]);
   }
}
function showTopAnts()
{
   _root.takeClick._visible = true;
   if(char._xscale > 0)
   {
      char._xscale *= -1;
   }
   char1.interaction = "phrase";
   delete char1.onRollOver;
   delete char1.onPress;
   delete char1.onEnterFrame;
   char1.talkyText = "NOOO!\nNot this dream again!";
   volcano._visible = true;
   var wait = 0;
   topAnts.onEnterFrame = function()
   {
      wait++;
      if(wait > 45)
      {
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait == 15)
            {
               sayPhrase();
            }
            this.char1._y = this.ant2._y;
            if(this._currentframe < 124)
            {
               this.char1._x = this.ant2._x + 15;
               this.char1._rotation = this.ant2._rotation - 200;
            }
            else
            {
               this.char1._x = this.ant2._x;
               this.char1._rotation = 0;
            }
         };
         topAnts.play();
      }
   };
}
function removeTopAnts()
{
   char.avatar.completeEvent("villain_sawHare");
   delete topAnts.onEnterFrame;
   topAnts.unloadMovie();
   volcano._visible = false;
   _root.takeClick._visible = false;
}
function checkBottom()
{
   if(this._parent._y > 2690)
   {
      _root.trc(char._y);
      this._parent.loadScene("DrHareMiddle", 690, -10, "Villain");
      delete this.onEnterFrame;
   }
}
function sayPhrase()
{
   _root.manualSay(char1, char1.talkyText);
   this.action("sitstart");
}
function surface()
{
   var showingRunOff = false;
   if(!char.avatar.checkEvent("villain_hareRanOff"))
   {
      if(char.avatar.checkItem(goldenCarrotNum))
      {
         showingRunOff = true;
      }
      else
      {
         char2._visible = false;
         delete char2.onRollOver;
         delete char2.onPress;
         delete char2.onEnterFrame;
      }
   }
   else
   {
      char2._visible = false;
      delete char2.onRollOver;
      delete char2.onPress;
      delete char2.onEnterFrame;
   }
   delete this.onEnterFrame;
   for(i = 0; i < blocks.length; i++)
   {
      if(blocks[i].wall.id != null && blocks[i] != undefined)
      {
         removeBlockHits(blocks[i]);
      }
   }
   surfacing = true;
   _root.takeClick._visible = true;
   char.airControl = false;
   char.mouseFollow = false;
   char._visible = false;
   volcano._visible = true;
   this.onEnterFrame = function()
   {
      if(char._y < 400)
      {
         char._visible = true;
      }
      if(char._y > 200)
      {
         char.vSpeed = -20;
         char._x = 833;
      }
      else
      {
         if(showingRunOff)
         {
            startFinalDialog();
         }
         else
         {
            _root.takeClick._visible = false;
         }
         volcano._visible = false;
         surfacing = false;
         st = true;
         this.onEnterFrame = manageGridHits;
      }
   };
}
function startFinalDialog()
{
   _root.manualSay(char2, "This isn’t how the\ndream usually ends, and\nthank goodness for that!");
   char2.sayFunction = function()
   {
      char2.canRun = true;
      char2.clickClipTarget(hareTarget);
      char2.reachedTargetFunction = function()
      {
         _root.takeClick._visible = false;
         char2._visible = false;
         delete char2.onRollOver;
         delete char2.onPress;
         delete char2.onEnterFrame;
         char.avatar.completeEvent("villain_hareRanOff");
         sharedContent.startWakeEffect("PrisonLab", 1307, 891);
      };
   };
}
var a0 = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
var a1 = [2, 0, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1];
var a2 = [1, 2, 1, 2, 1, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
var a3 = [2, 1, 2, 1, 2, 1, 2, 1, 2, 0, 2, 1, 2, 1, 0, 1];
var a4 = [1, 2, 1, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
var a5 = [2, 1, 2, 1, 2, 1, 0, 0, 0, 1, 2, 1, 2, 1, 2, 1];
var a6 = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 0, 1, 2];
var a7 = [2, 1, 2, 1, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1];
var a8 = [1, 0, 1, 2, 0, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
var a9 = [2, 1, 2, 1, 2, 1, 2, 1, 2, 0, 0, 0, 2, 1, 2, 1];
var a10 = [1, 2, 1, 3, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
var a11 = [2, 3, 2, 1, 2, 1, 2, 1, 2, 1, 2, 3, 2, 1, 3, 1];
var a12 = [1, 2, 1, 2, 0, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
var a13 = [3, 1, 2, 3, 2, 1, 2, 1, 3, 1, 0, 0, 2, 1, 2, 3];
var a14 = [1, 3, 0, 0, 0, 2, 1, 0, 0, 2, 1, 2, 3, 2, 1, 2];
var a15 = [2, 1, 2, 1, 2, 3, 3, 0, 0, 1, 2, 3, 2, 0, 0, 1];
var a16 = [3, 3, 3, 2, 0, 3, 1, 0, 0, 2, 3, 0, 1, 3, 3, 3];
var a17 = [2, 1, 2, 3, 2, 1, 2, 0, 0, 3, 2, 1, 2, 1, 2, 1];
var gridArray = [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17];
surfaceY = 520;
baseGround = 2700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Dr Hare Top";
roomNo = 695;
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
var useScalePan = true;
var scaleFactor = 0.7;
_xscale = 100 * scaleFactor;
_yscale = 100 * scaleFactor;
blockSize = 100;
blocks = new Array();
var surfacing = false;
var picking = true;
createGrid();
loadLifeBar();
var st = true;
loadSharedContent();
_root.makeBitmap(bdVector, this, bd, rightLimit, downLimit, true, 4279476222.0, scaleFactor);
_root.makeBitmap(bgVector, this, bg, rightLimit, downLimit, true, 1286142, scaleFactor);
rightLimit *= scaleFactor;
downLimit *= scaleFactor;
char1 = topAnts.char1;
_root.loadSceneChars(2);
exitClick.targetFunction = function()
{
   sharedContent.startWakeEffect("PrisonLab", 1307, 891);
};
