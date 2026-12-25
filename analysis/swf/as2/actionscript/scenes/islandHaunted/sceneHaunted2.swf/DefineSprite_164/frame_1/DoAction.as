function init()
{
   steamHit.id = null;
   if(char.avatar.checkEvent("gotHauntedItem2"))
   {
      item2._visible = false;
      delete item2.onEnterFrame;
   }
}
function turnPipe()
{
   _root.takeClick._visible = true;
   if(this.cAngle == undefined)
   {
      this.cAngle = this._rotation;
   }
   if(this.tAngle == undefined)
   {
      this.tAngle = this._rotation;
   }
   this.tAngle += 90;
   this.onEnterFrame = function()
   {
      if(this.cAngle < this.tAngle)
      {
         this.cAngle += 10;
         this._rotation = this.cAngle;
      }
      else
      {
         this.cAngle = this.tAngle;
         this._rotation = this.cAngle;
         if(this.straight && this._rotation == -90)
         {
            this._rotation = 90;
         }
         delete this.onEnterFrame;
         _root.takeClick._visible = false;
         checkPipes();
      }
   };
}
function checkPipes()
{
   numCorrect = 0;
   i = 1;
   while(i <= 12)
   {
      p = this["p" + i];
      if(p.straight && p._rotation == -90)
      {
         p._rotation = 90;
      }
      if(p._rotation == p.correctAngle)
      {
         numCorrect++;
      }
      i++;
   }
   if(numCorrect == 12)
   {
      i = 1;
      while(i <= 12)
      {
         p = this["p" + i];
         delete p.onRollOver;
         delete p.onRelease;
         delete p.floater.onEnterFrame;
         p._y = p.floater.by;
         i++;
      }
      startSteam();
   }
}
function startSteam()
{
   steamHit.id = "hit";
   steam.init();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 682;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1490;
upLimit = 0;
downLimit = 747;
roomName = "Haunted House Cellar";
roomNo = 0;
hasItems = false;
_root.createEmptyMovieClip("hauntedIface",_root.navDepth - 100);
_root.hauntedIface.loadMovie("popups/haunted/haunted_if.swf");
kerosene.onRollOver = _root.useArrow;
kerosene.onRelease = function()
{
   char.clickClipTarget(this);
};
kerosene.targetFunction = function()
{
   if(char.avatar.checkEvent("gotHauntedItem6"))
   {
      _root.manualSay(char,"Now my lantern has fuel.");
      _root.hauntedIface.showLight();
   }
   else
   {
      _root.manualSay(char,"I have no need\nfor kerosene.");
   }
};
i = 1;
while(i <= 12)
{
   p = this["p" + i];
   p.onRollOver = _root.useArrow;
   p.onRelease = turnPipe;
   p.createEmptyMovieClip("floater",1);
   p.floater.t = i;
   p.floater.by = p._y;
   p.floater.onEnterFrame = function()
   {
      this.t += 0.2;
      this._parent._y = this.by + 3 * Math.sin(this.t);
   };
   p._rotation = Math.round(p._rotation);
   p.correctAngle = p._rotation;
   p._rotation = Math.floor(Math.random() * 4) * 90;
   i++;
}
_root.makeBackground();
_root.loadSceneChars(0);
