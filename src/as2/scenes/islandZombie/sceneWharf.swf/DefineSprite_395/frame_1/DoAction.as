function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(numChars);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   for(i = 1; i <= numChars - 1; i++)
   {
      charZombie = this["char" + i];
      charZombie.createNPC(200, 200, 0, 0, "random", undefined, both);
      charZombie.avatar.nextFrame();
   }
   char10.createNPC(0, 0, 0, 0, "specific", 1, 1, 16760231, 5323563, 3, 355, "z_survivalist", "z_survivalist", "z_survivalist", "z_survivalist", "pvampire_girl02", 1, 1, "z_survivalist", 1);
   char10.avatar.nextFrame();
   char10.interaction = "phrase";
   _root.nextFrame();
}
function init()
{
   fruitPlat.id = "nohit";
   fruitDoor._visible = false;
   fruitContainer._visible = false;
   survivalDoor._visible = false;
   doorHandle._visible = false;
   for(i = 1; i <= numChars - 1; i++)
   {
      charZombie = this["char" + i];
      sharedContent.makeZombie(charZombie);
   }
   if(char.avatar.checkEvent("zombie_spokeToSurvivalist"))
   {
      if(char.avatar.checkItem(keycardNum) || char.avatar.checkEvent("zombie_usedKeycard"))
      {
         char10.talkyText = "I’ll cover you, soldier.\nI’ll shine a spotlight to let\nyou climb the shipping containers.";
      }
      else
      {
         char10.talkyText = "Any luck finding\nsome fresh coffee?";
      }
   }
   else
   {
      char10._visible = false;
      delete char10.onPress;
      delete char10.onEnterFrame;
      delete char10.onRollOver;
   }
   sharedContent.addZombieLight(darkOverlay.spotlight);
   if(char.avatar.checkItem(medallionNum))
   {
      char10._visible = false;
      delete char10.onPress;
      delete char10.onEnterFrame;
      delete char10.onRollOver;
   }
   else if(char.avatar.checkEvent("zombie_containerRetrieved"))
   {
      survivalDoor._visible = true;
      survivalContainer.gotoAndStop(2);
      setupFruitContainer();
      startSpotlight();
   }
   else if(char.avatar.checkEvent("zombie_spokeToSurvivalist"))
   {
      survivalDoor._visible = true;
      survivalContainer.gotoAndStop(2);
      startSpotlight();
   }
   else
   {
      doorHandle._visible = true;
      doorHandle.onRollOver = _root.useArrow;
      doorHandle.onPress = function()
      {
         survivalContainer.gotoAndStop(2);
         survivalDoor._visible = true;
         delete this.onRollOver;
         delete this.onPress;
      };
   }
}
function init2()
{
}
function spotlightEF()
{
   switch(lightStage)
   {
      case 1:
         if(char.currentHit == p0 || char.currentHit == p1 || char.currentHit == p2 || char.currentHit == p3)
         {
            startStage2();
         }
         break;
      case 2:
         if(char.currentHit == p2)
         {
            startStage3();
         }
         break;
      case 3:
         if(char.currentHit == p5 || char.currentHit == p6)
         {
            startStage4();
         }
         else if(char._y > p4._y + 100)
         {
            returnSpotToStart();
         }
         break;
      case 4:
         if(char.currentHit == p7)
         {
            startStage5();
         }
         else if(char._y > p4._y + 100)
         {
            returnSpotToStart();
         }
         break;
      case 5:
         if(char.currentHit == p8 || char.currentHit == p9)
         {
            startStage6();
         }
         else if(char._y > p9._y + 100)
         {
            returnSpotToStart();
         }
         break;
      case 6:
         if(char.currentHit == p11)
         {
            startStage7();
         }
         else if(char._y > p9._y + 100)
         {
            returnSpotToStart();
         }
         break;
      case 7:
         if(char.currentHit == p12 || char.currentHit == p13 || char.currentHit == p14 || char.currentHit == p15)
         {
            startStage8();
         }
         else if(char._y > p19._y + 100)
         {
            returnSpotToStart();
         }
         break;
      case 8:
         if(char.currentHit == p17 || char.currentHit == p18)
         {
            startStage9();
         }
         else if(char._y > p19._y + 100)
         {
            returnSpotToStart();
         }
         break;
      case 9:
         if(char.currentHit == p18 || char.currentHit == p19)
         {
            startStage10();
         }
         else if(char._y > p19._y + 100)
         {
            returnSpotToStart();
         }
      case 10:
         if(char._y > p19._y + 100)
         {
            returnSpotToStart();
         }
         break;
   }
}
function startSpotlight() /*: 6 */
{
   spotlight.onEnterFrame = spotlightEF;
   lightStage = 1;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 100, time: 0.5, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 100, _yscale: 100, time: 0.5, delay: 0, transition: "easeInOutSine"});
}
function startStage2() /*: 6 */
{
   lightStage = 2;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 112, time: 0.75, delay: 0.2, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 112, _yscale: 117, time: 0.75, delay: 0.2, transition: "easeInOutSine"});
}
function startStage3() /*: 6 */
{
   lightStage = 3;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 106, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 106, _yscale: 186, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage4() /*: 6 */
{
   lightStage = 4;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 114, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 114, _yscale: 186, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage5() /*: 6 */
{
   lightStage = 5;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 129, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 129, _yscale: 149, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage6() /*: 6 */
{
   lightStage = 6;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 132, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 132, _yscale: 160, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage7() /*: 6 */
{
   lightStage = 7;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 162, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 162, _yscale: 129, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage8() /*: 6 */
{
   lightStage = 8;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 180, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 180, _yscale: 109, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage9() /*: 6 */
{
   lightStage = 9;
   caurina.transitions.Tweener.addTween(spotlight, {_rotation: 206, time: 0.75, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(darkOverlay.spotlight, {_rotation: 206, _yscale: 118, time: 0.75, delay: 1, transition: "easeInOutSine"});
}
function startStage10()
{
   lightStage = 10;
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         if(wait < 52)
         {
            spotlight._rotation++;
            darkOverlay.spotlight._rotation = spotlight._rotation;
            darkOverlay.spotlight._yscale += 1.4;
         }
         else
         {
            delete this.onEnterFrame;
         }
      }
   };
}
function returnSpotToStart()
{
   lightStage = 1;
   caurina.transitions.Tweener.removeAllTweens();
   var tempNum = spotlight._rotation;
   var rotationSet = false;
   var yscaleSet = false;
   spotlight.onEnterFrame = function()
   {
      if(tempNum > 100)
      {
         tempNum -= 5;
         spotlight._rotation = tempNum;
         darkOverlay.spotlight._rotation = tempNum;
      }
      else
      {
         tempNum = 100;
         spotlight._rotation = tempNum;
         darkOverlay.spotlight._rotation = tempNum;
         rotationSet = true;
      }
      if(darkOverlay.spotlight._yscale > 100)
      {
         darkOverlay.spotlight._yscale -= 5;
      }
      else
      {
         darkOverlay.spotlight._yscale = 100;
         yscaleSet = true;
      }
      if(yscaleSet && rotationSet)
      {
         spotlight.onEnterFrame = spotlightEF;
      }
   };
}
function runCraneComplete()
{
   char.avatar.completeEvent("zombie_containerRetrieved");
   setupFruitContainer();
   _root.closePopup();
   var wait = 0;
   _root.takeClick._visible = true;
   fruitContainer.onEnterFrame = function()
   {
      wait++;
      if(wait == 15)
      {
         panChar = fruitContainer;
      }
      if(wait > 120)
      {
         panChar = char;
         _root.takeClick._visible = false;
         delete this.onEnterFrame;
      }
   };
}
function setupFruitContainer()
{
   fruitDoor._visible = true;
   fruitPlat.id = "hit";
   fruitContainer._visible = true;
}
function useCoffee()
{
   if(!char.avatar.checkItem(keycardNum) && !char.avatar.checkEvent("zombie_usedKeycard"))
   {
      if(Math.abs(char._x - char10._x) < 300 && Math.abs(char._y - char10._y) < 200)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(charTarget);
         charTarget.targetFunction = function()
         {
            char._xscale = -100;
            _root.pickedItem = coffeeNum;
            _root.giveTarget = char10;
            _root.popup("givecard.swf");
            char10.giveFunction = function()
            {
               _root.manualSay(char10, "At last, fresh coffee!");
               char10.sayFunction = function()
               {
                  _root.manualSay(char10, "Now that I know you’re\nnot a government stooge,\ncheck out what I found outside.");
                  char10.sayFunction = function()
                  {
                     char.avatar.getItem(keycardNum);
                     char.avatar.deleteItem(coffeeNum);
                     _root.pickedItem = keycardNum;
                     _root.popup("getcard.swf");
                     _root.manualSay(char10, "It’s the key to the\nshipyard’s computer network!");
                     char10.sayFunction = function()
                     {
                        _root.manualSay(char10, "Who knows how deep\nthe rabbit hole goes…");
                        char10.sayFunction = function()
                        {
                           this.talkyText = "I’ll cover you, soldier.\nI’ll shine a spotlight to let\nyou climb the shipping containers.";
                           _root.takeClick._visible = false;
                           delete this.sayFunction;
                        };
                     };
                  };
               };
            };
         };
      }
      else
      {
         _root.manualSay(char, "Bleh!\nThis coffee is\ntoo strong!");
      }
   }
   else
   {
      _root.manualSay(char, "Bleh!\nThis coffee is\ntoo strong!");
   }
}
function useKeycard()
{
   if(char.currentHit == p19)
   {
      if(!char.avatar.checkEvent("zombie_usedKeycard"))
      {
         char.avatar.completeEvent("zombie_usedKeycard");
         char.avatar.deleteItem(keycardNum);
         _root.manualSay(char, "It works!");
      }
      else
      {
         _root.manualSay(char, "No need to use this\nright now.");
      }
   }
   else
   {
      _root.manualSay(char, "No need to use this\nright now.");
   }
}
baseGround = 1703;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Wharf";
roomNo = 743;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var lightStage = 0;
var numChars = 10;
controls.onRollOver = _root.useArrow;
controls.onPress = function()
{
   _root.popup("Zombie/touchscreen.swf", true, true);
};
