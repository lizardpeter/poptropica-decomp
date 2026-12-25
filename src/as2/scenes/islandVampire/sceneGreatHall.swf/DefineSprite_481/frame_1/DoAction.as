function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16777215, 0, "open", "VCdracula", "VCdracula", 1, "VCdracula", "vampire", "vampire", "VCdracula", 1, "vampire", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 16777215, "squint", "greekWiseGuy", "VCdraculaOld", 1, "mtTwain", "vampire", "vampire", "VCdracula", 1, "vampire", 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 0, "open", "astroPrincess", "VCkatya", 1, 1, "VCkatya", "VCkatya", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 5257770, "squint", 14, "VCchris", 1, "VCchris", "VCchris", "SRmom", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 0, "open", "astroPrincess", "VCkatya", 1, 1, "VCkatya", "VCkatya", 1, 1, 1, 1);
   char6.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   delete char1.onEnterFrame;
   delete char1.onPress;
   delete char1.onRelease;
   delete char1.onRollOver;
   delete char2.onPress;
   delete char2.onRelease;
   delete char2.onRollOver;
   delete char3.onPress;
   delete char3.onRelease;
   delete char3.onRollOver;
   delete char4.onPress;
   delete char4.onRelease;
   delete char4.onRollOver;
   glasseye._visible = false;
   eyein._visible = false;
   key_mc._visible = false;
   doRandomLightning = false;
   sharedContent.raining = false;
   book_mc._visible = false;
   totalCandles = 4;
   candlesLit = 0;
   checkFireSize();
   sh.attachMovie("shadowsVector", "shadows", 1);
   local_data = char.avatar.FunBrain_so;
   if(!char.avatar.checkEvent("vampire_usedLog") && !char.avatar.checkItem(logNum))
   {
      char.avatar.getItem(logNum);
   }
   if(!char.avatar.checkItem(vampireNovelNum))
   {
      char.avatar.getItem(vampireNovelNum);
   }
   if(!char.avatar.checkItem(crowbarNum))
   {
      char.avatar.getItem(crowbarNum);
   }
   if(char.avatar.checkEvent("vampire_shotCount") && !char.avatar.checkEvent("vampire_countInPhoto"))
   {
      mhit._x = 1575;
      _root.takeClick._visible = true;
      char2.avatar.gotoAndPlay("falling");
      char2.onEnterFrame = function()
      {
         char2.targetY = char2._y = char._y;
         if(char2._y >= 1683)
         {
            delete this.onEnterFrame;
            char2.targetY = char2._y = 1683;
            char3.alphaTo(25, 1, "linear", 1, doPartialEnd);
            char2.alphaTo(75, 1, "linear", 1);
            char2.avatar.gotoAndPlay("tremble");
            char3.avatar.gotoAndPlay("tremble");
         }
      };
      char4._xscale = -char4._xscale;
      char6._xscale = -char6._xscale;
      char4.avatar.gotoAndPlay("falling");
      char4.onEnterFrame = function()
      {
         char4.targetY = char4._y = char._y;
         if(char4._y >= 1686)
         {
            delete this.onEnterFrame;
            char6.targetX = char6._x = 1080;
            char4._alpha = 0;
         }
      };
   }
   if(char.avatar.checkEvent("vampire_countInPhoto"))
   {
      pile_mc.gotoAndStop("end");
      couple._alpha = 100;
      if(char.avatar.checkItem(medalNum))
      {
         pile_mc.medallion._visible = false;
      }
   }
   if(char.avatar.checkEvent("vampire_usedVampireNovel") && !char.avatar.checkEvent("vampire_usedBellows2"))
   {
      paper._alpha = 100;
   }
   for(i = 0; i < 4; i++)
   {
      if(char.avatar.checkEvent("vampire_chandalier" + i + "On"))
      {
         for(j = 0; j < 6; j++)
         {
            this["chandFire" + i]["f" + j].gotoAndStop("end");
         }
         sh.shadows["glow" + (i + 1)].alphaTo(100, 0);
         sh.shadows["glow" + (i + 1)].scaleTo(400, 0);
         candlesLit++;
      }
   }
   if(candlesLit == totalCandles)
   {
      removeMovieClip(sh.shadows);
      if(!char.avatar.checkItem(glassEyeNum) && !char.avatar.checkEvent("vampire_usedGlassEye"))
      {
         showGlassEye();
      }
      else if(char.avatar.checkEvent("vampire_usedGlassEye"))
      {
         eyein._visible = true;
         mouth._y = 1036;
         if(!char.avatar.checkItem(armoryKeyNum))
         {
            showArmoryKey();
            key_mc._y = 1128;
         }
      }
      setClicks();
   }
   for(i = 4; i < 8; i++)
   {
      this["chandFire" + i].f0.gotoAndStop(2);
      this["chandFire" + i].f0.scaleTo(25, 0);
      sh.shadows["glow" + (i + 1)].alphaTo(100, 0);
   }
   if(char.avatar.checkEvent("vampire_openedArmory"))
   {
      armoryExit._x = 240;
   }
   else
   {
      doorhitter.onRollOver = _root.useArrow;
      doorhitter.onRelease = function()
      {
         char.clickClipTarget(this);
         _root.manualSay(char, "It's locked.");
      };
   }
   if(char.avatar.checkEvent("vampire_usedLog"))
   {
      for(i = 0; i < 4; i++)
      {
         this["f" + i].gotoAndStop(2);
         this["f" + i].scaleTo(fireEScale, 0);
      }
      sh.shadows.glow0.scaleTo(glowEScale, 0);
      sh.shadows.glow0.ball.onEnterFrame = function()
      {
         scaleOffset = Math.random() * 10 - 5;
         this._xscale = 100 + scaleOffset;
         this._yscale = 100 + scaleOffset;
      };
      log_mc._alpha = 100;
   }
   if(char.avatar.FunBrain_so.data.vampire_ghladderX)
   {
      box2._x = local_data.data.vampire_ghladderX;
   }
   if(local_data.data.vampire_stickOn != true)
   {
      stickOn = false;
   }
   else
   {
      hideFirelight();
      char.avatar.loadPart("item", "VCstick");
      char.avatar.itemFrame = "VCstick";
      local_data.data.vampire_stickOn = stickOn = true;
      if(local_data.data.vampire_isBurning == true)
      {
         burnTime = local_data.data.vampire_burnTime;
         burnStick(local_data.data.vampire_stickTime);
      }
      else
      {
         embersClick();
      }
   }
   if(char.avatar.checkEvent("vampire_shotCannon1"))
   {
      if(char.avatar.checkEvent("vampire_turnedCrank"))
      {
         cannonball._visible = false;
      }
      else
      {
         cannonball._visible = true;
         if(char.avatar.checkEvent("vampire_cannonBallGlow"))
         {
            cannonball.gotoAndPlay("loop");
            cannonPress();
         }
      }
      if(!char.avatar.checkEvent("vampire_cannonBallGlow"))
      {
         cannonhit2.onEnterFrame = doCheckRoll;
      }
   }
   else
   {
      cannonball._visible = false;
   }
   if(char.avatar.checkEvent("vampire_openedGreatHall"))
   {
      door_mc.gotoAndStop("end");
      castleExit._x = 2495;
      doorhitter2._visible = false;
   }
   else
   {
      doorhitter2.onRollOver = _root.useArrow;
      doorhitter2.onRelease = function()
      {
         char.clickClipTarget(this);
         _root.manualSay(char, "There must be a way to pry\nthe chains off this door.");
      };
   }
   if(char.avatar.checkEvent("vampire_cannonDumbwaiter"))
   {
      cannonball._x = 487;
      cannonball._y = 1627;
   }
   else
   {
      if(local_data.data.vampire_cannonX)
      {
         cannonball._x = local_data.data.vampire_cannonX;
      }
      else
      {
         cannonball._x = 410;
      }
      if(local_data.data.vampire_cannonY)
      {
         cannonball._y = local_data.data.vampire_cannonY;
      }
      else
      {
         cannonball._y = 1665;
      }
   }
   if(char.avatar.checkEvent("vampire_countInPhoto") && !char.avatar.checkItem(medalNum))
   {
      _root.takeClick._visible = true;
      getMedallion();
   }
   setPoker();
   this.onEnterFrame = checkHits;
   if(!char.avatar.checkEvent("vampire_day2Start") || char.avatar.checkEvent("vampire_day2Complete"))
   {
      atticExit.onRelease = function()
      {
         _root.manualSay(char, "I'd have to be tiny\nto go through there.");
      };
      windowExit._visible = false;
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      castleExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      armoryExit._visible = false;
      doorhitter._visible = false;
      atticExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      windowExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      day2content.LoadHunterNPC(2500, 1686);
   }
}
function init2()
{
   if(char.avatar.checkItem(medalNum) && !char.avatar.checkEvent("vampire_day2Start"))
   {
      char5._visible = true;
      char6._visible = true;
      char5._x = char5.targetX = hitclipA._x;
      char5._xscale = char5.charScale;
      char6._x = char6.targetX = hitclipB._x;
      char6._xscale = -char6.charScale;
      startBonusQuest();
   }
}
function generateParticles(xPos, yPos, mc, blend) /*: 10 9 8 6 0 */
{
   particleCounter = 0;
   var _loc7_ = 20 + Math.random() * 20;
   for(var _loc5_ = 0; _loc5_ < _loc7_; _loc5_++)
   {
      _loc2_ = mc.attachMovie("particleObj", "particleObj" + particleCounter, mc.getNextHighestDepth());
      _loc2_._x = xPos - Math.random() * 30 + 15;
      _loc2_._y = yPos - Math.random() * 30 + 15;
      _loc2_._alpha = 30;
      _loc2_._xscale = _loc2_._yscale = 100 + Math.random() * 400;
      _loc2_._rotation = Math.random() * 360;
      _loc2_.filters = [blurfilter];
      _loc2_.dirX = Math.random() > 0.5;
      _loc2_.dirY = Math.random() > 0.5;
      _loc2_.speedX = Math.random() * 6;
      _loc2_.speedY = Math.random() * 6;
      _loc2_.onEnterFrame = function()
      {
         var _loc3_ = this.speedX * Math.random();
         var _loc2_ = this.speedY * Math.random();
         this._y -= this.dirY ? _loc2_ : -_loc2_;
         this._x -= this.dirX ? _loc3_ : -_loc3_;
         this._xscale = this._yscale -= 10;
         if(this._xscale <= 0)
         {
            removeMovieClip(this);
         }
      };
      particleCounter++;
   }
}
function startBonusQuest()
{
   _root.takeClick._visible = true;
   box2.id = null;
   char.clickClipTarget(hitclipC);
   char5.onPress = char6.onPress = function()
   {
      char.clickClipTarget(hitclipC);
   };
   hitclipC.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.takeClick._visible = false;
      _root.popup("Vampire/bonusQuest.swf", true);
   };
}
function continueBonusQuest()
{
   _root.takeClick._visible = true;
   _root.manualSay(char5, "My darling Katya, I have\na surprise for you.");
   char5.sayFunction = function()
   {
      _root.manualSay(char5, "When the Count sent me away\nfrom his castle, he gave me\na special gift. He made me one of\nhis creatures of the night!");
      char5.sayFunction = function()
      {
         char5.avatar.eyesFrame = "open";
         char5.avatar.mouthFrame = "VCdracula";
         char5.avatar.marksFrame = "VCdracula";
         char5.setParts();
         char5.action("pop");
         char6.action("grief");
         waitForHunter();
      };
   };
   loadHunter();
}
function waitForHunter()
{
   createEmptyMovieClip("hunterWaiter", getNextHighestDepth());
   hunterWaiter.wait = 0;
   hunterWaiter.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 50 && hunterNPC.loadingFinished)
      {
         delete this.onEnterFrame;
         startHunter();
      }
   };
}
function loadHunter()
{
   day2content.LoadHunterNPC(2500, 1686);
   delete day2content.HunterMonologue;
}
function startHunter()
{
   panChar = hunterNPC;
   char5._xscale = -char5.charScale;
   char._xscale = -char.charScale;
   hunterNPC._visible = true;
   _root.manualSay(hunterNPC, "Hold it right there!");
   hunterNPC.action("proud");
   hunterWaiter.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      hunterNPC.avatar.head.mouth.gotoAndStop("talk");
   };
   hunterNPC.sayFunction = function()
   {
      _root.manualSay(hunterNPC, "It is I, Cactus Von Garlic,\nVampire Slayer! Back whence\nyou came, fiend!");
      hunterNPC.action("salute");
      hunterWaiter.onEnterFrame = function()
      {
         delete this.onEnterFrame;
         hunterNPC.avatar.head.mouth.gotoAndStop("talk");
      };
      hunterNPC.sayFunction = function()
      {
         panChar = char;
         char5._x = char5.targetX += 20;
         char6.action("tremble");
         _root.manualSay(char5, "It’s too late for you, vampire hunter.\nAnd for you, " + char.avatar.loadName() + "!");
         char5.action("laugh");
         hunterWaiter.onEnterFrame = function()
         {
            delete this.onEnterFrame;
            char5.avatar.head.mouth.gotoAndStop("talk");
         };
         char5.sayFunction = function()
         {
            char5.action("stomp");
            hunterWaiter.wait = 0;
            hunterWaiter.onEnterFrame = function()
            {
               char5.avatar.head.mouth.gotoAndStop(char5.avatar.mouthFrame);
               this.wait++;
               if(this.wait > 30)
               {
                  delete this.onEnterFrame;
                  char5.canRun = true;
                  char5.maxSpeed = char5.runMaxSpeed;
                  char5.clickTarget(-300, char5._y);
                  turnToBat();
               }
               else if(this.wait == 15)
               {
                  _root.showSound("chomp", char5._x + 20, char5._y - 50, 2);
                  char.action("grief");
               }
            };
         };
      };
   };
}
function turnToBat()
{
   char.avatar.completeEvent("vampire_day2Start");
   _root.showSound("poof", char._x, char._y - 50, 2);
   day2content.CharIntoBat();
   hunterWaiter.wait = 0;
   hunterWaiter.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 50)
      {
         delete this.onEnterFrame;
         startBatEscape();
      }
   };
}
function startBatEscape()
{
   panChar = hunterNPC;
   _root.manualSay(hunterNPC, "I’ll destroy every last\none of you vampires!\nStay back, my lady!");
   hunterNPC.sayFunction = function()
   {
      delete hunterNPC.sayFunction;
      panChar = char6;
      char6.canRun = true;
      char6.maxSpeed = 12;
      char6.clickClipTarget(hunterNPC);
      char6.reachedTargetFunction = function()
      {
         char6.speed = 0;
         char6.targetX = char6._x;
         char6._xscale = char6.charScale;
         hunterNPC.action("dizzy");
         _root.manualSay(char6, "Fly away! Fly away and find\na way to remake the\nvampire cure! Cure yourself,\nand my darling Christopher!");
         char6.sayFunction = function()
         {
            char.loadScene(_root.desc, char._x, char._y);
         };
      };
   };
}
baseGround = 1686;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Great Hall";
roomNo = 610;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var blurfilter = new flash.filters.BlurFilter(9, 9, 1);
_global.$createTweenController = function()
{
   var _loc3_ = _root.createEmptyMovieClip("__tweenController__", 123432);
   _loc3_.$_tweenPropList = new Array();
   _loc3_.$_tTime = getTimer();
   _loc3_.onEnterFrame = _global.$updateTweens;
};
ASSetPropFlags(_global, "$createTweenController", 1, 0);
_global.$removeTweenController = function()
{
   delete _root.__tweenController__.$_tweenPropList;
   delete _root.__tweenController__.$_tTime;
   delete _root.__tweenController__.onEnterFrame;
   _root.__tweenController__.removeMovieClip();
};
ASSetPropFlags(_global, "$removeTweenController", 1, 0);
_global.$addTween = function(mtarget, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2, extras) /*: 35 5 6 13 29 28 10 30 33 31 34 */
{
   if(timeSeconds == undefined)
   {
      timeSeconds = 0;
   }
   if(animType == undefined || animType == "")
   {
      animType = "easeOutExpo";
   }
   if(delay == undefined)
   {
      delay = 0;
   }
   if(typeof prop == "string")
   {
      _loc7_ = [prop];
      _loc11_ = [mtarget[prop]];
      _loc9_ = [propDest];
   }
   else
   {
      _loc7_ = [];
      _loc11_ = [];
      _loc9_ = [];
      for(var _loc32_ in prop)
      {
         _loc11_.push(mtarget[prop[_loc32_]]);
      }
      for(var _loc32_ in prop)
      {
         _loc7_.push(prop[_loc32_]);
      }
      for(var _loc32_ in propDest)
      {
         _loc9_.push(propDest[_loc32_]);
      }
   }
   var _loc12_ = false;
   if(_root.__tweenController__ == undefined)
   {
      _global.$createTweenController();
   }
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc8_ = _root.__tweenController__.$_tTime;
   for(var _loc32_ in _loc11_)
   {
      if(_loc9_[_loc32_] != undefined && !mtarget.$_isTweenLocked)
      {
         if(mtarget.$_tweenCount > 0)
         {
            for(_loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
            {
               if(_loc4_[_loc3_]._targ == mtarget && _loc4_[_loc3_]._prop == _loc7_[_loc32_])
               {
                  if(_loc8_ + delay * 1000 < _loc4_[_loc3_]._timeDest)
                  {
                     _loc4_.splice(_loc3_, 1);
                     _loc3_--;
                     mtarget.$_tweenCount--;
                  }
               }
            }
         }
         _loc4_.push({_prop: _loc7_[_loc32_], _targ: mtarget, _propStart: undefined, _propDest: _loc9_[_loc32_], _timeStart: _loc8_, _timeDest: _loc8_ + timeSeconds * 1000, _animType: animType, _extra1: extra1, _extra2: extra2, _extras: extras, _delay: delay, _isPaused: false, _timePaused: 0, _callback: _loc12_ ? undefined : callback});
         mtarget.$_tweenCount = mtarget.$_tweenCount > 0 ? mtarget.$_tweenCount + 1 : 1;
         _loc12_ = true;
      }
   }
   ASSetPropFlags(mtarget, "$_tweenCount", 1, 0);
};
ASSetPropFlags(_global, "$addTween", 1, 0);
_global.$updateTweens = function() /*: 20 */
{
   var _loc8_ = this.$_tTime = getTimer();
   for(var _loc6_ = 0; _loc6_ < this.$_tweenPropList.length; _loc6_++)
   {
      _loc3_ = this.$_tweenPropList[_loc6_];
      if(_loc3_._targ.toString() == undefined)
      {
         this.$_tweenPropList.splice(_loc6_, 1);
         _loc6_--;
      }
      else if(_loc3_._timeStart + _loc3_._delay * 1000 <= _loc8_ && !_loc3_._isPaused)
      {
         if(_loc3_._propStart == undefined)
         {
            if(_loc3_._prop.substr(0, 10) == "__special_")
            {
               if(_loc3_._prop == "__special_mc_frame__")
               {
                  _loc3_._propStart = _loc3_._targ._currentframe;
               }
               else if(_loc3_._prop == "__special_mc_ra__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ra;
               }
               else if(_loc3_._prop == "__special_mc_rb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().rb;
               }
               else if(_loc3_._prop == "__special_mc_ga__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ga;
               }
               else if(_loc3_._prop == "__special_mc_gb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().gb;
               }
               else if(_loc3_._prop == "__special_mc_ba__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ba;
               }
               else if(_loc3_._prop == "__special_mc_bb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().bb;
               }
               else if(_loc3_._prop == "__special_mc_aa__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().aa;
               }
               else if(_loc3_._prop == "__special_mc_ab__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ab;
               }
               else if(_loc3_._prop == "__special_text_r__")
               {
                  _loc3_._propStart = _loc3_._targ.textColor >> 16;
               }
               else if(_loc3_._prop == "__special_text_g__")
               {
                  _loc3_._propStart = (_loc3_._targ.textColor & 65280) >> 8;
               }
               else if(_loc3_._prop == "__special_text_b__")
               {
                  _loc3_._propStart = _loc3_._targ.textColor & 255;
               }
               else if(_loc3_._prop == "__special_sound_volume__")
               {
                  _loc3_._propStart = _loc3_._targ.getVolume();
               }
               else if(_loc3_._prop == "__special_sound_pan__")
               {
                  _loc3_._propStart = _loc3_._targ.getPan();
               }
               else if(_loc3_._prop == "__special_bst_t__")
               {
                  _loc3_._propStart = 0;
                  _loc3_._extras.__special_bst_ix__ = _loc3_._targ._x;
                  _loc3_._extras.__special_bst_iy__ = _loc3_._targ._y;
               }
               else if(_loc3_._prop == "__special_blur_x__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BlurFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_blur_y__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BlurFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_color__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].color;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 16777215;
                  }
               }
               else if(_loc3_._prop == "__special_glow_alpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].alpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_glow_blurX__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_blurY__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_strength__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].strength;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_distance__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].distance;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_angle__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].angle;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 45;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_highlightColor__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].highlightColor;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 16777215;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_highlightAlpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].highlightAlpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_shadowColor__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].shadowColor;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_shadowAlpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].shadowAlpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_blurX__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_blurY__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_strength__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].strength;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else
               {
                  _loc3_._propStart = _loc3_._targ[_loc3_._prop];
               }
            }
            else
            {
               _loc3_._propStart = _loc3_._targ[_loc3_._prop];
            }
         }
         _loc10_ = _loc3_._timeDest + _loc3_._delay * 1000;
         if(_loc10_ <= _loc8_)
         {
            _loc4_ = _loc3_._propDest;
         }
         else
         {
            _loc4_ = _global.findTweenValue(_loc3_._propStart, _loc3_._propDest, _loc3_._timeStart, _loc8_ - _loc3_._delay * 1000, _loc3_._timeDest, _loc3_._animType, _loc3_._extra1, _loc3_._extra2);
         }
         _loc3_._targ[_loc3_._prop] = _loc3_._extras.mustRound ? Math.round(_loc4_) : _loc4_;
         if(_loc3_._prop == "__special_mc_frame__")
         {
            _loc3_._targ.gotoAndStop(Math.round(_loc4_));
         }
         else if(_loc3_._prop == "__special_mc_ra__")
         {
            new Color(_loc3_._targ).setTransform({ra: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_rb__")
         {
            new Color(_loc3_._targ).setTransform({rb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ga__")
         {
            new Color(_loc3_._targ).setTransform({ga: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_gb__")
         {
            new Color(_loc3_._targ).setTransform({gb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ba__")
         {
            new Color(_loc3_._targ).setTransform({ba: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_bb__")
         {
            new Color(_loc3_._targ).setTransform({bb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_aa__")
         {
            new Color(_loc3_._targ).setTransform({aa: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ab__")
         {
            new Color(_loc3_._targ).setTransform({ab: _loc4_});
         }
         if(_loc3_._prop == "__special_bst_t__")
         {
            _loc7_ = _loc3_._extras;
            _loc9_ = _global.findPointOnCurve(_loc7_.__special_bst_ix__, _loc7_.__special_bst_iy__, _loc7_.__special_bst_cx__, _loc7_.__special_bst_cy__, _loc7_.__special_bst_dx__, _loc7_.__special_bst_dy__, _loc4_);
            if(_loc3_._extras.mustRound)
            {
               _loc3_._targ._x = Math.round(_loc9_.x);
               _loc3_._targ._y = Math.round(_loc9_.y);
            }
            else
            {
               _loc3_._targ._x = _loc9_.x;
               _loc3_._targ._y = _loc9_.y;
            }
         }
         if(typeof _loc3_._targ != "movieclip" && _loc3_._prop == "__special_text_b__")
         {
            _loc3_._targ.textColor = (_loc3_._targ.__special_text_r__ << 16) + (_loc3_._targ.__special_text_g__ << 8) + _loc3_._targ.__special_text_b__;
         }
         if(_loc3_._prop == "__special_sound_volume__")
         {
            _loc3_._targ.setVolume(_loc4_);
         }
         if(_loc3_._prop == "__special_sound_pan__")
         {
            _loc3_._targ.setPan(_loc4_);
         }
         if(_loc3_._prop == "__special_blur_x__")
         {
            _global.$setFilterProperty(_loc3_._targ, "blur_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_blur_y__")
         {
            _global.$setFilterProperty(_loc3_._targ, "blur_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_color__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_color", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_alpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_alpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_blurX__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_blurY__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_strength__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_strength", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_distance__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_distance", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_angle__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_angle", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_highlightColor__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_highlightColor", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_highlightAlpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_highlightAlpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_shadowColor__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_shadowColor", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_shadowAlpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_shadowAlpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_blurX__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_blurY__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_strength__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_strength", _loc4_, _loc3_._extras);
         }
         if(_loc3_._targ.onTweenUpdate != undefined)
         {
            _loc3_._targ.onTweenUpdate(_loc3_._prop);
         }
         if(_loc10_ <= _loc8_)
         {
            if(_loc3_._targ.onTweenComplete != undefined)
            {
               _loc3_._targ.onTweenComplete(_loc3_._prop);
            }
            _global.$stopTween(_loc3_._targ, [_loc3_._prop], false);
            _loc6_--;
            if(_loc3_._callback != undefined)
            {
               if(_global.backwardCallbackTweening)
               {
                  _loc11_ = _loc3_._targ.createEmptyMovieClip("__child__", 122344);
                  _loc3_._callback.apply(_loc11_, null);
                  _loc11_.removeMovieClip();
               }
               else
               {
                  _loc3_._callback.apply(_loc3_._targ, null);
               }
            }
         }
      }
   }
   if(this.$_tweenPropList.length == 0)
   {
      _global.$removeTweenController();
   }
};
ASSetPropFlags(_global, "$updateTween", 1, 0);
_global.$stopTween = function(mtarget, props, wipeFuture)
{
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc7_ = undefined;
   for(var _loc9_ in _loc4_)
   {
      _loc7_ = _loc4_[_loc9_]._prop;
      for(_loc5_ = 0; _loc5_ < props.length || _loc5_ < 1 && props == undefined; _loc5_++)
      {
         if(_loc4_[_loc9_]._targ == mtarget && (_loc7_ == props[_loc5_] || props == undefined) && (wipeFuture || _loc4_[_loc9_]._timeDest + _loc4_[_loc9_]._delay * 1000 <= getTimer()))
         {
            switch(_loc7_)
            {
               case "__special_mc_frame__":
               case "__special_mc_ra__":
               case "__special_mc_rb__":
               case "__special_mc_ga__":
               case "__special_mc_gb__":
               case "__special_mc_ba__":
               case "__special_mc_bb__":
               case "__special_mc_aa__":
               case "__special_mc_ab__":
               case "__special_sound_volume__":
               case "__special_bst_t__":
                  delete mtarget[_loc7_];
                  break;
               case "__special_text_b__":
                  delete mtarget.__special_text_r__;
                  delete mtarget.__special_text_g__;
                  delete mtarget.__special_text_b__;
                  break;
            }
            _loc4_.splice(_loc9_, 1);
         }
      }
   }
   if(props == undefined)
   {
      delete mtarget.$_tweenCount;
   }
   else
   {
      mtarget.$_tweenCount = 0;
      for(var _loc9_ in _loc4_)
      {
         if(_loc4_[_loc9_]._targ == mtarget)
         {
            mtarget.$_tweenCount++;
         }
      }
      if(mtarget.$_tweenCount == 0)
      {
         delete mtarget.$_tweenCount;
      }
   }
   if(_loc4_.length == 0)
   {
      _global.$removeTweenController();
   }
};
ASSetPropFlags(_global, "$stopTween", 1, 0);
_global.$setFilterProperty = function(mtarget, propName, propValue, extras)
{
   var _loc1_ = undefined;
   var _loc7_ = false;
   var _loc3_ = [];
   for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
   {
      _loc3_.push(mtarget.filters[_loc1_]);
   }
   if(propName.substr(0, 5) == "blur_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.BlurFilter)
         {
            _loc3_[_loc1_][propName.substr(5)] = propValue;
            if(extras.__special_blur_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_blur_quality__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc9_ = undefined;
         _loc8_ = extras.__special_blur_quality__ == undefined ? 2 : extras.__special_blur_quality__;
         if(propName == "blur_blurX")
         {
            _loc9_ = new flash.filters.BlurFilter(propValue, 0, _loc8_);
         }
         if(propName == "blur_blurY")
         {
            _loc9_ = new flash.filters.BlurFilter(0, propValue, _loc8_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else if(propName.substr(0, 5) == "glow_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.GlowFilter)
         {
            _loc3_[_loc1_][propName.substr(5)] = propValue;
            if(extras.__special_glow_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_glow_quality__;
            }
            if(extras.__special_glow_inner__ != undefined)
            {
               _loc3_[_loc1_].inner = extras.__special_glow_inner__;
            }
            if(extras.__special_glow_knockout__ != undefined)
            {
               _loc3_[_loc1_].knockout = extras.__special_glow_knockout__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc8_ = extras.__special_glow_quality__ == undefined ? 2 : extras.__special_glow_quality__;
         _loc12_ = extras.__special_glow_inner__ == undefined ? false : extras.__special_glow_inner__;
         _loc10_ = extras.__special_glow_knockout__ == undefined ? false : extras.__special_glow_knockout__;
         if(propName == "glow_color")
         {
            _loc9_ = new flash.filters.GlowFilter(propValue, 1, 0, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_alpha")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, propValue, 0, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_blurX")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, propValue, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_blurY")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, 0, propValue, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_strength")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, 0, 0, propValue, _loc8_, _loc12_, _loc10_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else if(propName.substr(0, 6) == "bevel_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.BevelFilter)
         {
            _loc3_[_loc1_][propName.substr(6)] = propValue;
            if(extras.__special_bevel_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_bevel_quality__;
            }
            if(extras.__special_bevel_type__ != undefined)
            {
               _loc3_[_loc1_].inner = extras.__special_bevel_type__;
            }
            if(extras.__special_bevel_knockout__ != undefined)
            {
               _loc3_[_loc1_].knockout = extras.__special_bevel_knockout__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc8_ = extras.__special_bevel_quality__ == undefined ? 2 : extras.__special_bevel_quality__;
         _loc11_ = extras.__special_bevel_type__ == undefined ? "inner" : extras.__special_bevel_type__;
         _loc10_ = extras.__special_bevel_knockout__ == undefined ? false : extras.__special_bevel_knockout__;
         if(propName == "bevel_distance")
         {
            _loc9_ = new flash.filters.BevelFilter(propValue, 45, 16777215, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_angle")
         {
            _loc9_ = new flash.filters.BevelFilter(0, propValue, 16777215, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_highlightColor")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, propValue, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_highlightAlpha")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, propValue, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_shadowColor")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, propValue, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_shadowAlpha")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, propValue, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_blurX")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, propValue, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_blurY")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, 0, propValue, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_strength")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, 0, 0, propValue, _loc8_, _loc11_, _loc10_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else
   {
      return;
   }
   mtarget.filters = _loc3_;
};
MovieClip.prototype.tween = TextField.prototype.tween = Sound.prototype.tween = function(prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 3 5 6 9 7 4 10 8 */
{
   _global.$addTween(this, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "tween", 1, 0);
ASSetPropFlags(TextField.prototype, "tween", 1, 0);
ASSetPropFlags(Sound.prototype, "tween", 1, 0);
MovieClip.prototype.roundedTween = TextField.prototype.roundedTween = Sound.prototype.roundedTween = function(prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 6 7 10 8 5 11 9 */
{
   _global.$addTween(this, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedTween", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedTween", 1, 0);
ASSetPropFlags(Sound.prototype, "roundedTween", 1, 0);
MovieClip.prototype.stopTween = TextField.prototype.stopTween = Sound.prototype.stopTween = function(props)
{
   if(typeof props == "string")
   {
      props = [props];
   }
   if(props != undefined)
   {
      for(_loc4_ = 1; _loc4_ < arguments.length; _loc4_++)
      {
         props.push(arguments[_loc4_]);
      }
   }
   _global.$stopTween(this, props, true);
};
ASSetPropFlags(MovieClip.prototype, "stopTween", 1, 0);
ASSetPropFlags(TextField.prototype, "stopTween", 1, 0);
ASSetPropFlags(Sound.prototype, "stopTween", 1, 0);
MovieClip.prototype.pauseTween = TextField.prototype.pauseTween = Sound.prototype.pauseTween = function(props)
{
   if(props != undefined)
   {
      if(typeof props == "string")
      {
         props = [props];
      }
      for(_loc6_ = 1; _loc6_ < Arguments.length; _loc6_++)
      {
         props.push(Arguments[_loc6_]);
      }
   }
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc5_ = undefined;
   for(var _loc7_ in _loc4_)
   {
      if(_loc4_[_loc7_]._targ == this && !_loc4_[_loc7_]._isPaused)
      {
         if(props != undefined)
         {
            _loc5_ = false;
            for(var _loc6_ in props)
            {
               if(props[_loc6_] == _loc4_[_loc7_]._prop)
               {
                  _loc5_ = true;
                  break;
               }
            }
         }
         if(props == undefined || _loc5_)
         {
            _loc4_[_loc7_]._isPaused = true;
            _loc4_[_loc7_]._timePaused = _root.__tweenController__.$_tTime;
         }
      }
   }
};
ASSetPropFlags(MovieClip.prototype, "pauseTween", 1, 0);
ASSetPropFlags(TextField.prototype, "pauseTween", 1, 0);
ASSetPropFlags(Sound.prototype, "pauseTween", 1, 0);
MovieClip.prototype.resumeTween = TextField.prototype.resumeTween = Sound.prototype.resumeTween = function(props)
{
   if(props != undefined)
   {
      if(typeof props == "string")
      {
         props = [props];
      }
      for(_loc7_ = 1; _loc7_ < Arguments.length; _loc7_++)
      {
         props.push(Arguments[_loc7_]);
      }
   }
   var _loc3_ = _root.__tweenController__.$_tweenPropList;
   var _loc5_ = undefined;
   var _loc6_ = undefined;
   for(var _loc8_ in _loc3_)
   {
      if(_loc3_[_loc8_]._targ == this && _loc3_[_loc8_]._isPaused)
      {
         if(props != undefined)
         {
            _loc5_ = false;
            for(var _loc7_ in props)
            {
               if(props[_loc7_] == _loc3_[_loc8_]._prop)
               {
                  _loc5_ = true;
                  break;
               }
            }
         }
         if(props == undefined || _loc5_)
         {
            _loc3_[_loc8_]._isPaused = false;
            _loc6_ = _root.__tweenController__.$_tTime - _loc3_[_loc8_]._timePaused;
            _loc3_[_loc8_]._timeStart += _loc6_;
            _loc3_[_loc8_]._timeDest += _loc6_;
            _loc3_[_loc8_]._timePaused = 0;
         }
      }
   }
};
ASSetPropFlags(MovieClip.prototype, "resumeTween", 1, 0);
ASSetPropFlags(TextField.prototype, "resumeTween", 1, 0);
ASSetPropFlags(Sound.prototype, "resumeTween", 1, 0);
MovieClip.prototype.lockTween = TextField.prototype.lockTween = Sound.prototype.lockTween = function()
{
   this.$_isTweenLocked = true;
   ASSetPropFlags(this, "this.$_isTweenLocked", 1, 0);
};
ASSetPropFlags(MovieClip.prototype, "lockTween", 1, 0);
ASSetPropFlags(TextField.prototype, "lockTween", 1, 0);
ASSetPropFlags(Sound.prototype, "lockTween", 1, 0);
MovieClip.prototype.unlockTween = TextField.prototype.unlockTween = Sound.prototype.unlockTween = function()
{
   delete this.$_isTweenLocked;
};
ASSetPropFlags(MovieClip.prototype, "unlockTween", 1, 0);
ASSetPropFlags(TextField.prototype, "unlockTween", 1, 0);
ASSetPropFlags(Sound.prototype, "unlockTween", 1, 0);
MovieClip.prototype.getTweens = TextField.prototype.getTweens = Sound.prototype.getTweens = function()
{
   return this.$_tweenCount;
};
ASSetPropFlags(MovieClip.prototype, "getTweens", 1, 0);
ASSetPropFlags(TextField.prototype, "getTweens", 1, 0);
ASSetPropFlags(Sound.prototype, "getTweens", 1, 0);
MovieClip.prototype.isTweening = TextField.prototype.isTweening = Sound.prototype.isTweening = function()
{
   return this.$_tweenCount > 0 ? true : false;
};
ASSetPropFlags(MovieClip.prototype, "isTweening", 1, 0);
ASSetPropFlags(TextField.prototype, "isTweening", 1, 0);
ASSetPropFlags(Sound.prototype, "isTweening", 1, 0);
MovieClip.prototype.alphaTo = TextField.prototype.alphaTo = function(propDest_a, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 5 4 8 6 3 9 7 */
{
   _global.$addTween(this, "_alpha", propDest_a, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "alphaTo", 1, 0);
ASSetPropFlags(TextField.prototype, "alphaTo", 1, 0);
MovieClip.prototype.frameTo = function(propDest_frame, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 9 4 7 5 3 8 6 */
{
   _global.$addTween(this, "__special_mc_frame__", propDest_frame, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "frameTo", 1, 0);
MovieClip.prototype.resizeTo = TextField.prototype.resizeTo = function(propDest_width, propDest_height, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 8 6 4 9 5 3 10 7 */
{
   _global.$addTween(this, ["_width", "_height"], [propDest_width, propDest_height], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "resizeTo", 1, 0);
ASSetPropFlags(TextField.prototype, "resizeTo", 1, 0);
MovieClip.prototype.rotateTo = TextField.prototype.rotateTo = function(propDest_rotation, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_rotation", propDest_rotation, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "rotateTo", 1, 0);
ASSetPropFlags(TextField.prototype, "rotateTo", 1, 0);
MovieClip.prototype.scaleTo = TextField.prototype.scaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, ["_xscale", "_yscale"], [propDest_scale, propDest_scale], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "scaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "scaleTo", 1, 0);
MovieClip.prototype.xScaleTo = TextField.prototype.xScaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_xscale", propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "xScaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xScaleTo", 1, 0);
MovieClip.prototype.yScaleTo = TextField.prototype.yScaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_yscale", propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "yScaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yScaleTo", 1, 0);
TextField.prototype.scrollTo = function(propDest_scroll, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 5 4 8 6 3 9 7 */
{
   _global.$addTween(this, "scroll", propDest_scroll, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(TextField.prototype, "scrollTo", 1, 0);
MovieClip.prototype.slideTo = TextField.prototype.slideTo = function(propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 5 3 6 9 7 4 10 8 */
{
   _global.$addTween(this, ["_x", "_y"], [propDest_x, propDest_y], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "slideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "slideTo", 1, 0);
MovieClip.prototype.roundedSlideTo = TextField.prototype.roundedSlideTo = function(propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 6 4 7 10 8 5 11 9 */
{
   _global.$addTween(this, ["_x", "_y"], [propDest_x, propDest_y], timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedSlideTo", 1, 0);
MovieClip.prototype.xSlideTo = TextField.prototype.xSlideTo = function(propDest_x, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "_x", propDest_x, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "xSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xSlideTo", 1, 0);
MovieClip.prototype.roundedXSlideTo = TextField.prototype.roundedXSlideTo = function(propDest_x, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 5 6 9 7 4 10 8 */
{
   _global.$addTween(this, "_x", propDest_x, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedXSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedXSlideTo", 1, 0);
MovieClip.prototype.ySlideTo = TextField.prototype.ySlideTo = function(propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_y", propDest_y, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "ySlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "ySlideTo", 1, 0);
MovieClip.prototype.roundedYSlideTo = TextField.prototype.roundedYSlideTo = function(propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 4 6 9 7 5 10 8 */
{
   _global.$addTween(this, "_y", propDest_y, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedYSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedYSlideTo", 1, 0);
MovieClip.prototype.bezierSlideTo = TextField.prototype.bezierSlideTo = function(cpoint_x, cpoint_y, propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 14 9 8 6 4 7 12 10 5 13 11 */
{
   var _loc3_ = new Object();
   _loc3_.__special_bst_ix__ = undefined;
   _loc3_.__special_bst_iy__ = undefined;
   _loc3_.__special_bst_cx__ = cpoint_x;
   _loc3_.__special_bst_cy__ = cpoint_y;
   _loc3_.__special_bst_dx__ = propDest_x;
   _loc3_.__special_bst_dy__ = propDest_y;
   _global.$addTween(this, "__special_bst_t__", 1, timeSeconds, animType, delay, callback, extra1, extra2, _loc3_);
};
ASSetPropFlags(MovieClip.prototype, "bezierSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "bezierSlideTo", 1, 0);
MovieClip.prototype.roundedBezierSlideTo = TextField.prototype.roundedBezierSlideTo = function(cpoint_x, cpoint_y, propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 14 9 8 6 4 7 12 10 5 13 11 */
{
   var _loc3_ = new Object();
   _loc3_.__special_bst_ix__ = undefined;
   _loc3_.__special_bst_iy__ = undefined;
   _loc3_.__special_bst_cx__ = cpoint_x;
   _loc3_.__special_bst_cy__ = cpoint_y;
   _loc3_.__special_bst_dx__ = propDest_x;
   _loc3_.__special_bst_dy__ = propDest_y;
   _loc3_.mustRound = true;
   _global.$addTween(this, "__special_bst_t__", 1, timeSeconds, animType, delay, callback, extra1, extra2, _loc3_);
};
ASSetPropFlags(MovieClip.prototype, "roundedBezierSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedBezierSlideTo", 1, 0);
Sound.prototype.volumeTo = function(propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "__special_sound_volume__", propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(Sound.prototype, "volumeTo", 1, 0);
Sound.prototype.panTo = function(propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "__special_sound_pan__", propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(Sound.prototype, "panTo", 1, 0);
MovieClip.prototype.colorTo = function(propDest_color, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 2 7 10 8 6 11 9 */
{
   if(propDest_color == null)
   {
      this.colorTransformTo(100, 0, 100, 0, 100, 0, undefined, undefined, timeSeconds, animType, delay, callback, extra1, extra2);
   }
   else
   {
      _loc3_ = propDest_color >> 16;
      _loc5_ = (propDest_color & 65280) >> 8;
      _loc4_ = propDest_color & 255;
      this.colorTransformTo(0, _loc3_, 0, _loc5_, 0, _loc4_, undefined, undefined, timeSeconds, animType, delay, callback, extra1, extra2);
   }
};
ASSetPropFlags(MovieClip.prototype, "colorTo", 1, 0);
TextField.prototype.colorTo = function(propDest_color, timeSeconds, animType, delay, callback, extra1, extra2) /*: 13 5 8 11 9 7 12 10 */
{
   var _loc3_ = propDest_color >> 16;
   var _loc6_ = (propDest_color & 65280) >> 8;
   var _loc4_ = propDest_color & 255;
   _global.$addTween(this, ["__special_text_r__", "__special_text_g__", "__special_text_b__"], [_loc3_, _loc6_, _loc4_], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(TextField.prototype, "colorTo", 1, 0);
MovieClip.prototype.colorTransformTo = function()
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_mc_ra__", "__special_mc_rb__", "__special_mc_ga__", "__special_mc_gb__", "__special_mc_ba__", "__special_mc_bb__", "__special_mc_aa__", "__special_mc_ab__"], [arguments[0].ra, arguments[0].rb, arguments[0].ga, arguments[0].gb, arguments[0].ba, arguments[0].bb, arguments[0].aa, arguments[0].ab], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6]);
   }
   else
   {
      _global.$addTween(this, ["__special_mc_ra__", "__special_mc_rb__", "__special_mc_ga__", "__special_mc_gb__", "__special_mc_ba__", "__special_mc_bb__", "__special_mc_aa__", "__special_mc_ab__"], [arguments[0], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[7]], arguments[8], arguments[9], arguments[10], arguments[11], arguments[12], arguments[13]);
   }
};
ASSetPropFlags(MovieClip.prototype, "colorTransformTo", 1, 0);
MovieClip.prototype.blurTo = TextField.prototype.blurTo = function() /*: 5 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [arguments[0].blurX, arguments[0].blurY], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_blur_quality__: arguments[0].quality});
   }
   else
   {
      _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [arguments[0], arguments[0]], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[7], {__special_blur_quality__: arguments[1]});
   }
};
ASSetPropFlags(MovieClip.prototype, "blurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "blurTo", 1, 0);
MovieClip.prototype.xyBlurTo = TextField.prototype.xyBlurTo = function(propDest_blurX, propDest_blurY, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 13 8 7 4 6 11 9 5 12 10 */
{
   _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [propDest_blurX, propDest_blurY], timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "xyBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyBlurTo", 1, 0);
MovieClip.prototype.xBlurTo = TextField.prototype.xBlurTo = function(propDest_blur, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 5 7 10 8 6 11 9 */
{
   _global.$addTween(this, "__special_blur_x__", propDest_blur, timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "xBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xBlurTo", 1, 0);
MovieClip.prototype.yBlurTo = TextField.prototype.yBlurTo = function(propDest_blur, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 5 7 10 8 6 11 9 */
{
   _global.$addTween(this, "__special_blur_y__", propDest_blur, timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "yBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yBlurTo", 1, 0);
MovieClip.prototype.glowTo = TextField.prototype.glowTo = function() /*: 7 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [arguments[0].color, arguments[0].alpha, arguments[0].blurX, arguments[0].blurY, arguments[0].strength], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_glow_quality__: arguments[0].quality, __special_glow_inner__: arguments[0].inner, __special_glow_knockout__: arguments[0].knockout});
   }
   else
   {
      _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [arguments[0], arguments[1], arguments[2], arguments[2], arguments[3]], arguments[7], arguments[8], arguments[9], arguments[10], arguments[11], arguments[12], {__special_glow_quality__: arguments[4], __special_glow_inner__: arguments[5], __special_glow_knockout__: arguments[6]});
   }
};
ASSetPropFlags(MovieClip.prototype, "glowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "glowTo", 1, 0);
MovieClip.prototype.xyGlowTo = TextField.prototype.xyGlowTo = function(propDest_color, propDest_alpha, propDest_blurX, propDest_blurY, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 20 18 19 12 11 8 6 9 14 10 16 13 7 17 15 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blurX, propDest_blurY, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xyGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyGlowTo", 1, 0);
MovieClip.prototype.xGlowTo = TextField.prototype.xGlowTo = function(propDest_color, propDest_alpha, propDest_blur, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 19 17 18 6 9 7 10 13 11 15 12 8 16 14 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xGlowTo", 1, 0);
MovieClip.prototype.yGlowTo = TextField.prototype.yGlowTo = function(propDest_color, propDest_alpha, propDest_blur, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 19 17 18 6 9 7 10 13 11 15 12 8 16 14 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurY__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "yGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yGlowTo", 1, 0);
MovieClip.prototype.bevelTo = TextField.prototype.bevelTo = function() /*: 7 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_strength__"], [arguments[0].distance, arguments[0].angle, arguments[0].highlightColor, arguments[0].highlightAlpha * 100, arguments[0].shadowColor, arguments[0].shadowAlpha * 100, arguments[0].blurX, arguments[0].blurY, arguments[0].strength], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_bevel_quality__: arguments[0].quality, __special_bevel_type__: arguments[0].type, __special_bevel_knockout__: arguments[0].knockout});
   }
   else
   {
      _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_strength__"], [arguments[0], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[6], arguments[7]], arguments[11], arguments[12], arguments[13], arguments[14], arguments[15], arguments[16], {__special_bevel_quality__: arguments[8], __special_bevel_type__: arguments[9], __special_bevel_knockout__: arguments[10]});
   }
};
ASSetPropFlags(MovieClip.prototype, "bevelTo", 1, 0);
ASSetPropFlags(TextField.prototype, "bevelTo", 1, 0);
MovieClip.prototype.xyBevelTo = TextField.prototype.xyBevelTo = function(propDest_distance, propDest_angle, propDest_highlightColor, propDest_highlightAlpha, propDest_shadowColor, propDest_shadowAlpha, propDest_blurX, propDest_blurY, propDest_strength, quality, type, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 22 15 18 9 12 6 11 0 0 10 7 21 16 13 19 14 8 20 17 */
{
   _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_blurY__", "__special_bevel_strength__"], [propDest_distance, propDest_angle, propDest_highlightColor, propDest_highlightAlpha, propDest_shadowColor, propDest_shadowAlpha, propDest_blur, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_bevel_quality__: quality, __special_bevel_type__: type, __special_bevel_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xyBevelTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyBevelTo", 1, 0);
_global.findPointOnCurve = function(p1x, p1y, cx, cy, p2x, p2y, t) /*: 10 3 2 8 7 6 9 1 */
{
   return {x: p1x + t * (2 * (1 - t) * (cx - p1x) + t * (p2x - p1x)), y: p1y + t * (2 * (1 - t) * (cy - p1y) + t * (p2y - p1y))};
};
ASSetPropFlags(_global, "findPointOnCurve", 1, 0);
_global.findTweenColor = function(objProp, tTime)
{
   var _loc8_ = objProp._propStart >> 16;
   var _loc4_ = objProp._propDest >> 16;
   var _loc5_ = objProp._propStart >> 8 & 255;
   var _loc6_ = objProp._propDest >> 8 & 255;
   var _loc9_ = objProp._propStart & 255;
   var _loc7_ = objProp._propDest & 255;
   var _loc12_ = Math.round(_global.findTweenValue(_loc8_, _loc4_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   var _loc10_ = Math.round(_global.findTweenValue(_loc5_, _loc6_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   var _loc3_ = Math.round(_global.findTweenValue(_loc9_, _loc7_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   return (_loc12_ << 16) + (_loc10_ << 8) + _loc3_;
};
_global.findTweenValue = function(_propStart, _propDest, _timeStart, _timeNow, _timeDest, _animType, _extra1, _extra2) /*: 16 8 14 10 13 12 9 11 15 */
{
   var _loc1_ = _timeNow - _timeStart;
   var _loc4_ = _propStart;
   var _loc2_ = _propDest - _propStart;
   var _loc3_ = _timeDest - _timeStart;
   var _loc6_ = _extra1;
   var _loc7_ = _extra2;
   var _loc5_ = _extra1;
   switch(_animType.toLowerCase())
   {
      case "linear":
         return _loc2_ * _loc1_ / _loc3_ + _loc4_;
      case "easeinquad":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ + _loc4_;
      case "easeoutquad":
         return -_loc2_ * (_loc1_ /= _loc3_) * (_loc1_ - 2) + _loc4_;
      case "easeinoutquad":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ + _loc4_;
         }
         return -_loc2_ / 2 * (--_loc1_ * (_loc1_ - 2) - 1) + _loc4_;
      case "easeoutinquad":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuad") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuad") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeincubic":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ + _loc4_;
      case "easeoutcubic":
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ + 1) + _loc4_;
      case "easeinoutcubic":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ + 2) + _loc4_;
      case "easeoutincubic":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutCubic") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInCubic") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinquart":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ * _loc1_ + _loc4_;
      case "easeoutquart":
         return -_loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ * _loc1_ - 1) + _loc4_;
      case "easeinoutquart":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return -_loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ * _loc1_ - 2) + _loc4_;
      case "easeoutinquart":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuart") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuart") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinquint":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
      case "easeoutquint":
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + 1) + _loc4_;
      case "easeinoutquint":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + 2) + _loc4_;
      case "easeoutinquint":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuint") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuint") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinsine":
         return -_loc2_ * Math.cos(_loc1_ / _loc3_ * 1.5707963267948966) + _loc2_ + _loc4_;
      case "easeoutsine":
         return _loc2_ * Math.sin(_loc1_ / _loc3_ * 1.5707963267948966) + _loc4_;
      case "easeinoutsine":
         return -_loc2_ / 2 * (Math.cos(3.141592653589793 * _loc1_ / _loc3_) - 1) + _loc4_;
      case "easeoutinsine":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutSine") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInSine") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinexpo":
         return _loc1_ == 0 ? _loc4_ : _loc2_ * Math.pow(2, 10 * (_loc1_ / _loc3_ - 1)) + _loc4_;
      case "easeoutexpo":
         return _loc1_ == _loc3_ ? _loc4_ + _loc2_ : _loc2_ * (-Math.pow(2, -10 * _loc1_ / _loc3_) + 1) + _loc4_;
      case "easeinoutexpo":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if(_loc1_ == _loc3_)
         {
            return _loc4_ + _loc2_;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * Math.pow(2, 10 * (_loc1_ - 1)) + _loc4_;
         }
         return _loc2_ / 2 * (-Math.pow(2, -10 * --_loc1_) + 2) + _loc4_;
      case "easeoutinexpo":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if(_loc1_ == _loc3_)
         {
            return _loc4_ + _loc2_;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * (-Math.pow(2, -10 * _loc1_ / 1) + 1) + _loc4_;
         }
         return _loc2_ / 2 * (Math.pow(2, 10 * (_loc1_ - 2) / 1) + 1) + _loc4_;
      case "easeincirc":
         return -_loc2_ * (Math.sqrt(1 - (_loc1_ /= _loc3_) * _loc1_) - 1) + _loc4_;
      case "easeoutcirc":
         return _loc2_ * Math.sqrt(1 - (_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_) + _loc4_;
      case "easeinoutcirc":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return -_loc2_ / 2 * (Math.sqrt(1 - _loc1_ * _loc1_) - 1) + _loc4_;
         }
         return _loc2_ / 2 * (Math.sqrt(1 - (_loc1_ -= 2) * _loc1_) + 1) + _loc4_;
      case "easeoutincirc":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutCirc") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInCirc") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_) == 1)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.3;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         return 0 - _loc6_ * Math.pow(2, 10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) + _loc4_;
      case "easeoutelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_) == 1)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.3;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         return _loc6_ * Math.pow(2, -10 * _loc1_) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) + _loc2_ + _loc4_;
      case "easeinoutelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_ / 2) == 2)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.44999999999999996;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         if(_loc1_ < 1)
         {
            return -0.5 * (_loc6_ * Math.pow(2, 10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_)) + _loc4_;
         }
         return _loc6_ * Math.pow(2, -10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) * 0.5 + _loc2_ + _loc4_;
      case "easeoutinelastic":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutElastic") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInElastic") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * ((_loc5_ + 1) * _loc1_ - _loc5_) + _loc4_;
      case "easeoutback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * ((_loc5_ + 1) * _loc1_ + _loc5_) + 1) + _loc4_;
      case "easeinoutback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * (_loc1_ * _loc1_ * (((_loc5_ *= 1.525) + 1) * _loc1_ - _loc5_)) + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * (((_loc5_ *= 1.525) + 1) * _loc1_ + _loc5_) + 2) + _loc4_;
      case "easeoutinback":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutBack") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInBack") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinbounce":
         return _loc2_ - findTweenValue(0, _loc2_, 0, _loc3_ - _loc1_, _loc3_, "easeOutBounce") + _loc4_;
      case "easeoutbounce":
         if((_loc1_ /= _loc3_) < 0.36363636363636365)
         {
            return _loc2_ * (7.5625 * _loc1_ * _loc1_) + _loc4_;
         }
         else if(_loc1_ < 0.7272727272727273)
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.5454545454545454) * _loc1_ + 0.75) + _loc4_;
         }
         else if(_loc1_ < 0.9090909090909091)
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.8181818181818182) * _loc1_ + 0.9375) + _loc4_;
         }
         else
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.9545454545454546) * _loc1_ + 0.984375) + _loc4_;
         }
      case "easeinoutbounce":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeInBounce") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeOutBounce") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeoutinbounce":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutBounce") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInBounce") * 0.5 + _loc2_ * 0.5 + _loc4_;
   }
   trace("MC TWEEN ### Error on transition: there's no \"" + _animType + "\" animation type.");
   return 0;
};
ASSetPropFlags(_global, "findTweenValue", 1, 0);
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
_root.loadSceneChars(6);
doPartialEnd = function()
{
   mhit._x = 1375;
   char3.alphaTo(50, 1, "linear", 0);
   char2.alphaTo(50, 1, "linear", 0, doPartialEnd2);
   char2.avatar.gotoAndPlay("grief");
   char3.avatar.gotoAndPlay("grief");
};
doPartialEnd2 = function()
{
   char3.alphaTo(100, 2, "linear", 0);
   char2.alphaTo(0, 2, "linear", 0, doFadeEnd);
   char2.avatar.gotoAndPlay("cry");
   char3.avatar.gotoAndPlay("cry");
};
setClicks = function()
{
   if(!char.avatar.checkItem(rootBookNum) && char.avatar.checkEvent("vampire_canFindBook"))
   {
      book_mc._visible = true;
      book_mc.id = "hit";
      book_mc.item = rootBookNum;
      book_mc.funcName = "itemHit";
      book_mc.onRollOver = _root.useArrow;
      book_mc.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   knight01.onRollOver = _root.useArrow;
   knight01.onRelease = function()
   {
      char.clickClipTarget(this);
      this.play();
   };
   knight02.onRollOver = _root.useArrow;
   knight02.onRelease = function()
   {
      char.clickClipTarget(this);
      this.play();
   };
   if(char.avatar.checkEvent("vampire_turnedCrank"))
   {
      dumbwaiter.gotoAndStop("done");
   }
   else if(char.avatar.checkEvent("vampire_dumbwaiterLever"))
   {
      dumbwaiter.gotoAndStop("end");
      lever.onRollOver = _root.useArrow;
      lever.onRelease = function()
      {
         char.clickClipTarget(dumbwaiter);
         dumbwaiter.targetFunction = function()
         {
            _root.manualSay(char, "It must move up\nfrom somewhere else.");
         };
      };
   }
   else
   {
      lever.onRollOver = _root.useArrow;
      lever.onRelease = function()
      {
         this.onRelease = function()
         {
            char.clickClipTarget(dumbwaiter);
            dumbwaiter.targetFunction = function()
            {
               _root.manualSay(char, "It must move up\nfrom somewhere else.");
            };
         };
         char.clickClipTarget(dumbwaiter);
         dumbwaiter.targetFunction = function()
         {
            delete this.targetFunction;
            char.avatar.completeEvent("vampire_dumbwaiterLever");
            dumbwaiter.play();
         };
      };
   }
};
checkCannonball = function()
{
   if(cannonball.hitTest(cannonhit) && char.avatar.checkEvent("vampire_dumbwaiterLever") && char.avatar.checkEvent("vampire_cannonBallGlow"))
   {
      delete poker.onEnterFrame;
      cannonball.slideTo(487, 1627, 1);
      local_data.data.vampire_cannonY = 1627;
      local_data.data.vampire_cannonX = 487;
      char.avatar.completeEvent("vampire_cannonDumbwaiter");
      cannonball.funcName = null;
      cannonball.id = null;
      moveHand();
   }
   else if(!char.avatar.checkEvent("vampire_cannonBallGlow"))
   {
      if(cannonball._x > 1310 && cannonball._x < 1450 && cannonball._currentframe < 3)
      {
         cannonball.play();
      }
      else if((cannonball._x < 1310 || cannonball._x > 1450) && cannonball._currentframe > 2)
      {
         cannonball.prevFrame();
      }
   }
};
finishedHeating = function()
{
   delete cannonhit2.onEnterFrame;
   char.avatar.completeEvent("vampire_cannonBallGlow");
   cannonPress();
};
cannonPress = function()
{
   cannonball.funcName = null;
   cannonball.id = null;
   cannonball.onRollOver = _root.useArrow;
   cannonball.onRelease = function()
   {
      if(char.avatar.checkEvent("vampire_cannonDumbwaiter"))
      {
         _root.manualSay(char, "I need to move the dumbwaiter.");
      }
      else
      {
         _root.manualSay(char, "It's too hot to touch.");
      }
   };
};
getMedallion = function()
{
   char._xscale = -char.charScale;
   _root.manualSay(char, "Looks like the count\nleft something behind.");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      char.clickClipTarget(pilehit);
      pilehit.targetFunction = function()
      {
         delete this.targetFunction;
         pile_mc.medallion._visible = false;
         _root.takeClick._visible = false;
         _root.pickedItem = medalNum;
         char.avatar.getItem(medalNum);
         _root.popup("congratsBonus.swf", true);
      };
   };
};
endKiss = function()
{
   char5.interaction = "phrase";
   char5.talkyText = "Thanks for helping Katya!";
   char6.interaction = "phrase";
   char6.talkyText = "I am glad it is over!";
   panChar = char;
   _root.manualSay(char, "Sheesh.");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      getMedallion();
   };
};
doChristopher = function()
{
   var cnt = 30;
   couple.alphaTo(100, 1);
   char5.targetX = char5._x = 2515;
   couple.onEnterFrame = function()
   {
      cnt--;
      if(cnt == 0)
      {
         delete this.onEnterFrame;
         char5.canRun = true;
         char5.maxSpeed = char5.runMaxSpeed;
         char6.canRun = true;
         char6.maxSpeed = char6.runMaxSpeed;
         panChar = char5;
         char5.clickClipTarget(hitclipA);
         char6.clickClipTarget(hitclipB);
         hitclipB.onEnterFrame = function()
         {
            if(char6._x >= 1600)
            {
               char5.canRun = false;
               char6.canRun = false;
            }
            if(char5._x > hitclipA._x - 5 && char5._x < hitclipA._x + 5)
            {
               delete this.onEnterFrame;
               char5.avatar.gotoAndPlay("sword");
               cnt = 0;
               hitclipB.onEnterFrame = function()
               {
                  if(cnt > 15)
                  {
                     delete this.onEnterFrame;
                     _root.manualSay(char5, "Katya, sweetheart, I’ve\ncome back to save you!");
                     char5.sayFunction = function()
                     {
                        delete this.sayFunction;
                        char6.avatar.gotoAndPlay("proud");
                        cnt = 0;
                        hitclipB.onEnterFrame = function()
                        {
                           if(cnt > 15)
                           {
                              delete this.onEnterFrame;
                              _root.manualSay(char6, "Oh, Christopher! My prince!");
                              char6.sayFunction = function()
                              {
                                 delete this.sayFunction;
                                 char6.avatar.head.mouth.gotoAndStop("kissgirl");
                                 char5.avatar.head.mouth.gotoAndStop("kissboy");
                                 char6.avatar.gotoAndPlay("kissstart");
                                 char5.avatar.gotoAndPlay("kissstart");
                              };
                           }
                           cnt++;
                        };
                     };
                  }
                  cnt++;
               };
            }
         };
      }
   };
};
showGlassEye = function()
{
   glasseye._visible = true;
   glasseye.id = "hit";
   glasseye.item = glassEyeNum;
   glasseye.funcName = "itemHit";
   glasseye.onRollOver = _root.useArrow;
   glasseye.onRelease = function()
   {
      char.clickClipTarget(this);
   };
};
showArmoryKey = function()
{
   key_mc._visible = true;
   key_mc.id = "hit";
   key_mc.item = armoryKeyNum;
   key_mc.funcName = "itemHit";
   key_mc.onRollOver = _root.useArrow;
   key_mc.onRelease = function()
   {
      char.clickClipTarget(this);
   };
};
useLog = function()
{
   if((char.currentHit == firehit || char.currentHit == bhit || char.currentHit == bhit1 || char.currentHit == mhit) && char.vSpeed == 0)
   {
      char1.targetX = char1._x = 1368;
      char1.targetY = char1._y = 1672;
      _root.closePopup();
      char.clickClipTarget(embers_mc);
      embers_mc.targetFunction = function()
      {
         delete this.targetFunction;
         _root.pickedItem = logNum;
         char.avatar.deleteItem(logNum);
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            delete this.giveFunction;
            log_mc._alpha = 100;
            char.avatar.completeEvent("vampire_usedLog");
         };
      };
   }
   else
   {
      _root.manualSay(char, "The log doesn't go here.");
   }
};
useGlassEye = function()
{
   if(char.currentHit == tigerhit && char.vSpeed == 0)
   {
      char1.targetX = char1._x = 960;
      char1.targetY = char1._y = 1014;
      _root.closePopup();
      char.clickClipTarget(hit1);
      hit1.targetFunction = function()
      {
         delete this.targetFunction;
         _root.pickedItem = glassEyeNum;
         char.avatar.deleteItem(glassEyeNum);
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            delete this.giveFunction;
            eyein._visible = true;
            showArmoryKey();
            char.avatar.completeEvent("vampire_usedGlassEye");
            mouth.tween("_y", 1036, 1);
            key_mc.tween("_y", 1128, 1);
         };
      };
   }
   else
   {
      _root.manualSay(char, "I need to find what\nthis eye belongs in.");
   }
};
useArmoryKey = function()
{
   if(char.currentHit == armoryhit && char.vSpeed == 0)
   {
      char1.targetX = char1._x = 208;
      char1.targetY = char1._y = 1658;
      _root.closePopup();
      char.clickClipTarget(armoryhit);
      armoryhit.targetFunction = function()
      {
         delete this.targetFunction;
         _root.pickedItem = armoryKeyNum;
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            delete this.giveFunction;
            char.avatar.completeEvent("vampire_openedArmory");
            char.loadScene("Armory", 1590, 1755, "Vampire");
            delete doorhitter.onRollOver;
            delete doorhitter.onRelease;
         };
      };
   }
   else
   {
      _root.manualSay(char, "This key opens the Armory.");
   }
};
crowbarPop = function()
{
   char.avatar.completeEvent("vampire_openedGreatHall");
   castleExit._x = 2495;
   door_mc.gotoAndPlay(2);
   doorhitter2._visible = false;
};
useCrowbar = function()
{
   if(char.avatar.checkEvent("vampire_openedGreatHall"))
   {
      _root.manualSay(char, "There is nothing to use it on.");
   }
   else if(char.currentHit == mainhit && char.vSpeed == 0)
   {
      _root.closePopup();
      char.clickClipTarget(mainhit);
      mainhit.targetFunction = function()
      {
         delete this.targetFunction;
         _root.takeClick._visible = true;
         if(char._xscale < 0)
         {
            char._xscale = -char._xscale;
         }
         char.action("crowbarhigh");
      };
   }
   else
   {
      _root.manualSay(char, "I can use this to break\nthe chains on the door.");
   }
};
useVampireNovel = function()
{
   if((char.currentHit == firehit || char.currentHit == bhit || char.currentHit == bhit1 || char.currentHit == mhit) && char.vSpeed == 0)
   {
      if(char.avatar.checkEvent("vampire_usedLog"))
      {
         char1.targetX = char1._x = 1368;
         char1.targetY = char1._y = 1672;
         _root.closePopup();
         char.clickClipTarget(embers_mc);
         embers_mc.targetFunction = function()
         {
            delete this.targetFunction;
            _root.pickedItem = vampireNovelNum;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               delete this.giveFunction;
               if(!char.avatar.checkEvent("vampire_usedVampireNovel"))
               {
                  char.avatar.completeEvent("vampire_usedVampireNovel");
               }
               paper._alpha = 100;
            };
         };
      }
      else
      {
         _root.manualSay(char, "I'll need something more\nsubstantial to keep the fire going.");
      }
   }
   else
   {
      _root.manualSay(char, "Maybe I can use one of\nthese pages in the fire.");
   }
};
stopFire = function()
{
   if(!char.avatar.checkEvent("vampire_usedLog"))
   {
      for(i = 0; i < 4; i++)
      {
         this["f" + i].gotoAndStop(1);
      }
      delete sh.shadows.glow0.ball.onEnterFrame;
      sh.shadows.glow0.ball._xscale = sh.shadows.glow0.ball._yscale = 100;
   }
   fireOn = false;
};
doFireOut = function()
{
   vari = fireEScale;
   f0.scaleTo(fireEScale, 1, "easeOutSine", 0.5, stopFire);
   f1.scaleTo(fireEScale, 1, "easeOutSine", 0.5);
   f2.scaleTo(fireEScale, 1, "easeOutSine", 0.5);
   f3.scaleTo(fireEScale, 1, "easeOutSine", 0.5);
   sh.shadows.glow0.scaleTo(glowEScale, 1, "easeOutSine", 0.5);
};
checkHits = function()
{
   local_data.data.vampire_ghladderX = box2._x;
   if(char.currentHit == bhit && char.vSpeed == 0)
   {
      if(bellows_mc._currentframe == 1)
      {
         if(!char.avatar.checkEvent("vampire_usedLog") && !char.avatar.checkEvent("vampire_usedVampireNovel"))
         {
            _root.manualSay(char, "There's nothing left but\nash and a few coals.");
         }
         else if(char.avatar.checkEvent("vampire_usedLog") && !char.avatar.checkEvent("vampire_usedVampireNovel"))
         {
            _root.manualSay(char, "Some paper would help\nget the fire going.");
         }
         else if(char.avatar.checkEvent("vampire_usedLog") && char.avatar.checkEvent("vampire_usedVampireNovel"))
         {
            if(!char.avatar.checkEvent("vampire_usedBellows0"))
            {
               char.avatar.completeEvent("vampire_usedBellows0");
               _root.manualSay(char, "That's a good start, but\nit is still really dark.");
            }
            else if(!char.avatar.checkEvent("vampire_usedBellows1"))
            {
               char.avatar.completeEvent("vampire_usedBellows1");
               _root.manualSay(char, "Maybe one more time...");
            }
            else if(!char.avatar.checkEvent("vampire_usedBellows2"))
            {
               char.avatar.completeEvent("vampire_usedBellows2");
            }
            checkFireSize();
            glowFire();
            fireOn = true;
         }
         bellows_mc.play();
      }
   }
   else if(bellows_mc._currentframe != 1)
   {
      bellows_mc.play();
   }
   if(stickOn == true)
   {
      for(i = 0; i < totalCandles; i++)
      {
         if(char.currentHit == this["ch" + i] && char.vSpeed == 0)
         {
            if(!char.avatar.checkEvent("vampire_chandalier" + i + "On"))
            {
               for(j = 0; j < 6; j++)
               {
                  if(char.avatar.item.stick.hitTest(this["chandFire" + i]["f" + j].hit) && isBurning == true)
                  {
                     char.avatar.completeEvent("vampire_chandalier" + i + "On");
                     _root.takeClick._visible = true;
                     this["chandFire" + i]["f" + j].gotoAndPlay(2);
                     sh.shadows["glow" + (i + 1)].alphaTo(100, 1);
                     sh.shadows["glow" + (i + 1)].scaleTo(100, 1);
                     clearStick();
                     break;
                  }
               }
            }
            if(isBurning != true && char.avatar.checkEvent("vampire_chandalier" + i + "On"))
            {
               this["chandFire" + i].onRollOver = _root.useArrow;
               this["chandFire" + i].onRelease = function()
               {
                  burnTime = 300;
                  startStickFire(this);
               };
            }
         }
      }
   }
   else
   {
      for(i = 0; i < totalCandles; i++)
      {
         delete this["chandFire" + i].onRollOver;
         delete this["chandFire" + i].onRelease;
      }
   }
};
glowFire = function()
{
   if(fireOn == true)
   {
      fs = fireDScale;
      gs = glowDScale;
   }
   else
   {
      fs = fireSScale;
      gs = glowSScale;
   }
   for(i = 1; i < 4; i++)
   {
      this["f" + i].gotoAndStop(2);
      this["f" + i].scaleTo(fs, 1, "easeOutSine", 0);
   }
   f0.gotoAndStop(2);
   f0.scaleTo(fs, 1, "easeOutSine", 0, doFireOut);
   sh.shadows.glow0.scaleTo(gs, 1, "easeOutSine", 0);
   sh.shadows.glow0.ball.onEnterFrame = function()
   {
      scaleOffset = Math.random() * 10 - 5;
      this._xscale = 100 + scaleOffset;
      this._yscale = 100 + scaleOffset;
   };
};
setSticks = function()
{
   sticks.onRollOver = _root.useArrow;
   sticks.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         delete this.targetFunction;
         delete poker.onEnterFrame;
         moveHand();
         clearStick();
         char.avatar.loadPart("item", "VCstick");
         char.avatar.itemFrame = "VCstick";
         pokerOn = false;
         poker._alpha = 100;
         box2.hit._y = -24.4;
         local_data.data.vampire_stickOn = stickOn = true;
         local_data.data.vampire_isBurning = isBurning = false;
         embersClick();
      };
   };
};
setPoker = function()
{
   poker.onRollOver = _root.useArrow;
   poker.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         delete this.targetFunction;
         char.avatar.loadPart("item", 1);
         if(pokerOn == true)
         {
            pokerOn = false;
            char.avatar.loadPart("item", 1);
            char.avatar.itemFrame = 1;
            char.avatar.savePartsToSO();
            poker._alpha = 100;
            box2.hit._y = -24.4;
            delete poker.onEnterFrame;
            moveHand();
         }
         else
         {
            pokerOn = true;
            box2.hit._y = 150;
            hideFirelight();
            local_data.data.vampire_stickOn = stickOn = false;
            local_data.data.vampire_isBurning = isBurning = false;
            delete embers_mc.onRollOver;
            delete embers_mc.onRelease;
            char.avatar.loadPart("item", "VCpoker");
            char.avatar.itemFrame = "VCpoker";
            poker._alpha = 0;
            if(char.avatar.checkEvent("vampire_shotCannon1") && !char.avatar.checkEvent("vampire_cannonDumbwaiter"))
            {
               hadPoker = true;
               poker.onEnterFrame = doCheckPoker;
            }
         }
      };
   };
};
var RAD_PER_DEG = 0.017453292519943295;
var MIN_DIST = 65;
moveHand = function()
{
   if(hadPoker == true)
   {
      lever.onEnterFrame = function()
      {
         char.avatar.hand1._x = -char.avatar.hand2._x;
         char.avatar.hand1._y = char.avatar.hand2._y + 4;
      };
   }
};
doCheckPoker = function()
{
   char.avatar.hand1._x = -30;
   char.avatar.hand1._y = 16;
   char.avatar.item._rotation = -5;
   var _loc1_ = cannonball._x - char._x;
   if(Math.abs(_loc1_) < cannonball.radius + 55 && char._y >= baseGround - 5 && char.avatar.item.stick.hit.hitTest(cannonball) || (cannonball._x < 90 || cannonball._x > 2650))
   {
      if(Math.abs(_loc1_) < MIN_DIST)
      {
         if(_loc1_ < 0)
         {
            _loc1_ = -MIN_DIST;
         }
         else
         {
            _loc1_ = MIN_DIST;
         }
         if(cannonball._x > 90 && cannonball._x < 2650)
         {
            char._x = cannonball._x - _loc1_;
         }
         else if((cannonball._x < 55 || cannonball._x > 2690) && char.avatar.item.hitTest(cannonball))
         {
            cannonball._x -= cannonball.vx;
         }
      }
      cannonball.vx += 65 / _loc1_;
      cannonball.omega += 65 / _loc1_ / cannonball.radius;
   }
   if(cannonball._x > 46 && cannonball._x < 2699)
   {
      cannonball._rotation += cannonball.omega / RAD_PER_DEG;
      cannonball.omega *= 0.91;
      cannonball.vx *= 0.9;
      if(cannonball.vx > 0.1 || cannonball.vx < -0.1)
      {
         cannonball._x += cannonball.vx;
      }
   }
   if(cannonball._x > 2700)
   {
      cannonball._x = 2700;
   }
   if(cannonball._x < 45)
   {
      cannonball._x = 45;
   }
   checkCannonball();
   local_data.data.vampire_cannonX = cannonball._x;
};
hideFirelight = function()
{
   if(candlesLit < totalCandles)
   {
      delete sh.shadows.firelight.onEnterFrame;
      sh.shadows.firelight._x = sh.shadows.firelight._y = 3000;
   }
};
embersClick = function()
{
   embers_mc.onRollOver = _root.useArrow;
   embers_mc.onRelease = function()
   {
      burnTime = 500;
      startStickFire(this);
   };
};
startStickFire = function(mc)
{
   local_data.data.vampire_isBurning = isBurning = true;
   char.clickClipTarget(mc);
   mc.targetFunction = function()
   {
      delete this.targetFunction;
      delete this.onRollOver;
      delete this.onRelease;
      burnStick();
   };
};
burnStick = function(ctime)
{
   char.avatar.item.stick.fire._alpha = 80;
   char.avatar.item.stick.fire.startScale = char.avatar.item.stick.fire._yscale;
   if(candlesLit < totalCandles)
   {
      sh.shadows.firelight.startScale = sh.shadows.firelight.curScale = 100;
      sh.shadows.firelight.onEnterFrame = function()
      {
         this._xscale = this.curScale + Math.random() * 10 - 5;
         this._yscale = this.curScale + Math.random() * 10 - 5;
         this._x = char._x;
         this._y = char._y - 50;
      };
   }
   startTime = stickTime = local_data.data.vampire_burnTime = burnTime;
   stickWid = char.avatar.item.stick.burnMask._width - 50;
   stickInc = stickWid / startTime;
   if(ctime)
   {
      stickTime = local_data.data.vampire_burnTime = ctime;
   }
   char.avatar.item.stick.onEnterFrame = function()
   {
      local_data.data.vampire_stickTime = stickTime;
      stickTime--;
      stickPercent = (100 - stickTime * stickInc) / 2;
      if(candlesLit < totalCandles)
      {
         sh.shadows.firelight.curScale = sh.shadows.firelight.startScale - stickPercent;
      }
      char.avatar.item.stick.burnMask._width = stickTime * stickInc - stickInc + 50;
      char.avatar.item.stick.wick._x = char.avatar.item.stick.fire._x = char.avatar.item.stick.burnMask._x - char.avatar.item.stick.burnMask._width;
      if(stickTime < startTime / 2)
      {
         char.avatar.item.stick.fire._xscale = char.avatar.item.stick.fire.startScale - stickPercent * (char.avatar.item.stick.fire.startScale / 100);
         char.avatar.item.stick.fire._yscale = char.avatar.item.stick.fire.startScale - stickPercent * (char.avatar.item.stick.fire.startScale / 100);
      }
      if(stickTime == 0)
      {
         clearStick();
      }
   };
};
clearStick = function()
{
   char.avatar.loadPart("item", 1);
   char.avatar.itemFrame = 1;
   char.avatar.savePartsToSO();
   hideFirelight();
   local_data.data.vampire_stickOn = stickOn = false;
   local_data.data.vampire_isBurning = isBurning = false;
};
doEnd = function()
{
   removeMovieClip(sh.shadows);
};
checkCandles = function()
{
   if(candlesLit == totalCandles)
   {
      delete sh.shadows.firelight.onEnterFrame;
      delete sh.shadows.glow0.ball.onEnterFrame;
      sh.shadows.alphaTo(0, 1, "linear", 0, doEnd);
      showGlassEye();
      setClicks();
   }
};
checkFireSize = function()
{
   if(char.avatar.checkEvent("vampire_usedLog") && char.avatar.checkEvent("vampire_usedVampireNovel"))
   {
      if(char.avatar.checkEvent("vampire_usedBellows2"))
      {
         fireSScale = 60;
         fireDScale = 75;
         fireEScale = 50;
         glowSScale = 270;
         glowDScale = 290;
         glowEScale = 250;
         cover._alpha = 0;
         paper.scaleTo(0, 1);
         setSticks();
      }
      else if(char.avatar.checkEvent("vampire_usedBellows1"))
      {
         fireSScale = 45;
         fireDScale = 60;
         fireEScale = 35;
         glowSScale = 140;
         glowDScale = 160;
         glowEScale = 120;
         cover._alpha = 60;
         paper.scaleTo(25, 1);
      }
      else if(char.avatar.checkEvent("vampire_usedBellows0"))
      {
         fireSScale = 25;
         fireDScale = 40;
         fireEScale = 15;
         glowSScale = 120;
         glowDScale = 130;
         glowEScale = 110;
         paper.scaleTo(50, 1);
      }
   }
};
doFadeEnd = function()
{
   char3.avatar.gotoAndPlay("stand");
   _root.manualSay(char3, "At last the curse has been\nlifted. Young lady, please\nforgive my troubled mind.");
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char3, "And to you, dear stranger,\nI offer my thanks. Once again\nI am mortal and can join\nmy darling Annabelle.");
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         var cnt = 10;
         char3.onEnterFrame = function()
         {
            cnt--;
            if(cnt == 0)
            {
               delete this.onEnterFrame;
               generateParticles(0, 0, dust_mc, true);
               generateParticles(-15, 40, dust_mc);
               generateParticles(15, -40, dust_mc);
               generateParticles(15, 40, dust_mc);
               generateParticles(-15, -40, dust_mc);
               var cnt = 5;
               dust_mc.onEnterFrame = function()
               {
                  cnt--;
                  if(cnt == 0)
                  {
                     delete this.onEnterFrame;
                     char2._visible = false;
                     char3._visible = false;
                     pile_mc.gotoAndPlay(2);
                     char.avatar.completeEvent("vampire_countInPhoto");
                  }
               };
            }
         };
      };
   };
};
doCheckRoll = function()
{
   if(pokerOn != true)
   {
      _loc1_ = cannonball._x - char._x;
      if(Math.abs(_loc1_) < cannonball.radius + 10 && char._y >= baseGround - 5 || cannonball.hitTest(box2))
      {
         if(Math.abs(_loc1_) < 20)
         {
            if(_loc1_ < 0)
            {
               _loc1_ = -20;
            }
            else
            {
               _loc1_ = 20;
            }
            if(cannonball._x < 2697 && cannonball._x > 49)
            {
               char._x = cannonball._x - _loc1_;
            }
         }
         cannonball.vx += 20 / _loc1_;
         cannonball.omega += 20 / _loc1_ / cannonball.radius;
      }
      if(cannonball._x > 50 && cannonball._x < 2696)
      {
         cannonball._rotation += cannonball.omega / RAD_PER_DEG;
      }
      cannonball.omega *= 0.91;
      cannonball.vx *= 0.9;
      cannonball._x += cannonball.vx;
      if(cannonball._x > 2697)
      {
         cannonball._x = 2697;
      }
      if(cannonball._x < 49)
      {
         cannonball._x = 49;
      }
      checkCannonball();
      local_data.data.vampire_cannonX = cannonball._x;
   }
};
