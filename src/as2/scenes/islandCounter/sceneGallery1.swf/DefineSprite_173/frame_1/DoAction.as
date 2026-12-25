function init()
{
   if(char.avatar.checkEvent("cf_beatBoss"))
   {
      setComplete();
   }
   else
   {
      setStart();
   }
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "Careful. The Black\nWidow is dangerous!";
   char1.followPlayer(char);
   init2 = function()
   {
      onEnterFrame = function()
      {
         if(char._x < 1320)
         {
            delete onEnterFrame;
            startDialogue();
         }
      };
   };
}
function startDialogue()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   panChar = char2;
   _root.manualSay(char2, "Bwaaaa haa ha ha!\nYou fools think you\ncan outsmart me?");
   char2.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = char1;
      char1.isChar = true;
      char1.canRun = true;
      char1.clickClipTarget(liftHit);
      liftHit.targetFunction = function()
      {
         char1.isChar = false;
         char1._xscale = -char1.charScale;
         char1.following = false;
         _root.manualSay(char1, "Turn the handle and\nraise me up so\nI can catch her!");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char2;
            char2._xscale = char2.charScale;
            _root.manualSay(char2, "Catch me?\nCatch this!");
            char2.sayFunction = function()
            {
               char2.action("place");
               placeFunction = function()
               {
                  char.loadScene("Gallery2", 700, 680);
               };
            };
         };
      };
   };
}
function setComplete()
{
   char1._visible = false;
   char2._visible = false;
   liftHit._y = 507;
   bgVector.nextFrame();
   _root.makeBackground();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16506823, 0, "squint", "blackWidow", "blackWidow2", 1, "blackWidow2", "blackWidow2", "SS", 1, 1, 1, "blackWidow2");
   char2.avatar.nextFrame();
   char2.avatar.meanEyes();
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 750;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Black Widow's Gallery";
roomNo = 217;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(2);
