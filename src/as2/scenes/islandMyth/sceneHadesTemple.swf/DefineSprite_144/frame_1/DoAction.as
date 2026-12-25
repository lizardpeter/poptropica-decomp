function init()
{
   setAltar();
   if(char.avatar.checkEvent("myth_usedPomegranates"))
   {
      openDoor();
      door._alpha = 0;
   }
   else
   {
      offering._visible = false;
      exit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      exit.targetFunction = function()
      {
         _root.manualSay(char, "The door won't open.");
      };
   }
}
function init2()
{
}
function setAltar()
{
   altar.onRollOver = _root.useArrow;
   altar.onRelease = function()
   {
      _root.manualSay(char, "It looks like\nan offering altar.");
   };
}
function openDoor()
{
   altar._visible = false;
   offering._visible = true;
   exit.targetFunction = function()
   {
      char.exitRoom(this);
   };
   door.onEnterFrame = function()
   {
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
      dot = attachMovie("Dot", "dot" + getNextHighestDepth(), getNextHighestDepth());
      dot._x = this._x + Math.random() * 100 - 50;
      dot._y = this._y + Math.random() * 140 - 70;
      dot._rotation = Math.random() * 360;
      dot.vy = 0;
      dot._xscale = dot._yscale = 0;
      dot.onEnterFrame = moveDot;
   };
}
function moveDot()
{
   this.vy += -0.1;
   this._y += this.vy;
   this._xscale = this._yscale += (100 - this._xscale) / 2;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function usePomegranates()
{
   char.clickClipTarget(offering);
   offering.targetFunction = function()
   {
      char.avatar.completeEvent("myth_usedPomegranates");
      char.avatar.deleteItem(171);
      openDoor();
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 828;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hades Temple";
roomNo = 276;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(0);
