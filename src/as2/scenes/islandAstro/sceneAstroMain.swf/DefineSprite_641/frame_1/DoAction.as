function adPrep()
{
}
function init()
{
   _root.checkNPCFriend(char5);
   if(char.avatar.checkItem(1009))
   {
      char1.talkyText = "Thank you, brave knight!";
      char2.talkyText = "You've restored\npower to Arturus!";
      char3.talkyText = "Your bravery is unmatched!";
      char4.talkyText = "Arturus is safe again!";
   }
   else
   {
      orb._visible = false;
   }
   if(char.avatar.checkItem(111) || char.avatar.checkEvent("usedMuseumCoin"))
   {
      item111._visible = false;
      item111.id = null;
   }
   fountainFG.startDepth = fountainFG.getDepth();
   fountainFG.onEnterFrame = function()
   {
      if(char.currentHit == fountainHit)
      {
         if(!this.onTop)
         {
            this.onTop = true;
            this.swapDepths(500);
            item111.funcName = "itemHit";
         }
      }
      else if(this.onTop)
      {
         this.onTop = false;
         this.swapDepths(this.startDepth);
         item111.funcName = null;
      }
   };
}
function init2()
{
}
function emptyFountain()
{
   splash.id = null;
   for(i = 1; i <= 3; i++)
   {
      fountainOff = !fountainOff;
      water = this["water" + i];
      water.tY = water._y + 10;
      water.onEnterFrame = function()
      {
         if(this._y < this.tY)
         {
            this._y += 0.2;
         }
         else
         {
            this._alpha -= 10;
            if(this._alpha <= 0)
            {
               this._visible = false;
               delete this.onEnterFrame;
            }
         }
      };
   }
   door.tY = door._y + 100;
   door.onEnterFrame = function()
   {
      this._y += 2;
      if(this._y > this.tY)
      {
         this._visible = false;
         delete this.onEnterFrame;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16773299, 10066329, "squint", "fisherman", "beardMed2", 1, "astroVill4", "astroVill4", "astroFarmer", "astroVill4", 1, 1, "astroVill4");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, null, 16770993, 0, "open", 10, 1, 1, "astroVill2", "astroVill2", "astroVill2", 1, 1, 1, "astroVill2");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 13274191, 4338204, "open", "rat", "hairBurns", 1, "astroVill3", "astroVill3", "astroVill3", 1, 1, 1, "astroVill3");
   char3.avatar.nextFrame();
   char4.createNPC(200, 200, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 19, "astroVill1", 1, "bald", "astroVill1", "astroVill1", 1, 1, "astroVill1", "astroVill1");
   char4.avatar.nextFrame();
   _root.blankNPC(char5);
   _root.nextFrame();
}
baseGround = 1342;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5028;
upLimit = 0;
downLimit = 1188;
roomName = "Main Street";
roomNo = 161;
hasItems = false;
door.setMask(doorMask);
door.onRollOver = _root.useArrow;
door.onRelease = function()
{
   char.clickClipTarget(this);
};
door.targetFunction = function()
{
   _root.popup("astro_fountain.swf", true);
};
_root.makeBackground();
_root.makeBackdrop();
_root.makeForeground();
_root.loadSceneChars(5);
