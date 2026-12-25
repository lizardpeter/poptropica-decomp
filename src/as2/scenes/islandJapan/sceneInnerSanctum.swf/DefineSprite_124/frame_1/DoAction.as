function startup()
{
   sizeGuide._visible = false;
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(3);
   hideFires();
}
function doPhase1()
{
   _root.takeClick._visible = true;
   panChar = char1;
   char1.sayFunction = function()
   {
      delete char1.sayFunction;
      panChar = char;
      _root.takeClick._visible = false;
      _root.camera.scene.ropeHit.starHit = true;
      _root.camera.scene.ropeHit.starHitFunction = hitCage;
   };
   _root.manualSay(char1, "Touch me and your\nfriends will be locked\nup forever. I've hidden\nthe key in a place\nyou'll never find!");
}
function hitCage() /*: 5 */
{
   _root.takeClick._visible = true;
   _root.camera.scene.ropeHit.starHit = false;
   var escapeCage = function()
   {
      _root.takeClick._visible = true;
      char2.clickClipTarget(runTarget1);
      char3.clickClipTarget(runTarget2);
      cage.door.play();
      char3.isMasked = true;
      char2.isMasked = true;
      char3.swapDepths(_root.camera.scene.getNextHighestDepth());
      char2.swapDepths(_root.camera.scene.getNextHighestDepth());
   };
   caurina.transitions.Tweener.addTween(cage, {_y: 164, time: 0.35, transition: "easeOutSine"});
   var counter = 0;
   cage.onEnterFrame = function()
   {
      if(char2._y >= 640)
      {
         escapeCage();
         cage.onEnterFrame = function()
         {
            if(counter > 31)
            {
               doPhase2();
               delete cage.onEnterFrame;
            }
            else
            {
               counter++;
            }
         };
      }
   };
   char2.ground = 641;
   char3.ground = 641;
}
function doPhase2()
{
   _root.takeClick._visible = true;
   char.sayFunction = function()
   {
      char1.sayFunction = function()
      {
         char.sayFunction = function()
         {
            char1.sayFunction = function()
            {
               char.sayFunction = function()
               {
                  _root.manualSay(char1, "Red dragon, smite my enemies!");
                  char1.sayFunction = function()
                  {
                     setTimeout(startDragonAttack, 750);
                     char1.action("salute");
                     delete char1.sayFunction;
                  };
               };
               char1.avatar.loadPart("item", "wandOfDianthus");
               _root.manualSay(char, "No!");
            };
            _root.manualSay(char1, "Why, with this Wand,\nI can do anything I want!");
         };
         _root.manualSay(char, "Don't do anything foolish.");
      };
      _root.manualSay(char1, "I don't think so.");
   };
   ropeBreakTarget.targetFunction = function()
   {
      delete ropeBreakTarget.targetFunction;
      char._xscale = -char.charScale;
      _root.manualSay(char, "Now we've got you\nsurrounded. You're\ncoming with me.");
   };
   char.clickClipTarget(ropeBreakTarget);
}
function startDragonAttack()
{
   delete char1.sayFunction;
   fx.FullScreen.shake(true, _root.camera.scene, [-8, 8], 0.1);
   setTimeout(asteroidShower, 1500);
   setTimeout(showFires, 3000);
}
function hideFires()
{
   var _loc1_ = undefined;
   for(var _loc2_ in fireContainer)
   {
      _loc1_ = fireContainer[_loc2_];
      _loc1_._xscale = _loc1_._yscale = 0;
   }
}
function doAction(char)
{
   char.action("salute");
}
function shogunResponse()
{
   delete char2.sayFunction;
   char1.sayFunction = function()
   {
      char2.sayFunction = function()
      {
         panChar = char1;
         char1.sayFunction = function()
         {
            char1.sayFunction = function()
            {
               char1.avatar.loadPart("item", 1);
               char2.avatar.loadPart("item", "wandOfDianthus");
               panChar = char2;
               char2.sayFunction = function()
               {
                  char3.sayFunction = function()
                  {
                     char2.sayFunction = function()
                     {
                        leaveScene();
                     };
                     setTimeout(doAction, 250, char2);
                     _root.manualSay(char2, "Please!");
                  };
                  _root.manualSay(char3, "One more word!");
               };
               setTimeout(doAction, 250, char2);
               _root.manualSay(char2, "Put. Out. The. Fire.");
               char2.avatar.head.mouth.gotoAndStop("MTHjack");
               char3.avatar.head.mouth.gotoAndStop("MTHjack");
            };
            char1._xscale = -100;
            _root.manualSay(char1, "Save me, gaijin!");
         };
         _root.manualSay(char1, "I...I...                 ");
      };
      panChar = char2;
      _root.manualSay(char2, "Give us the wand!\nWe can put out the\nfire, but you have\nto trust us!");
   };
   panChar = char1;
   setTimeout(doAction, 250, char1);
   _root.manualSay(char1, "Out, fire! Out!\nI command you!");
}
function leaveScene() /*: 6 */
{
   var _loc2_ = function() /*: 4 */
   {
      var _loc1_ = ["Mtfuji", 122, 1857];
      char.exitRoom({desc: _loc1_, island: "Japan"});
   };
   char.warp(false, Delegate.create(this, _loc2_));
   char2.warp(false);
   char3.warp(false);
}
function showFires()
{
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   for(var _loc8_ in fireContainer)
   {
      _loc2_ = fireContainer[_loc8_];
      if(String(_loc2_._name).indexOf("big") > -1)
      {
         caurina.transitions.Tweener.addTween(_loc2_, {delay: utils.Utils.getRandomNumber(0, 0.5), _xscale: 70, _yscale: 70, time: 2});
      }
      else
      {
         _loc3_ = utils.Utils.getRandomNumber(60, 80);
         caurina.transitions.Tweener.addTween(_loc2_, {delay: utils.Utils.getRandomNumber(0.5, 1.75), _xscale: _loc3_, _yscale: _loc3_, time: 2});
      }
   }
   char1.sayFunction = function()
   {
      char2.sayFunction = shogunResponse;
      panChar = char2;
      _root.manualSay(char2, "The fury of the Red Dragon\nis beyond anyone's control!");
   };
   char1.avatar.meanEyes();
   _root.manualSay(char1, "What is happening!? I\nsaid smite my enemies!");
}
function initChars()
{
   function loadSharedContent()
   {
      createEmptyMovieClip("sharedContent", getNextHighestDepth());
      sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
   }
   char.createBackPlayer();
   char.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16105299, "open", 2, 1, 1, "MTHannie", "MTHkimono04", "MTHkimono04", 1, 1, "camera", 1);
   char2.avatar.nextFrame();
   char2.interaction = "none";
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4664853, "open", 17, "", "MTHjack", "MTHjack", "MTHkimono05", "MTHkimono05", "MTHjack", 1, "MTHjack", 1);
   char3.avatar.nextFrame();
   char3.interaction = "none";
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 2500134, "casual", "MTHshogunCasual", "MTHshogunCasual", "MTHshogunCasual", "MTHshogunCasual", "MTHshogunCasual", "MTHshogunCasual", 1, "katana2", "MTHshogunCasual", 1);
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "You're no match\nfor my power!";
   loadSharedContent();
   gardenBookNum = 300;
   frogBookNum = 301;
   glassesNum = 302;
   kimonoNum = 303;
   grapplingHookNum = 304;
   throwingStarsNum = 305;
   smokeBombsNum = 306;
   ninjaOutfitsNum = 307;
   boStaffNum = 308;
   shukoNum = 309;
   bonsaiScissorNum = 310;
   rottenFishNum = 311;
   amuletNum = 312;
   mortarNum = 313;
   parchmentNum = 314;
   bettingSlipNum = 315;
   haikuNum = 316;
   passportNum = 317;
   medalNum = 1019;
}
function init()
{
}
function init2()
{
   char._xscale = -char.charScale;
   this.onEnterFrame = function()
   {
      if(char._x > 1000)
      {
         doPhase1();
         char.clickClipTarget(ropeBreakTarget);
         this.onEnterFrame = Delegate.create(this, checkShogunHits);
      }
   };
   char.enemyHit = function(hitClip, hitSpin, hitVSpeed, hitSpeed, comicSound) /*: 8 7 5 4 3 6 */
   {
      if(!this.hurting)
      {
         hitClip.chooseTarget();
         this.hurting = true;
         this.ground = 720;
         this.jumping = true;
         this.charState = "jump";
         this.avatar.gotoAndPlay("hurt");
         this.spin = hitSpin;
         this.vSpeed = hitVSpeed;
         this.speed = hitSpeed;
         _root.showSound(comicSound, this._x, this._y - 50);
      }
   };
}
function checkShogunHits()
{
   if(!gPlayerHit)
   {
      if(char._x > 1478)
      {
         gPlayerHit = true;
         char1.action("attack");
         setTimeout(charAttacked, 300);
      }
   }
}
function charAttacked()
{
   gPlayerHit = false;
   char.enemyHit(char1, -8, -15, -15, "whack");
}
function asteroidShower()
{
   var xBoost = 1.1;
   var yBoost = 1.05;
   gAsteroids = new fx.Asteroids(_root.navBar, 8, gBoxOffset, _root.camera.scene, "externalAssets/lava.swf");
   gAsteroids.allowExplosions(false);
   gAsteroidsClip = gAsteroids.getMC();
   gCameraX = _root.camera._x;
   gCameraY = _root.camera._y;
   gAsteroidsClip.onEnterFrame = function()
   {
      gAsteroids.update((gCameraX - _root.camera._x) * xBoost, (gCameraY - _root.camera._y) * yBoost);
      gCameraX = _root.camera._x;
      gCameraY = _root.camera._y;
   };
}
var baseGround = char._y + 100;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Inner Sanctum";
var roomNo = 458;
var gBoxOffset = 350;
var gAsteroids;
var gAsteroidsClip;
var gCameraX;
var gCameraY;
startup();
var gPlayerHit = false;
