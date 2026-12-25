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
   setChickens();
}
function init2()
{
}
function setChickens()
{
   chicken2._xscale *= -1;
   chicken1.dir = 1;
   chicken2.dir = -1;
   i = 1;
   while(i <= 2)
   {
      chicken = this["chicken" + i];
      chicken.t = 0;
      chicken.mag = 4;
      chicken.tr = 0;
      chicken.tScale = 100;
      chicken.onEnterFrame = moveChicken;
      i++;
   }
}
function moveChicken()
{
   this.t += 0.7853981633974483;
   if(this.mag > 0)
   {
      this.mag -= 0.1;
   }
   this.top._rotation = this.mag * Math.sin(this.t);
   this.chin._rotation = this.mag * Math.cos(this.t);
   this._rotation += (this.tr - this._rotation) / 4;
   this._yscale += (this.tScale - this._yscale) / 4;
   this.legs._rotation = (- this.dir) * this._rotation;
   if(Math.random() * 40 < 1)
   {
      this.play();
      this.mag = 8;
      this.tr = this.dir * Math.random() * 40;
      this.tScale = 100 - Math.abs(tr);
   }
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Vampire Common";
roomNo = 605;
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
mmoRoomName = "Vampire Common";
startX = char._x;
startY = char._y;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
