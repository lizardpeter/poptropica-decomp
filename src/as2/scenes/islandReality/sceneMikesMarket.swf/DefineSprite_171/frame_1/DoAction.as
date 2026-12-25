function init()
{
   setStart();
   if(!char.avatar.checkEvent("rtv_tabloidDropped"))
   {
      setMan();
   }
   else if(!char.avatar.checkItem(TABLOID_NUM))
   {
      showTabloid();
      char3._visible = false;
   }
   else
   {
      char3._visible = false;
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "I've gotta stock up on\nsnacks for Reality TV\nIsland tomorrow night!";
   char2.interaction = "chat";
   char2.q1 = "Nice store.";
   char2.a1 = "Do you realize you're shoppin'\nat the same grocery store\nBucky Lucas once shopped?";
   char2.q2 = "Who is Bucky Lucas?";
   char2.a2 = "Why, the first person voted\nout on the first season\nof Reality Island, of course!\nHe's, like, a major celebrity!";
   char2.q3 = "Um... can I buy some\nfood or something?";
   char2.a3 = "I ain't helpin' nobody\nwho don't know who\nBucky Lucas is!";
}
function setMan()
{
   char3.action("read");
   char3.avatar.head.eyes.pupils.gotoAndStop("down");
   char3.interaction = "phrase";
   char3.talkyText = "Reality TV Island is on in\nless than 24 hours! I gotta go!";
   char3.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char3.sayFunction = function()
   {
      char.avatar.completeEvent("rtv_tabloidDropped");
      _root.takeClick._visible = false;
      char3.avatar.item._visible = false;
      showTabloid();
      char3.clickClipTarget(exit);
      char3.isChar = true;
      char3.canRun = true;
      exit.targetFunction = function()
      {
         delete this.targetFunction;
         char3._visible = false;
         char3.isChar = false;
      };
   };
}
function showTabloid()
{
   tabloid._visible = true;
   tabloid.v = 0;
   tabloid.onEnterFrame = function()
   {
      this.accel = -this._rotation / 50;
      this.v += this.accel;
      this.v *= 0.9;
      this._rotation += this.v;
      if(this._y < baseGround - 5)
      {
         this._y += 0.5;
      }
      if(this.hitTest(char.hit))
      {
         delete this.onEnterFrame;
         this._visible = false;
         char.avatar.getItem(TABLOID_NUM);
         _root.pickedItem = TABLOID_NUM;
         _root.popup("getcard.swf");
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "random", undefined, "both");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 15162414, "open", 10, "freckles", 1, "mikesMarket", "mikesMarket", "SS", 1, 1, "mikesMarket", 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "open", "fisherman", "sideBurns", 1, 10, "dadChar1", "astroFarmer", 1, "tabloid", 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 478;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mikes Market";
roomNo = 240;
hasItems = false;
TABLOID_NUM = 150;
tabloid._visible = false;
_root.makeBackground();
_root.loadSceneChars(3);
