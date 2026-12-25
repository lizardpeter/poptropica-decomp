function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_, charList[_loc2_]);
   }
   this.createEmptyMovieClip("WimpyLoadCheck", getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this, this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this, this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar, "avatar", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth, "mouth", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes, "eyes", _loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function enterScene(scene, x, y) /*: 4 1 3 2 */
{
   char.loadScene(scene, x, y);
}
function charResponse(response, charTarget, sayFunction, approachPlayer)
{
   if(charTarget == undefined)
   {
      charTarget = char;
   }
   if(approachPlayer && Math.abs(char._x - charTarget._x) > FOLLOW_DISTANCE)
   {
      charTarget.reachedTargetFunction = Delegate.create(this, charResponse, response, charTarget, sayFunction, false);
      npcFollow(charTarget, char, true);
   }
   else
   {
      _root.manualSay(charTarget, response);
      if(sayFunction)
      {
         delete charTarget.sayFunction;
      }
      delete charTarget.reachedTargetFunction;
   }
}
function npcFollow(npc, target, singleMove) /*: 9 4 3 8 */
{
   if(target == undefined)
   {
      target = char;
   }
   if(target && npc)
   {
      if(Math.abs(npc._x - target._x) > FOLLOW_DISTANCE && Math.abs(npc._y - target._y) < FOLLOW_DISTANCE)
      {
         _loc5_ = target._x - FOLLOW_DISTANCE;
         if(npc._x > target._x)
         {
            _loc5_ = target._x + FOLLOW_DISTANCE;
         }
         npc.clickClipTarget({_x: _loc5_, _y: npc._y});
      }
      if(!singleMove)
      {
         gFollowTimer = _global.setTimeout(Delegate.create(this, npcFollow, npc, target), FOLLOW_UPDATE_TIME);
      }
   }
}
function stopFollow()
{
   _global.clearTimeout(gFollowTimer);
}
function setupSceneState()
{
   Rodrick._visible = false;
   lightRays._alpha = 0;
   lockLaundryRoom();
   setupRodrickRoom();
   showGreg();
   setupGame();
   setupItems();
}
function setupItems()
{
   if(char.avatar.checkItem(journalPageNum))
   {
      journalPage._visible = false;
      journalPage.id = null;
   }
   if(char.avatar.checkItem(addressBookNum))
   {
      addressBook._visible = false;
      addressBook.id = null;
   }
}
function showGreg()
{
   switch(gSceneStates.__get__state())
   {
      case gSceneStates.INIT:
         Greg.npc = true;
         Greg.interaction = "phrase";
         Greg.talkyText = "Maybe there are some\nclues in the house!";
         npcFollow(Greg);
         changeWimpyAvatar(Greg, "AvatarIndoor");
         Greg._yscale = -100;
         break;
      case gSceneStates.EXIT_FROM_WINDOW:
         Greg.targetX = tvTarget._x - 60;
         Greg._x = tvTarget._x - 60;
         Greg._xscale = -100;
         Greg.npc = true;
         Greg.interaction = "phrase";
         Greg.talkyText = "I'll let you have a turn\nin another few minutes!";
         changeWimpyAvatar(Greg, "Avatar_GregPlayingVideoGames");
         Greg._yscale = -100;
         _root.takeClick._visible = true;
         _loc4_ = function()
         {
            panChar = Greg;
            Greg.sayFunction = function()
            {
               panChar = char;
               _root.takeClick._visible = false;
               delete Greg.sayFunction;
            };
            _root.manualSay(Greg, "Playing Twisted Wizard...\nI'll let you have a turn\nin a few minutes!");
         };
         _global.setTimeout(Delegate.create(this, _loc4_), 500);
         break;
      case gSceneStates.GREG_PLAY_GAME:
         Greg.targetX = tvTarget._x - 60;
         Greg._x = tvTarget._x - 60;
         Greg._xscale = -100;
         Greg.npc = true;
         Greg.interaction = "chat";
         Greg.q1 = "What are you doing?";
         Greg.a1 = "Oh, hey! Have you\nfound Manny yet?";
         Greg.q2 = "You were supposed to\nbe out there looking!";
         Greg.a2 = "Uh, yeah... Guess I\nkind of got distracted.";
         Greg.q3 = "Are you gonna go\nback out there?";
         Greg.a3 = "I really want to beat\nthis level first.\nCan you help me?";
         changeWimpyAvatar(Greg, "Avatar_GregPlayingVideoGames");
         Greg._yscale = -100;
         break;
      case gSceneStates.BEAT_GAME:
         Greg.targetX = tvTarget._x;
         Greg._x = tvTarget._x;
         Greg._xscale = -100;
         Greg.npc = true;
         Greg.interaction = "phrase";
         if(char.avatar.checkItem(twistedGameNum))
         {
            Greg.talkyText = "Thanks for beating that\nlevel! Can you return\nthe game to Rowley?";
         }
         else
         {
            Greg.talkyText = "Thanks for returning\nthat game.";
         }
         changeWimpyAvatar(Greg, "AvatarIndoor");
         Greg._yscale = -100;
         break;
      case gSceneStates.GREG_PLAY_GAME2:
         Greg.targetX = tvTarget._x - 60;
         Greg._x = tvTarget._x - 60;
         Greg._xscale = -100;
         Greg.interaction = "phrase";
         Greg.talkyText = "Can't talk.... concentrating!";
         setupShades();
         changeWimpyAvatar(Greg, "Avatar_GregPlayingVideoGames");
         Greg._yscale = -100;
         break;
      case gSceneStates.GREG_OUTSIDE:
      case gSceneStates.GAME_COMPLETE:
      default:
         Greg._visible = false;
         break;
   }
}
function rodrickLeft()
{
   rodrickDoorArt._visible = true;
   panChar = char;
   Rodrick._visible = false;
   rodrickDoor.onRelease = function()
   {
      char.clickClipTarget(rodrickTarget);
      rodrickTarget.targetFunction = Delegate.create(this, enterScene, "RodricksRoom", 1326, 426);
   };
   _root.takeClick._visible = false;
}
function rodrickLeave()
{
   delete fuseBox.onRelease;
   delete fuseBox.onRollOver;
   char.avatar.completeEvent("wimpy_openedGarage");
   _root.takeClick._visible = true;
   panChar = Rodrick;
   _global.setTimeout(Delegate.create(this, stopMusic), 2000);
   _global.setTimeout(Delegate.create(this, rodrickOpenDoor), 3000);
}
function stopMusic()
{
   _global.clearTimeout(mDoorShakeTimer);
}
function rodrickOpenDoor()
{
   rodrickDoorArt._visible = false;
   Rodrick._visible = true;
   Rodrick.reachedTargetFunction = Delegate.create(this, rodrickLeft);
   Rodrick.clickClipTarget(exitHouseTarget);
}
function unlockLaundryRoom()
{
   if(laundryDoorArt._visible)
   {
      delete laundryDoor.onRelease;
      delete laundryDoor.onRollOver;
      laundryTarget.targetFunction = function()
      {
         fuseBox.onRelease = function()
         {
            fuseTarget.targetFunction = Delegate.create(this, showBreaker);
            char.clickClipTarget(fuseTarget);
         };
         fuseBox.onRollOver = function()
         {
            _root.pointer.gotoAndStop("exit3D");
            _root.pointer.labelFld.text = "EXAMINE";
         };
         laundryDoorArt._visible = false;
         laundryDoorBlocker._xscale = 0;
         laundryDoorBlocker._y = -100;
         _root.manualSay(char, "Got it!");
      };
      char.clickClipTarget(laundryTarget);
      char.avatar.completeEvent("wimpy_openLaundryRoom");
   }
   else
   {
      _root.manualSay(char, "The laundry room door\nis already open.");
   }
}
function showBreaker()
{
   _root.useArrow();
   _root.popup("Wimpy/circuitBreaker.swf", true, true);
}
function lockLaundryRoom()
{
   if(gSceneStates.__get__state() < gSceneStates.LAUNDRY_OPEN)
   {
      laundryDoor.onRelease = function()
      {
         if(gSceneStates.__get__state() == gSceneStates.INIT)
         {
            char.sayFunction = Delegate.create(this, charResponse, "That lock always\ngets jammed... you\nneed a credit card\nor something to\nunlock it!", Greg, true, true);
            laundryTarget.targetFunction = Delegate.create(this, charResponse, "I can't open it.");
         }
         else
         {
            laundryTarget.targetFunction = Delegate.create(this, charResponse, "I can't open it.\nI need a credit card\nor something to unlock it!");
         }
         char.clickClipTarget(laundryTarget);
      };
      laundryDoor.onRollOver = function()
      {
         _root.pointer.gotoAndStop("exit");
         _root.pointer.labelFld.text = "OPEN";
      };
   }
   else
   {
      if(gSceneStates.__get__state() < gSceneStates.GARAGE_OPEN)
      {
         fuseBox.onRelease = function()
         {
            fuseTarget.targetFunction = Delegate.create(this, showBreaker);
            char.clickClipTarget(fuseTarget);
         };
         fuseBox.onRollOver = function()
         {
            _root.pointer.gotoAndStop("exit3D");
            _root.pointer.labelFld.text = "EXAMINE";
         };
      }
      laundryDoorArt._visible = false;
      laundryDoorBlocker._xscale = 0;
      laundryDoorBlocker._y = -100;
   }
}
function setupTV()
{
   if(gSceneStates.__get__state() == gSceneStates.INIT)
   {
      tvButton.onRelease = function()
      {
         if(gSceneStates.__get__state() == gSceneStates.GREG_PLAY_GAME)
         {
            tvTarget.targetFunction = Delegate.create(this, charResponse, "I'm playing Twisted Wizard...\nif you can help me beat this\nlevel, I'll start looking\nfor Manny again!", Greg, true, true);
         }
         else
         {
            tvTarget.targetFunction = Delegate.create(this, charResponse, "I was playing Twisted Wizard\nwhen Manny escaped!", Greg, true, true);
         }
         char.clickClipTarget(tvTarget);
      };
      tvButton.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
         _root.pointer.labelFld.text = "EXAMINE";
      };
   }
}
function moveToGregToGiveGuide()
{
   _root.takeClick._visible = true;
   char.reachedTargetFunction = Delegate.create(this, giveGuide);
   char.clickClipTarget(shadeTarget);
}
function giveGuide()
{
   delete char.reachedTargetFunction;
   var standUp = function()
   {
      changeWimpyAvatar(Greg, "AvatarIndoor");
      Greg._xscale = 100;
      Greg._yscale = -100;
      Greg.sayFunction = function()
      {
         Greg.sayFunction = function()
         {
            delete Greg.sayFunction;
            _root.takeClick._visible = false;
            char.avatar.getItem(twistedGameNum);
            _root.pickedItem = twistedGameNum;
            _root.popup("getcard.swf");
            Greg.interaction = "phrase";
            Greg.talkyText = "Can you return\nthe game to Rowley?";
         };
         _root.manualSay(Greg, "Thanks for helping me beat\nthat level! Can you return\nthe game to Rowley?");
      };
      _root.manualSay(Greg, "Got it!");
   };
   var preSay = function()
   {
      _global.setTimeout(Delegate.create(this, standUp), 2000);
   };
   var _loc4_ = function()
   {
      Greg.sayFunction = preSay;
      _root.manualSay(Greg, "Thanks!  Now I can\nfinally beat this level!");
   };
   Greg.giveFunction = _loc4_;
   _root.giveTarget = Greg;
   _root.pickedItem = gameGuideNum;
   _root.char.avatar.deleteItem(gameGuideNum);
   _root.popup("givecard.swf");
   char.avatar.completeEvent("wimpy_beatTwistedWizard");
}
function setupGame() /*: 4 */
{
   if(gSceneStates.__get__state() < gSceneStates.BEAT_GAME)
   {
      tvButton.onRelease = function()
      {
         _root.takeClick._visible = true;
         if(gSceneStates.__get__state() == gSceneStates.GREG_PLAY_GAME)
         {
            _loc2_ = function()
            {
               char._xscale = -char.charScale;
               Greg.sayFunction = function()
               {
                  _root.manualSay(Greg, "I enabled cheats,\nnow just do what\nthe guide says\nto set easy mode!");
                  Greg.sayFunction = function()
                  {
                     _root.takeClick._visible = false;
                     _root.popup("Wimpy/TwistedWizard.swf", true);
                     delete Greg.sayFunction;
                  };
               };
               _root.manualSay(Greg, "We can finally beat\nthis now that we\nhave the game guide!");
            };
            tvTarget.targetFunction = _loc2_;
         }
         else
         {
            _loc3_ = function()
            {
               char._xscale = -char.charScale;
               Greg.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  _root.popup("Wimpy/TwistedWizard.swf", true);
                  delete Greg.sayFunction;
               };
               _root.manualSay(Greg, "I was playing Twisted Wizard\nwhen Manny escaped.  You\ncan try it, but I don't\nthink you'll get far\nwithout a guide.");
            };
            tvTarget.targetFunction = _loc3_;
         }
         char.clickClipTarget(tvTarget);
      };
      tvButton.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
         _root.pointer.labelFld.text = "EXAMINE";
      };
   }
}
function twistedWizardWin()
{
   delete tvButton.onRelease;
   delete tvButton.onRollOver;
   changeWimpyAvatar(Greg, "AvatarIndoor");
   Greg._xscale = 100;
   Greg._yscale = -100;
   if(!char.avatar.checkEvent("wimpy_beatTwistedWizard"))
   {
      _root.takeClick._visible = true;
      Greg.sayFunction = function()
      {
         delete Greg.sayFunction;
         _root.takeClick._visible = false;
         char.avatar.getItem(twistedGameNum);
         _root.pickedItem = twistedGameNum;
         _root.popup("getcard.swf");
         Greg.interaction = "phrase";
         Greg.talkyText = "Can you return\nthe game to Rowley?";
      };
      _root.manualSay(Greg, "Thanks for beating that\nlevel! Can you return\nthe game to Rowley?");
      char.avatar.completeEvent("wimpy_beatTwistedWizard");
   }
   else
   {
      _root.manualSay(Greg, "Wow, you're awesome\nat this game!");
   }
}
function twistedWizardLose()
{
   trace("wizard lose");
   if(!char.avatar.checkEvent("wimpy_beatTwistedWizard"))
   {
      _root.takeClick._visible = true;
      Greg.sayFunction = function()
      {
         delete Greg.sayFunction;
         _root.takeClick._visible = false;
      };
      if(gSceneStates.__get__state() == gSceneStates.GREG_PLAY_GAME)
      {
         _root.manualSay(Greg, "Even with the\nguide that game is tough!\nKeep trying, I know you\ncan beat it!\nAnd don't forget to\nturn on easy mode!");
      }
      else
      {
         _root.manualSay(Greg, "That game is tough!\nWe need to find a guide.");
         npcFollow(Greg);
      }
   }
   else
   {
      _root.manualSay(Greg, "You can't win them all!");
   }
}
function setupRodrickRoom()
{
   if(gSceneStates.__get__state() >= gSceneStates.GARAGE_OPEN)
   {
      rodrickDoor.onRelease = function()
      {
         char.clickClipTarget(rodrickTarget);
         rodrickTarget.targetFunction = Delegate.create(this, enterScene, "RodricksRoom", 1326, 426);
      };
   }
   else
   {
      rodrickDoor.onRelease = function()
      {
         char.clickClipTarget(rodrickTarget);
         rodrickTarget.targetFunction = Delegate.create(this, musicBlast);
      };
      shakeDoor();
   }
   rodrickDoor.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit");
      _root.pointer.labelFld.text = "OPEN";
      _root.pointer.exit._xscale = -100;
   };
}
function setupShades()
{
   shades.onRelease = function()
   {
      char.clickClipTarget(shadeTarget);
      shadeTarget.targetFunction = Delegate.create(this, openShades);
   };
   shades.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "OPEN";
   };
}
function openShades() /*: 8 */
{
   if(leftShade._xscale == 100)
   {
      char.avatar.completeEvent("wimpy_gregStoppedGame");
      delete shades.onRelease;
      delete shades.onRollOver;
      _root.takeClick._visible = true;
      caurina.transitions.Tweener.addTween(leftShade, {time: 0.5, transition: "easeOutSine", _xscale: 20});
      caurina.transitions.Tweener.addTween(rightShade, {time: 0.5, transition: "easeOutSine", _xscale: 20});
      caurina.transitions.Tweener.addTween(lightRays, {time: 0.5, transition: "easeOutSine", _alpha: 100});
      _global.setTimeout(Delegate.create(this, lightBlastGreg), 700);
   }
}
function lightBlastGreg()
{
   Greg.enemyHit2 = function(hitClip, hitSpin, hitVSpeed, hitSpeed, comicSound) /*: 9 5 8 7 6 4 */
   {
      hitClip.chooseTarget();
      this.hurting = true;
      this.ground = _parent.baseGround;
      this.jumping = true;
      this.charState = "jump";
      this.avatar.gotoAndPlay("hurt");
      if(hitSpin != 0)
      {
         this.spin = hitSpin;
      }
      if(hitVSpeed != 0)
      {
         this.vSpeed = hitVSpeed;
      }
      if(this._x < hitClip._x + hitClip.hit._x)
      {
         this.speed = -hitSpeed;
      }
      else
      {
         this.speed = hitSpeed;
      }
      if(comicSound != null && comicSound != undefined)
      {
         _root.showSound(comicSound, this._x, this._y - 50);
      }
   };
   Greg.sayFunction = Delegate.create(this, gregRecover);
   _root.showSound("zap", Greg._x, Greg._y - 50);
   var _loc5_ = function()
   {
      _root.manualSay(Greg, "Ouch!... The light!");
   };
   _global.setTimeout(Delegate.create(this, _loc5_), 1200);
}
function gregRecover()
{
   delete Greg.sayFunction;
   changeWimpyAvatar(Greg, "AvatarIndoor");
   Greg._xscale = 100;
   Greg._yscale = -100;
   Greg.sayFunction = function()
   {
      delete Greg.sayFunction;
      _root.takeClick._visible = false;
   };
   Greg.talkyText = "Manny was probably looking\nfor his blanket, Tingy.\nIf we can find Tingy,\nwe can find Manny!";
   _root.manualSay(Greg, "Manny was probably looking\nfor his blanket, Tingy.\nIf we can find Tingy,\nwe can find Manny!");
}
function shakeDoor() /*: 10 */
{
   if(rodrickDoorArt)
   {
      utils.ImageUtils.customBounceTransition(rodrickDoorArt, 110, 0.3, 100, {x: false, y: true});
      caurina.transitions.Tweener.addTween(rodrickDoorArt, {_x: gInitDoorX - 3, time: 0.15, transition: "linear", onComplete: Delegate.create(this, createNote)});
      caurina.transitions.Tweener.addTween(rodrickDoorArt, {delay: 0.15, _x: gInitDoorX, time: 0.15, transition: "linear"});
      mDoorShakeTimer = _global.setTimeout(Delegate.create(this, shakeDoor), DOOR_SHAKE_RATE);
   }
}
function musicBlast()
{
   char.enemyHit = function(hitClip, hitSpin, hitVSpeed, hitSpeed, comicSound) /*: 7 0 5 4 6 3 */
   {
      this.hurting = true;
      this.ground = this._parent.baseGround;
      this.jumping = true;
      this.charState = "jump";
      this.avatar.gotoAndPlay("hurt");
      if(hitSpin != 0)
      {
         this.spin = hitSpin;
      }
      if(hitVSpeed != 0)
      {
         this.vSpeed = hitVSpeed;
      }
      this.speed = hitSpeed;
      if(comicSound != null && comicSound != undefined)
      {
         _root.showSound(comicSound, this._x, this._y - 50);
      }
      if(Greg._visible && !gDoorBoomResponse)
      {
         gDoorBoomResponse = true;
         charResponse("You'll never get down\nthere as long as Rodrick\nis pounding away on the drums.", Greg, true, true);
      }
   };
   char.enemyHit(rodrickDoor, -2, -25, -500, "boom");
}
function createNote()
{
   var _loc2_ = notesContainer.getNextHighestDepth();
   var _loc1_ = notesContainer.attachMovie("note", "note" + _loc2_, _loc2_);
   _loc1_.gotoAndStop(randRange(1, 3));
   _loc1_._x = 0;
   _loc1_._y = 0;
   _loc1_._xscale = _loc1_._yscale = 100 * cdVolume;
   _loc1_.vx = randRange(-2, -4);
   _loc1_.vy = randRange(0, -3);
   _loc1_.rot = randRange(-1, 1);
   _loc1_.onEnterFrame = moveNote;
}
function moveNote()
{
   if(this._xscale < 200)
   {
      this._xscale += 3;
      this._yscale += 3;
   }
   else
   {
      this._alpha -= 4;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.rot;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function startup()
{
   sizeGuide._visible = false;
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([Greg, Rodrick]);
}
function initWimpyChars()
{
   Greg.createNPC(0, 0, 0, 0);
   Greg.avatar.nextFrame();
   Rodrick.createNPC(0, 0, 0, 0);
   Rodrick.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
}
function init2()
{
   gSceneStates = new SceneStates(this);
   gSceneStates.update();
   setupSceneState();
}
var baseGround = 685;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Gregs House";
var roomNo = 421;
var gSceneStates;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
var gFollowTimer;
var FOLLOW_UPDATE_TIME = 1500;
var FOLLOW_DISTANCE = 150;
var gDoorBoomResponse = false;
var DOOR_SHAKE_RATE = 500;
var mDoorShakeTimer;
var gInitDoorX = rodrickDoorArt._x;
startup();
