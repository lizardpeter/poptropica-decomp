function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "norm", 7686703, 0, "casual", "sponsorKoiFish_girl", 1, 1, "SRcj", "SRcj", "astroChance", 1, 1, "SRcj", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", "skiMask", 1, "SRsilva", "SRsilva", "SRsilva", "frenchman", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.charScale = char2._xscale = char2._yscale = 1800;
   char2._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   setStart();
}
function init2()
{
   if(char._x > 1140)
   {
      _root.manualSay(char, "I'm in Mr. Silva's office!");
   }
}
function doRetry()
{
   char.exitRoom(leaveExit);
}
function doQuit()
{
   _root.closePopup();
}
function setStart()
{
   largeShadow._visible = false;
   char2._visible = false;
   char2.avatar.head._visible = char2.avatar.hair._visible = char2.avatar.hand1._visible = char2.avatar.hand2._visible = char2.avatar.foot1._visible = char2.avatar.foot2._visible = char2.avatar.arm1._visible = char2.avatar.arm2._visible = char2.avatar.leg1._visible = char2.avatar.leg2._visible = false;
   char2.avatara.meanEyes();
   char2._rotation = 5;
   onEnterFrame = function()
   {
      if(char._x < char1._x)
      {
         char1.onPress();
      }
   };
   char1.interaction = "chat";
   char1.q1 = "Are you all right?";
   char1.a1 = "I'm fine, but we've got to\ndo something. Mr. Silva stole\nmy shrink ray gun!";
   char1.q2 = "Why would he do that?";
   char1.a2 = "I don't know! He's always\nbeen such a great teacher!";
   char1.q3 = "What should we do?";
   char1.a3 = "No matter what, we need\nto make sure Mr. Silva\ndoesn't see us.";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      shakeScene();
   };
   leaveExit.targetFunction = function()
   {
      _root.popup("Shrink/loseScreen.swf", true, false, true);
   };
}
function shakeScene()
{
   t = 0;
   mag = 8;
   onEnterFrame = function()
   {
      t += 1;
      this._y = mag * Math.sin(t);
      mag -= 0.2;
      if(mag <= 0)
      {
         this._y = 0;
         delete onEnterFrame;
         startSilva();
      }
   };
}
function startSilva()
{
   showShadow();
   char1._xscale = char1.charScale;
   char2.clickTarget(-160, char2._y);
   _root.manualSay(char, "Ever get the feeling\nyou're being watched?");
   char.sayFunction = function()
   {
      panChar = panSilva;
      _root.manualSay(char2, "There you are! I'll shrink you again,\nand you'll be so small that no one\nwill EVER see you!");
      char2.sayFunction = function()
      {
         startGun();
         _root.manualSay(char2, "Then I'll sell the shrink ray\ndesign and make millions!");
         char2.sayFunction = function()
         {
            startRun();
         };
      };
   };
}
function showShadow()
{
   largeShadow._visible = true;
   largeShadow.onEnterFrame = function()
   {
      this.vx = -this._x / 8;
      if(this.vx > 3)
      {
         this.vx = 3;
      }
      this._x += this.vx;
   };
}
function startGun()
{
   gun.by = gun._y;
   gun.t = 0;
   gun.onEnterFrame = function()
   {
      this.dx = (140 - this._x) / 4;
      if(this.dx > 6)
      {
         this.dx = 6;
      }
      this._x += this.dx;
      this._rotation += this.dx / 6;
      this.t += 0.1;
      this._y = this.by + 5 * Math.sin(this.t);
   };
}
function startRun()
{
   panChar = char;
   char1._xscale = -char1.charScale;
   char1.action("grief");
   _root.manualSay(char1, "Run for it!");
   char1.sayFunction = function()
   {
      char1.canRun = true;
      char1.maxSpeed = 24;
      char1.clickTarget(2000, char1._y);
      gameStartExit.onRelease();
   };
}
baseGround = 950;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Silva Office Entry";
roomNo = 475;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
