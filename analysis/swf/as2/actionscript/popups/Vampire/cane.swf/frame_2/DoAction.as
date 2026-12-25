function abort()
{
   wait++;
   if(wait > 90)
   {
      delete onEnterFrame;
      _root.manualSay(_root.camera.scene.char,"I can see a key, but I can\'t\nreach it through the bars.");
      _root.closePopup();
   }
}
function init()
{
   _root.pointer._visible = false;
   cane.part1.caneShadow._alpha = 0;
   cane.key._visible = false;
   i = 0;
   while(i <= 5)
   {
      hit = this["hit" + i];
      hit._alpha = 0;
      if(i == 0)
      {
         hit.onPress = clickBar;
      }
      else
      {
         hit.onPress = reach;
         hit.onRelease = hit.onReleaseOutside = retract;
      }
      i++;
   }
   onEnterFrame = moveCane;
}
function moveCane()
{
   if(!winning && !reaching && !key._visible)
   {
      winning = true;
      _root.pointer._visible = true;
      _root.pointer.gotoAndStop("loading");
      i = 0;
      while(i <= 5)
      {
         hit = this["hit" + i];
         hit._visible = false;
         i++;
      }
   }
   if(winning)
   {
      tX += 3;
      tY += 3;
      if(tY > 600)
      {
         delete onEnterFrame;
         winGame();
      }
   }
   else
   {
      tX = _xmouse;
      tY = _ymouse;
   }
   cane.dx = tX - cane._x;
   cane.dy = tY - cane._y;
   cane._x += cane.dx / 4;
   cane._y += cane.dy / 4;
   cane._rotation = (cane._x - gameWidth / 2) / 6;
   cane.key.gr = - cane._rotation;
   cane.part1._yscale = 100 - cane.dy / 2;
   cane.part2._y = cane.part1._height * 0.75;
   cane.part3._y = cane.part1._height * 0.85;
   cane.part4._y = cane.part1._height * 1.2;
   cane._xscale = cane._yscale += (tScale - cane._xscale) / 4;
   if(currentHit)
   {
      if(cane._x < currentHit._x)
      {
         cane._x = currentHit._x;
      }
      else if(cane._x > currentHit._x + currentHit._width)
      {
         cane._x = currentHit._x + currentHit._width;
      }
   }
   if(reaching)
   {
      cane.part1.caneShadow._alpha += (100 - cane.part1.caneShadow._alpha) / 4;
   }
   else
   {
      cane.part1.caneShadow._alpha += (- cane.part1.caneShadow._alpha) / 4;
   }
   if(key._visible && currentHit == hit2 && cane._xscale < minScale + 1)
   {
      keyDX = cane._x - key._x;
      keyDY = cane._y - key._y;
      keyD = Math.sqrt(keyDX * keyDX + keyDY * keyDY);
      if(keyD < 5 && cane.dy < -3)
      {
         cane.key._visible = true;
         key._visible = false;
         cane.key.vr = key.vr + 5;
      }
      if(Math.abs(keyDX) < 20 && keyDY > 10 && keyDY < 290)
      {
         if(!shookKey)
         {
            shookKey = true;
            key.vr = 2;
         }
         key.vr += (- cane.dx) / 10;
      }
   }
}
function reach()
{
   tScale = minScale;
   currentHit = this;
   reaching = true;
}
function retract()
{
   tScale = maxScale;
   currentHit = null;
   reaching = false;
}
function clickBar()
{
   tScale = bounceScale;
   hit0.wait = 0;
   hit0.onEnterFrame = waitForBarHit;
}
function waitForBarHit()
{
   this.wait++;
   if(this.wait > 3)
   {
      delete this.onEnterFrame;
      tScale = maxScale;
   }
}
function winGame()
{
   _root.camera.scene.getKey();
}
gameWidth = 640;
gameHeight = 480;
minScale = 100;
maxScale = 140;
bounceScale = 125;
tScale = 130;
reaching = false;
tX = 0;
tY = 0;
var currentHit;
if(_root.camera.scene.usingCane)
{
   init();
   _root.camera.scene.usingCane = false;
}
else
{
   cane._visible = false;
   wait = 0;
   onEnterFrame = abort;
   onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   i = 0;
   while(i <= 5)
   {
      hit = this["hit" + i];
      hit._visible = false;
      i++;
   }
}
