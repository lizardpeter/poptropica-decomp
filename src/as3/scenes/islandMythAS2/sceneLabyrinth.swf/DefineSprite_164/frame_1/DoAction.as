function init()
{
   if(char.avatar.checkEvent("myth_wonBones"))
   {
      boneWall._visible = false;
      boneWallHit.id = null;
   }
   else
   {
      setWall();
   }
   setScorpion();
   overlay.onEnterFrame = function()
   {
      this._x = panChar._x;
      this._y = panChar._y - 50;
   };
   setPan();
}
function init2()
{
   lineColor = 16763904;
   lastX = char._x;
   lastY = char._y - 50;
   aScale = 0.36;
   lineMatrix = new flash.geom.Matrix();
   lineMatrix.translate(-bm1_0.width, 0);
   line = createEmptyMovieClip("line" + getNextHighestDepth(), getNextHighestDepth());
   onEnterFrame = drawLine;
   _root.athenaText = "The Labyrinth is a puzzling maze. Use this magic thread to find your way.";
   _root.popup("Myth/athena.swf", true, true);
}
function setPan()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Who are you?";
   char1.a2 = "I was once\nknown as Pan.";
   char1.q3 = "Can you help me\nthrough the labyrinth?";
   char1.a3 = "Remember this:\nThere is more than one\nway to read the bones.";
}
function drawLine()
{
   charX = char._x + char.dir * (char.avatar._x + aScale * char.avatar.hand1._x);
   charY = char._y + char.avatar._y + aScale * char.avatar.hand1._y;
   line.clear();
   line.lineStyle(8, lineColor, 15, false, "none", "none");
   line.moveTo(lastX, lastY);
   line.lineTo(charX, charY);
   line.lineStyle(2, lineColor, 50, false, "none", "none");
   line.moveTo(lastX, lastY);
   line.lineTo(charX, charY);
   if(char._x < bm0_0.width + 20)
   {
      bm0_0.draw(line);
   }
   if(char._x > bm0_0.width - 20)
   {
      bm1_0.draw(line, lineMatrix);
   }
   lastX = charX;
   lastY = charY;
}
function setWall()
{
   boneWall.setMask(boneWallMask);
   boneWall.onRollOver = _root.useArrow;
   boneWall.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   boneWall.targetFunction = function()
   {
      _root.popup("Myth/bones.swf", true, true);
   };
}
function winBones()
{
   char.avatar.completeEvent("myth_wonBones");
   _root.popupClose.btnClose.onRelease();
   delete boneWall.onRollOver;
   delete boneWall.onRelease;
   bx = _x;
   boneWall.onEnterFrame = function()
   {
      boneWallHit._y -= 2;
      this._y -= 2;
      _x = bx + Math.random() * 2 - 1;
      if(this._y <= 142)
      {
         delete this.onEnterFrame;
         _x = bx;
      }
   };
}
function setScorpion()
{
   scorpion.speed = 0;
   scorpion.accel = 0;
   scorpion.t = 0;
   scorpion.startY = scorpion._y;
   scorpion.startX = scorpion._x;
   scorpion.onEnterFrame = function()
   {
      if(panChar == char)
      {
         if(char._y > baseGround - 200 && !char.hurting && char._x > 2078 && char._x < 3128)
         {
            if(char._x < this._x - 20)
            {
               this.accel = -3;
            }
            else if(char._x > this._x + 20)
            {
               this.accel = 3;
            }
            else
            {
               this.accel = 0;
            }
         }
         else if(this.startX < this._x - 50)
         {
            this.accel = -3;
         }
         else if(this.startX > this._x + 50)
         {
            this.accel = 3;
         }
         else
         {
            this.accel = 0;
         }
         this.speed += this.accel;
         this.speed *= 0.8;
         this._x += this.speed;
         this._xscale = -100 * this.speed / Math.abs(this.speed);
         this.t += this.speed / 10;
         this._y = this.startY + 2 * Math.sin(this.t);
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16777215, 11184810, "squint", "astroGuard1", "satyr", 1, "satyr", "bare", "satyr", "satyr", "satyr", 1, 1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 130;
   char1.phantom(30);
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 2012;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Labyrinth";
roomNo = 275;
hasItems = false;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
