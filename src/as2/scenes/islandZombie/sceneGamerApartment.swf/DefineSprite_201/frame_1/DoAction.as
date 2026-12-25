function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 3941905, "casual", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", 1, "z_vidgme", "barpatron1");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1._xscale = -100;
   char1.avatar.gotoAndPlay("sitstart");
   if(!char.avatar.checkEvent("zombie_metGamer"))
   {
      panChar = char1;
      _root.takeClick._visible = true;
      _root.manualSay(char1, "Hey neighbor! Come chill!");
      char1.sayFunction = function()
      {
         panChar = char;
         _root.takeClick._visible = false;
         char.avatar.completeEvent("zombie_metGamer");
      };
   }
   if(!char.avatar.checkEvent("zombie_chattedGamer"))
   {
      char1.interaction = "chat";
      char1.q1 = "Wait, you’re not a zombie! Why didn’t\nyou leave during the evacuation?";
      char1.a1 = "Evacuate? No way! These\nzombies are the best thing\nthat ever happened to me!";
      char1.q2 = "Um... Huh?";
      char1.a2 = "The zombie apocalypse has given\nme a chance to finally hunker\ndown and play videogames all day.\nI’m having the time of my life!";
      char1.q3 = "How are you surviving?";
      char1.a3 = "Nothing but cheese curls and Valley\nRain soda. I am rocking hard, bud!";
      char1.askFunction3 = function()
      {
         char1.interaction = "phrase";
         char1.talkyText = "I’m so close to beating this level!\nIf you see any zombies out there, don’t\ntell them I’m here, OK? Be cool.";
         char.avatar.completeEvent("zombie_chattedGamer");
      };
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "I’m so close to beating this level!\nIf you see any zombies out there, don’t\ntell them I’m here, OK? Be cool.";
   }
   if(!char.avatar.checkItem(cameraNum))
   {
      item2.id = "hit";
      item2.item = cameraNum;
      item2.funcName = "itemHit";
      item2.onRollOver = _root.useArrow;
      item2.onRelease = function()
      {
         char.clickClipTarget(this);
         getFunction = function()
         {
            delete getFunction;
            _root.manualSay(char, "The flash on this camera\nmight come in handy.");
         };
      };
   }
   else
   {
      item2._visible = false;
   }
   if(!char.avatar.checkEvent("zombie_gotValleyRain"))
   {
      hitbtn.onRollOver = _root.useArrow;
      hitbtn.onRelease = function()
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
         this.targetFunction = function()
         {
            _root.popup("Zombie/trashsearch.swf", true, true);
            _root.takeClick._visible = false;
         };
      };
   }
   else
   {
      hitbtn._visible = false;
   }
   char1.avatar._y -= 33;
   char1.avatarStartY -= 33;
   hitbtn1.onRollOver = _root.useArrow;
   hitbtn1.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         _root.manualSay(char, "Blech, the milk's gone bad.");
      };
   };
   hitbtn2.onRollOver = _root.useArrow;
   hitbtn2.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         _root.manualSay(char, "He's got every video\ngame known to man!");
      };
   };
   enableGame();
   hitbtn3.onRollOver = _root.useArrow;
   hitbtn3.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         _root.manualSay(char, "No fire hazards here!");
      };
   };
}
function init2()
{
}
function getSodaPop()
{
   getFunction = function()
   {
      delete getFunction;
   };
   char.avatar.completeEvent("zombie_gotValleyRain");
   _root.avatar.FunBrain_so.data.zombieClueFrame = 4;
   _root.pickedItem = notebookNum;
   _root.popup("getcard.swf");
   hitbtn._visible = false;
   _root.savedClose();
   _root.popupClose._visible = false;
}
function enableGame()
{
   btnGame.onRollOver = _root.useArrow;
   btnGame.onRelease = clickFunc;
   btnGame.targetFunction = sayGame;
}
function sayGame()
{
   char1.sayFunction = function()
   {
      char.loadScene("Carrots");
   };
   _root.manualSay(char1, "It's a really fun game.\nTry it.");
}
function clickFunc()
{
   char.clickClipTarget(this);
}
baseGround = 540;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Gamer Apartment";
roomNo = 747;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
notebookNum = 706;
pamphletNum = 707;
mapNum = 708;
flashlightNum = 709;
carKeysNum = 710;
subwayPassNum = 711;
energyBoostNum = 712;
boltCuttersNum = 713;
lightBulbNum = 714;
cameraNum = 715;
keycardNum = 716;
cellPhoneNum = 717;
coffeeNum = 718;
blueberriesNum = 719;
medicalGunNum = 720;
superAntidote = 721;
medallionNum = 1032;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
loadSharedContent();
darkOverlay.lamp2.onEnterFrame = function()
{
   if(this._alpha > 90)
   {
      if(Math.random() * 10 < 1)
      {
         this._alpha -= random(20) + 20;
      }
   }
   else if(Math.random() * 5 < 1 && this._alpha < 100)
   {
      this._alpha = 100;
   }
};
