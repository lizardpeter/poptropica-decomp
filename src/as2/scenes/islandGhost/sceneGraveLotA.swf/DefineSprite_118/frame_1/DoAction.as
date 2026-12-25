function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16106580, "open", 1, "MTHscaredSumo", 1, "dinerWaitress", "miner1", "skullPirate3", 1, 1, "blueBlazer", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 6184576, 0, "squint", "Gboater", 1, "Gcloaked", "Gboater", "Gcloaked", "Gcloaked", "Gcloaked", "rose", 1, 1);
   char2.avatar.nextFrame();
   char2._visible = false;
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 6184576, 0, "squint", "Gboater", 1, "Gcloaked", "Gboater", "Gcloaked", "Gcloaked", "Gcloaked", "rose", 1, 1);
   char3.avatar.nextFrame();
   char3._visible = false;
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 10066329, "open", "Gfiona", "freckles", "Gcrone", "Ginnkw", "Gcrone", "Gcrone", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char4.checkHits = true;
   char4.baseGround = baseGround;
   char4._visible = false;
   char4.phantom(40, 16751052);
   char5.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16046256, 8280105, "casual", "wwGambler", "beardShort2", 1, "prisoner4", "prisoner1", "mtPoliceman", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char5.checkHits = true;
   char5.baseGround = baseGround;
   char5._visible = false;
   char5.phantom(40, 3394662);
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 5257770, "squint", "rat", "grandpa", "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char6.avatar.nextFrame();
   char6.checkHits = true;
   char6.baseGround = baseGround;
   char6._visible = false;
   char6.phantom(40, 13408767);
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 5257770, "casual", "rat", "shadow2", "Glighthouse", "Sears6", "Glighthouse", "policeman", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char7.checkHits = true;
   char7.baseGround = baseGround;
   char7._visible = false;
   char7.phantom(40, 3342335);
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 5191721, "casual", 5, 1, 1, "Gvaliant", "Gvaliant", "mtTwain", 1, 1, 1, 1);
   char8.avatar.nextFrame();
   char8.checkHits = true;
   char8.baseGround = baseGround;
   char8._visible = false;
   char8._xscale = -100;
   char8.phantom(40);
   _root.nextFrame();
}
function init()
{
   rose._visible = false;
   ladderHit._visible = false;
   if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      ground.gotoAndStop("night");
      tomb.gotoAndStop("night");
      fiona.gotoAndStop("night");
      sharedContent.turnToNight();
   }
   else
   {
      ground.gotoAndStop("dusk");
      tomb.gotoAndStop("dusk");
      fiona.gotoAndStop("dusk");
   }
   if(char.avatar.checkEvent("ghost_readMicrofilm") && !char.avatar.checkEvent("ghost_openedCatacombs"))
   {
      tomb.gotoAndStop("reveal");
      tombHit.onEnterFrame = function()
      {
         if(this.hitTest(_root.camera.scene.char))
         {
            if(sawOpenTomb == false)
            {
               _root.manualSay(char, "That doesn't look right.\nWhy wouldn't the grave be sealed?");
               sawOpenTomb = true;
            }
            tomb.lid.onRollOver = _root.useArrow;
            tomb.lid.onRelease = function()
            {
               _root.takeClick._visible = true;
               char.clickClipTarget(lidTarg);
               char.reachedTargetFunction = PushLid;
            };
         }
         else
         {
            delete tomb.lid.onRollOver;
            delete tomb.lid.onRelease;
         }
      };
   }
   else if(char.avatar.checkEvent("ghost_openedCatacombs"))
   {
      tomb.gotoAndStop("reveal");
      tomb.lid.gotoAndStop("open");
      tomb.ladder.gotoAndStop("open");
      ladderHit._visible = true;
   }
   gateExit.targetFunction = function()
   {
      char.avatar.FunBrain_so.data.ghostMazeLoc = 1;
      char.exitRoom(gateExit);
   };
   latterHit.targetFunction = function()
   {
      char.avatar.FunBrain_so.data.ghostMazeLoc = 1;
      char.exitRoom(gateExit);
   };
}
function init2()
{
   delete char1.onRollOver;
   delete char1.onPress;
   delete char2.onRollOver;
   delete char2.onPress;
   delete char3.onRollOver;
   delete char3.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
   delete char5.onRollOver;
   delete char5.onPress;
   delete char6.onRollOver;
   delete char6.onPress;
   delete char7.onRollOver;
   delete char7.onPress;
   delete char8.onRollOver;
   delete char8.onPress;
   if(!char.avatar.checkEvent("ghost_spokenToGraveLady") && !_root.char.avatar.checkItem(374) && !char.avatar.checkEvent("ghost_readMicrofilm") && !_root.char.avatar.checkItem(391))
   {
      ActivateLadyDialog();
   }
   else if(_root.char.avatar.checkItem(374) && !_root.char.avatar.checkItem(391) && !char.avatar.checkEvent("ghost_readMicrofilm") && !_root.char.avatar.checkItem(391))
   {
      ActivateLadyDialog2();
   }
   else
   {
      char1._visible = false;
   }
   if(!char.avatar.checkEvent("ghost_trickGround"))
   {
      trickGroundHit.onEnterFrame = function()
      {
         if(this.hitTest(_root.camera.scene.char))
         {
            _root.char.avatar.completeEvent("ghost_trickGround");
            ground._visible = false;
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      ground._visible = false;
   }
   if(char.avatar.checkEvent("ghost_chasingCloakedFigure") && !_root.char.avatar.checkItem(medalNum))
   {
      char3._visible = true;
      char3.checkHits = true;
      char3.baseGround = baseGround;
      chaseHit.onEnterFrame = function()
      {
         if(this.hitTest(_root.camera.scene.char))
         {
            delete this.onEnterFrame;
            char3.canRun = true;
            char3.maxSpeed = char3.runMaxSpeed;
            char3.clickClipTarget(chaseTarg);
            char3.reachedTargetFunction = function()
            {
               char3.clickClipTarget(chaseTarg2);
               char3.reachedTargetFunction = function()
               {
                  char3.clickClipTarget(charTarg);
                  char3.reachedTargetFunction = function()
                  {
                     _global.setTimeout(Delegate.create(this, ActivateEndingSequence), 800);
                  };
               };
            };
         }
      };
   }
   else if(_root.char.avatar.checkItem(medalNum))
   {
      fiona.gotoAndStop("reveal");
      fiona.scraps._visible = false;
      fiona.flowers.gotoAndStop(25);
   }
}
function UseCamera()
{
   _root.trc("USE CAMERA!");
   _root.popup("Ghost/camera.swf", true, false, true);
}
function ActivateEndingSequence()
{
   char3._xscale = 100;
   chaseEndTarg.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.char))
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char.clickClipTarget(chaseTarg2);
         char.reachedTargetFunction = function()
         {
            char._xscale = -100;
            _root.manualSay(char3, "Be gone, mortal!");
            char3.sayFunction = function()
            {
               _root.manualSay(char, "We'll see who's mortal!");
               char.sayFunction = function()
               {
                  _root.camera.scene.char.avatar.loadPart("item", "saltShaker");
                  char.action("throw");
                  savedCharEOF = char.onEnterFrame;
                  this.onEnterFrame = function()
                  {
                     if(char.charState == null || char.charState == "stand" || char.avatar._currentframe < 10)
                     {
                        delete this.onEnterFrame;
                        _root.camera.scene.char.avatar.loadPart("item", 1);
                        _root.manualSay(char3, "Aaaaa! That stings!");
                        char3.avatar.createSpecificParts(1, "undefined", 14601384, 6710886, "casual", "Gcrone", "MTHbasho", "MTnyReporter", "MTtownie02", "Gcloaked", "Gcloaked", "Gcloaked", "rose", 1, 1);
                        char3.avatar.setParts();
                        char3.action("grief");
                        char3.sayFunction = function()
                        {
                           _root.manualSay(char, "The Magistrate!");
                           char.sayFunction = function()
                           {
                              _root.manualSay(char3, "Yes, I am!\nAnd with my authority I command\nyou to leave this place.");
                              char3.sayFunction = function()
                              {
                                 _root.manualSay(char, "You must answer for your crimes.\nYou're responsible for a forged note\nthat sent Valiant Lovejoy to his death!");
                                 char.sayFunction = function()
                                 {
                                    _root.manualSay(char3, "It's true, I confess!\nOnly with my best friend gone\ncould I woo my dear Fiona.");
                                    char3.sayFunction = function()
                                    {
                                       _root.manualSay(char3, "But her heart belonged to Valiant Alone.\nShe rejected me and died shortly after,\n waiting for her love to return.");
                                       char3.sayFunction = function()
                                       {
                                          _root.manualSay(char, "Fiona... is dead?!");
                                          char.sayFunction = function()
                                          {
                                             _root.manualSay(char3, "For nearly fifty years I've visited her grave,\n leaving a rose as a token of\npenitence for my terrible deed.");
                                             char3.sayFunction = function()
                                             {
                                                _root.manualSay(char3, "But I can never forgive myself.");
                                                char3.sayFunction = function()
                                                {
                                                   char3.action("cry");
                                                   fiona.gotoAndStop("reveal");
                                                   _global.setTimeout(Delegate.create(this, ActivateEndingSequence2), 4000);
                                                };
                                             };
                                          };
                                       };
                                    };
                                 };
                              };
                           };
                        };
                     }
                  };
               };
            };
         };
      }
   };
}
function ActivateEndingSequence2() /*: 6 */
{
   char4._visible = true;
   char4.clickClipTarget(fionaTarg);
   panChar = char4;
   char4.reachedTargetFunction = function() /*: 6 */
   {
      char3._xscale = -100;
      char5._visible = true;
      char5.clickClipTarget(counterTarg);
      char6._visible = true;
      char6.clickClipTarget(wardenTarg);
      char7._visible = true;
      char7.clickClipTarget(lightTarg);
      char7.reachedTargetFunction = function() /*: 6 */
      {
         _root.manualSay(char4, "Henry, your crime deprived so many\nsouls of rest.  We thank you for your\nconfession and forgive you.");
         char4.sayFunction = function() /*: 6 */
         {
            _root.manualSay(char4, "Perhaps we can all find peace now.");
            char4.sayFunction = function() /*: 6 */
            {
               delete char4.sayFunction;
               char8._visible = true;
               panChar = char8;
               char3._xscale = 100;
               char._xscale = 100;
               _root.manualSay(char8, "Fiona, I have returned!");
               char8.sayFunction = function() /*: 6 */
               {
                  delete char8.sayFunction;
                  panChar = char4;
                  char4.clickClipTarget(loveTarg);
                  char4.reachedTargetFunction = function() /*: 6 */
                  {
                     _root.manualSay(char4, "Valiant, I never lost hope!");
                     char4.sayFunction = function() /*: 6 */
                     {
                        _root.manualSay(char4, "Now let us rest.");
                        char4.sayFunction = function() /*: 5 */
                        {
                           delete char4.sayFunction;
                           _global.setTimeout(Delegate.create(this, CheckAward), 5000);
                           com.greensock.TweenLite.to(char4, 3, {_alpha: 0, onComplete: Award});
                           com.greensock.TweenLite.to(char8, 3, {_alpha: 0});
                           char5._visible = false;
                           char6._visible = false;
                           char7._visible = false;
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function CheckAward()
{
   if(awarded == false)
   {
      Award();
   }
}
function Award()
{
   awarded = true;
   panChar = char;
   char._xscale = -100;
   _root.manualSay(char3, "Thank you for helping\n us find peace.");
   char3.sayFunction = function()
   {
      char.onEnterFrame = savedCharEOF;
      _root.takeClick._visible = false;
      delete char3.sayFunction;
      char.avatar.getItem(medalNum);
      _root.pickedItem = medalNum;
      _root.popup("congrats.swf");
   };
}
function PushLid()
{
   delete tombHit.onEnterFrame;
   delete char.reachedTargetFunction;
   delete tomb.lid.onRollOver;
   delete tomb.lid.onRelease;
   savedCharEOF = char.onEnterFrame;
   char._xscale = -100;
   char.avatar.gotoAndPlay("push");
   char.onEnterFrame = function()
   {
      char._x += 2.5;
   };
   tomb.lid.play();
   char.avatar.completeEvent("ghost_openedCatacombs");
}
function StopPushingLid()
{
   char.onEnterFrame = savedCharEOF;
   char.avatar.gotoAndPlay("stand");
   _root.takeClick._visible = false;
   _root.manualSay(char, "Oops...");
   ladderHit._visible = true;
}
function ActivateLadyDialog()
{
   ladyHitTarg.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.char))
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char.clickClipTarget(pictureTarg);
         char1.clickClipTarget(ladyTarg1);
         char.reachedTargetFunction = function()
         {
            char._xscale = -100;
            _root.manualSay(char1, "Oh, I thought he'd\narrived early tonight.");
            char1.sayFunction = function()
            {
               _root.manualSay(char, "Who?");
               char.sayFunction = function()
               {
                  _root.manualSay(char1, "The Cloaked Spirit, of course!");
                  char1.sayFunction = function()
                  {
                     _root.manualSay(char1, "He comes at night and leaves\na red rose on the grave\nbeneath the willow tree.");
                     char1.sayFunction = function()
                     {
                        delete char1.sayFunction;
                        delete char.sayFunction;
                        delete char.reachedTargetFunction;
                        char.avatar.completeEvent("ghost_spokenToGraveLady");
                        char1.reachedTargetFunction = function()
                        {
                           char1._xscale = 100;
                           delete char1.reachedTargetFunction;
                        };
                        char1.clickClipTarget(ladyTarg2);
                        _root.takeClick._visible = false;
                     };
                  };
               };
            };
         };
      }
   };
}
function ActivateLadyDialog2()
{
   ladyHitTarg.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.char))
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char.clickClipTarget(pictureTarg);
         char1.clickClipTarget(ladyTarg1);
         char.reachedTargetFunction = function()
         {
            char._xscale = -100;
            _root.manualSay(char1, "The Cloaked Spirit should\nbe here any second.\nWe'd better hide.");
            char1.sayFunction = function()
            {
               char.clickClipTarget(charTarg2);
               char1.clickClipTarget(ladyTarg2);
               char.reachedTargetFunction = function()
               {
                  char._xscale = 100;
                  _root.manualSay(char1, "Shh...I hear footsteps!\nI really wish I'd brought my camera.");
                  char1.sayFunction = function()
                  {
                     delete char1.sayFunction;
                     EnterCloakedFigure();
                  };
               };
               char1.reachedTargetFunction = function()
               {
                  char1._xscale = 100;
               };
            };
         };
      }
   };
}
function EnterCloakedFigure()
{
   char2._visible = true;
   char2.avatar.gotoAndPlay("walk");
   char2.swapDepths(this.getNextHighestDepth());
   panChar = char2;
   savedGhostEOF = char2.onEnterFrame;
   char2.onEnterFrame = function()
   {
      char2._x -= 4;
      if(Math.abs(char2._x - 1960) < 4)
      {
         delete char2.onEnterFrame;
         char2.avatar.gotoAndStop("stand");
         DepositeRose();
      }
   };
}
function EnterCloakedFigure2()
{
   delete char2.onEnterFrame;
   char2.checkHits = false;
   delete char2.baseGround;
   char2._xscale = 100;
   char2.avatar.gotoAndPlay("walk");
   char2.swapDepths(this.getNextHighestDepth());
   char2._y = 400;
   char2._x = 2664;
   panChar = char2;
   char2._visible = true;
   char2.avatar.gotoAndPlay("walk");
   char2.onEnterFrame = function()
   {
      char2._x -= 4;
      if(Math.abs(char2._x - 1960) < 4)
      {
         delete char2.onEnterFrame;
         char2.avatar.gotoAndStop("stand");
         _global.setTimeout(Delegate.create(this, SecondCameraChance), 1500);
      }
   };
}
function DepositeRose()
{
   _global.setTimeout(Delegate.create(this, CameraOnPlayer), 1500);
   ActivateScareHit();
   sharedContent.showGadgetAlert("camera");
   useCamera = true;
}
function placeFunction()
{
   _root.trc("PLACE ROSE");
   char2.avatar.itemFrame = 1;
   char2.avatar.setParts();
   rose._visible = true;
   _global.setTimeout(Delegate.create(this, CameraOnPlayer), 1500);
   ActivateScareHit();
   useCamera = true;
}
function ActivateScareHit()
{
   ghostScareTarg.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.char))
      {
         sharedContent.removeGadgetAlert();
         ScareGhost();
         useCamera = false;
         delete this.onEnterFrame;
      }
   };
}
function SecondCameraChance()
{
   _root.manualSay(char1, "Psst...do you have a camera?");
   useCamera = true;
   sharedContent.showGadgetAlert("camera");
   CameraOnPlayer();
}
function CameraOnPlayer()
{
   _root.takeClick._visible = false;
   panChar = char;
}
function ResetHide()
{
   panChar = char1;
   _root.manualSay(char1, "Hey! You scared him off!");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Come back here and hide\nmaybe he will return.");
      char1.sayFunction = function()
      {
         delete char1.sayFunction;
         CameraOnPlayer();
      };
   };
   hideTarg.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.char))
      {
         char.clickClipTarget(charTarg2);
         char.reachedTargetFunction = function()
         {
            char._xscale = 100;
            _root.manualSay(char1, "Shh...I hear footsteps!\nI think he's coming back.");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               ActivateScareHit();
               EnterCloakedFigure2();
            };
         };
         delete this.onEnterFrame;
      }
   };
}
function ScareGhost()
{
   _root.takeClick._visible = true;
   panChar = rose;
   char2._xscale = -100;
   _global.setTimeout(Delegate.create(this, GhostRun), 1000);
}
function GhostRun()
{
   char2.onEnterFrame = savedGhostEOF;
   char2.canRun = true;
   char2.maxSpeed = char3.runMaxSpeed;
   char2.checkHits = true;
   char2.baseGround = baseGround;
   char2.clickClipTarget(ghostTarg);
   char2.reachedTargetFunction = function()
   {
      char2._visible = false;
   };
   _global.setTimeout(Delegate.create(this, ResetHide), 2500);
}
function ScareGhost2()
{
   _root.takeClick._visible = true;
   panChar = rose;
   char2._xscale = -100;
   _global.setTimeout(Delegate.create(this, GhostRun2), 1000);
}
function GhostRun2()
{
   char2.onEnterFrame = savedGhostEOF;
   char2.canRun = true;
   char2.maxSpeed = char3.runMaxSpeed;
   char2.checkHits = true;
   char2.baseGround = baseGround;
   char2.clickClipTarget(ghostTarg);
   char2.reachedTargetFunction = function()
   {
      char2._visible = false;
   };
   _global.setTimeout(Delegate.create(this, LostInFog), 2500);
}
function PictureTaken()
{
   ScareGhost2();
   delete ghostScareTarg.onEnterFrame;
   delete UseCamera;
   _root.closePopup();
}
function LostInFog()
{
   panChar = char;
   char.clickClipTarget(pictureTarg);
   char1.clickClipTarget(ladyTarg1);
   char.reachedTargetFunction = function()
   {
      delete char.reachedTargetFunction;
      _root.manualSay(char, "Shoot! I lost him in the fog.");
      char.sayFunction = function()
      {
         delete char.sayFunction;
         _root.manualSay(char1, "How did the picture turn out?");
         char1.sayFunction = function()
         {
            delete char1.sayFunction;
            _root.takeClick._visible = false;
            char.avatar.getItem(391);
            _root.pickedItem = 391;
            _root.popup("getcard.swf");
            getFunction = function()
            {
               _root.manualSay(char, "Wow, evidence of a real ghost!");
               delete char1.sayFunction;
               delete char.sayFunction;
               delete getFunction;
            };
         };
      };
   };
}
function ViewedPicture()
{
   char.avatar.completeEvent("ghost_cloakedFigurePhotographed");
   _root.manualSay(char, "Wow! evidence of a real ghost!");
}
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
baseGround = 1248;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "ghost_GraveLotA";
roomNo = 551;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
var savedGhostEOF;
var savedCharEOF;
var sawOpenTomb = false;
var useCamera = false;
var awarded = false;
