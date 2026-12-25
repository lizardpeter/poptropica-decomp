function init()
{
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   }
   else
   {
      if(char.avatar.checkEvent("freedDrone2"))
      {
         char1.avatar.facialFrame = "rabbitCon2";
         char1.avatar.setParts();
         char1.interaction = "phrase";
         char1.talkyText = "Thank you! Now be careful.\nIf you’re seen without rabbot\nears Dr. Hare will catch you!";
      }
      else
      {
         char1.avatar.mouthFrame = "rabbitCon";
         char1.avatar.facialFrame = "rabbitCon";
         char1.avatar.setParts();
         char1.chatFunction3 = function()
         {
            char1._xscale *= -1;
            char1.sayFunction = function()
            {
               char1.sayFunction = null;
               _root.droneNum = 2;
               droneFunction = freeDrone2;
               _root.popup("rabbotears.swf", true);
            };
         };
      }
      if(char.avatar.checkEvent("freedDrone3"))
      {
         char2.avatar.facialFrame = "rabbitCon2";
         char2.avatar.setParts();
         char2.interaction = "phrase";
         char2.talkyText = "I’m free! You should probably\nfind some rabbot ears,\nor Dr. Hare will find you!";
      }
      else
      {
         char2.avatar.mouthFrame = "rabbitCon";
         char2.avatar.facialFrame = "rabbitCon";
         char2.avatar.setParts();
         char2.chatFunction3 = function()
         {
            char2._xscale *= -1;
            char2.sayFunction = function()
            {
               char2.sayFunction = null;
               _root.droneNum = 3;
               droneFunction = freeDrone3;
               _root.popup("rabbotears.swf", true);
            };
         };
      }
   }
   if(char.avatar.checkEvent("cutSurveillance"))
   {
      delete bunnyCam.onEnterFrame;
      bunnyCam._visible = false;
      light._visible = false;
      lightHit._visible = false;
      delete lightHit.onEnterFrame;
      security.nextFrame();
   }
   else
   {
      lightHit.onEnterFrame = lightHit.checkHit;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 12025416, 0, "squint", 11, 1, 1, 39, 23, 9, 1, 1);
   char1.avatar.nextFrame();
   char1.noBlink = true;
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 16769649, 15383296, "open", 15, 1, 1, 7, 26, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.noBlink = true;
   _root.nextFrame();
}
baseGround = 1910;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3411;
upLimit = 0;
downLimit = 1703;
roomName = "Factory Processing Room";
roomNo = 78;
hasItems = false;
freeDrone2 = function()
{
   _root.takeClick._visible = false;
   char1.avatar.mouthFrame = 11;
   char1.avatar.facialFrame = "rabbitCon2";
   char1.avatar.setParts();
   char1.interaction = "phrase";
   char1.talkyText = "Thank you! Now be careful.\nIf you’re seen without rabbot\nears Dr. Hare will catch you!";
};
freeDrone3 = function()
{
   _root.takeClick._visible = false;
   char2.avatar.mouthFrame = 15;
   char2.avatar.facialFrame = "rabbitCon2";
   char2.avatar.setParts();
   char2.interaction = "phrase";
   char2.talkyText = "I’m free! You should probably\nfind some rabbot ears,\nor Dr. Hare will find you!";
};
redLight._visible = greenLight._visible = false;
btnDoor.onRollOver = function()
{
   _root.pointer.gotoAndStop("exit3D");
   _root.pointer.labelFld.text = "ENTER";
};
btnDoor.onRelease = function()
{
   char.clickClipTarget(this);
};
btnDoor.targetFunction = function()
{
   if(char.avatar.facialFrame == "rabbitCon2")
   {
      greenLight._visible = true;
      char.exitRoom(this);
   }
   else
   {
      redLight._visible = true;
      _root.takeClick._visible = true;
      trap.play();
      if(char.currentHit == pTrap)
      {
         pTrap.id = null;
         pTrap._visible = false;
         char.ground = baseGround;
         char.currentHit = null;
      }
   }
};
tornado._visible = false;
tornado._xscale = tornado.targetScale = 0;
tornado.onEnterFrame = function()
{
   this._xscale += (this.targetScale - this._xscale) / 4;
   if(this._xscale < 5)
   {
      this._visible = false;
   }
   else
   {
      this._visible = true;
   }
};
dial.onRollOver = _root.useArrow;
dial.onPress = function()
{
   this.onEnterFrame = function()
   {
      this.delX = _xmouse - this._x;
      this.delY = _ymouse - this._y;
      this.rad = Math.atan(this.delY / this.delX);
      if(this.delX > 0)
      {
         this.rad += 3.141592653589793;
      }
      this.degrees = this.rad * 180 / 3.141592653589793;
      this._rotation = this.degrees;
   };
};
dial.onRelease = dial.onReleaseOutside = function()
{
   if(this._rotation < -145 || this._rotation > 140)
   {
      tornado.targetScale = 400;
      tornado.mag = 0.1;
      tornado.speed = 0.4;
   }
   else if(this._rotation > 85)
   {
      tornado.targetScale = 300;
      tornado.mag = 0.7;
      tornado.speed = 0.3;
   }
   else if(this._rotation > 35)
   {
      tornado.targetScale = 150;
      tornado.mag = 1.5;
      tornado.speed = 0.2;
   }
   else if(this._rotation > 0)
   {
      tornado.targetScale = 70;
      tornado.mag = 3;
      tornado.speed = 0.1;
   }
   else
   {
      tornado.targetScale = 0;
      dial._rotation = -17;
   }
   delete dial.onEnterFrame;
};
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
