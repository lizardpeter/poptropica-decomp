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
   char1.createNPC(100, 200, 0, 0, "specific", 1, 1, 13806194, 16362008, "open", 53, 1, 1, "wwslouch01", "z_mass", "gsrathlet02", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.makeSumo();
   _root.nextFrame();
}
function init()
{
   sharedContent.makeZombie(char1);
   savedEF = char1.onEnterFrame;
   if(char.avatar.checkEvent("zombie_stunnedSumo"))
   {
      delete char1.zombieUpdater.onEnterFrame;
      delete char1.onEnterFrame;
      delete char1.onRollOver;
      delete char1.onPress;
      char1._visible = false;
      setupBlueberries();
   }
   else
   {
      blueberries.onRollOver = _root.useArrow;
      blueberries.onRelease = blueberryWarning;
      savedUpdater = char1.zombieUpdater.onEnterFrame;
      delete char1.zombieUpdater.onEnterFrame;
      delete char1.onRollOver;
      delete char1.onPress;
      yokoCharge();
   }
}
function init2()
{
   createEmptyMovieClip("shaker", getNextHighestDepth());
}
function yokoStand() /*: 2 */
{
   char.hurting = false;
   char1.action("stand");
   char1.charState = "stand";
   char1.onEnterFrame = function()
   {
      if(char._x < char1._x)
      {
         char1._xscale = char1.charScale;
      }
      else
      {
         char1._xscale = -char1.charScale;
      }
      if(char.charState == "stand")
      {
         char1.speed = 0;
         _loc1_ = Math.random();
         if(_loc1_ < 0.5)
         {
            yokoStomp();
         }
         else if(_loc1_ >= 0.5 && _loc1_ < 1)
         {
            yokoCharge();
         }
      }
      char1._x += char1.speed;
   };
}
function yokoCharge()
{
   char1.avatar.gotoAndPlay("standNinja");
   var wait = 0;
   char1.onEnterFrame = function()
   {
      wait++;
      if(wait > 12)
      {
         char1.action("run");
         char1.charState = "run";
         char1.speed = 0;
         var beenHit = false;
         var destOffset = randRange(1, 200);
         char1.onEnterFrame = function()
         {
            if(char1._xscale < 0)
            {
               if(char1._x < rightLimit - destOffset)
               {
                  char1.speed = 15;
               }
               else
               {
                  char1.speed = 0;
                  yokoStand();
               }
            }
            else if(char1._x > leftLimit + destOffset)
            {
               char1.speed = -15;
            }
            else
            {
               char1.speed = 0;
               yokoStand();
            }
            if(!beenHit)
            {
               if(char.hit.hitTest(char1))
               {
                  charHits++;
                  beenHit = true;
                  char.airControl = false;
                  char.mouseFollow = false;
                  _root.showSound("boom", char._x, char._y, 4);
                  char.hurting = true;
                  char.ground = baseGround;
                  char.jumping = true;
                  char.charState = "jump";
                  char.avatar.gotoAndPlay("hurt");
                  char.spin = -12;
                  char.vSpeed = -20;
                  if(char._x < char1._x)
                  {
                     char.speed = -20;
                  }
                  else
                  {
                     char.speed = 20;
                  }
               }
            }
            char1._x += char1.speed;
         };
      }
   };
}
function yokoStomp()
{
   _root.takeClick._visible = false;
   wait = 0;
   char1.onEnterFrame = function()
   {
      if(char1.charState == null)
      {
         yokoStand();
      }
   };
   shaker.onEnterFrame = function()
   {
      wait++;
      if(wait > 5 && wait < 7)
      {
         char1.action("stomp");
         _root.showSound("gr", char1._x, char1._y - 120);
      }
      if(wait > 20)
      {
         _root.showSound("boom", char1._x, char1._y + 30, 4);
         if(!char.jumping)
         {
            _root.showSound("boom", char._x, char._y, 4);
            char.hurting = true;
            char.ground = baseGround;
            char.jumping = true;
            char.charState = "jump";
            char.avatar.gotoAndPlay("hurt");
            char.spin = -12;
            char.vSpeed = -20;
            if(char._x < char1._x)
            {
               char.speed = -20;
            }
            else
            {
               char.speed = 20;
            }
         }
         shakeScene(10);
      }
   };
}
function shakeScene(s)
{
   shake = s;
   doShake = true;
   delete shaker.onEnterFrame;
   shaker.onEnterFrame = function()
   {
      if(shake <= 0)
      {
         delete shaker.onEnterFrame;
         return;
      }
      if(doShake)
      {
         _root.camera.scene._y = shake;
         doShake = false;
         shake--;
      }
      else
      {
         _root.camera.scene._y = 0;
         doShake = true;
      }
   };
}
function blueberryWarning()
{
   _root.manualSay(char, "I'll need to find\na way to stop this\ncrazed zombie first!");
}
function setupBlueberries()
{
   if(char.avatar.checkItem(blueberriesNum))
   {
      blueberries._visible = false;
   }
   else
   {
      blueberries.onRollOver = _root.useArrow;
      blueberries.onRelease = function()
      {
         char.avatar.getItem(blueberriesNum);
         _root.pickedItem = blueberriesNum;
         _root.popup("getcard.swf");
         delete blueberries.onRollOver;
         delete blueberries.onRelease;
         blueberries._visible = false;
      };
   }
}
function stunMonsterZombie()
{
   if(!char.avatar.checkEvent("zombie_stunnedSumo"))
   {
      char.avatar.completeEvent("zombie_stunnedSumo");
      setupBlueberries();
      delete char1.onEnterFrame;
      char1.onEnterFrame = savedEF;
      char1.zombieUpdater.onEnterFrame = savedUpdater;
      char1.maxLeft = -200;
      char1.maxRight = -198;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 460;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fruit Container";
roomNo = 750;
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
var savedUpdater;
var savedEF;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
