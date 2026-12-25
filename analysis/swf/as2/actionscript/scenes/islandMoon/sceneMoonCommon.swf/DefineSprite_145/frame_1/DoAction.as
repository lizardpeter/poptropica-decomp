function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char1);
   setPlanets();
}
function init2()
{
}
function setPlanets()
{
   i = 1;
   while(i <= 3)
   {
      planet = this["planet" + i];
      planet.vr = 0;
      planet.ar = 0;
      planet.onEnterFrame = movePlanet;
      i++;
   }
}
function movePlanet()
{
   this.ar = (- this._rotation) / 40;
   this.vr += this.ar;
   this.vr *= 0.95;
   this._rotation += this.vr;
   if(this.hit.hitTest(char.avatar.hit))
   {
      this.vr += 0.5 * (2 * (char._x > this._x) - 1);
   }
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Common";
roomNo = 664;
useTargetControl = true;
common = true;
if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
{
   red5 = false;
   chatRoom = false;
}
else
{
   red5 = true;
   chatRoom = true;
}
mmoRoomName = "Moon Common";
startX = char._x;
startY = char._y;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
