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
   delete Manny.onPress;
   delete Manny.onRollOver;
   if(gSceneStates.__get__state() != gSceneStates.SHOW_GANG)
   {
      snowBlocker._xscale = snowBlocker._yscale = 0;
      snowBlocker._y -= 100;
   }
   mannyFootprints._visible = false;
   bigWheelInit._visible = false;
   carLights.gotoAndStop(1);
   MrJefferson._visible = false;
   rowleyDoor._visible = false;
   snowPlow._visible = false;
   GregMom._visible = false;
   Manny._visible = false;
   carSounds._visible = false;
   doorMask._visible = false;
   doorBG._visible = false;
   rowleyDoorBehind._visible = false;
   carSounds.sound1.stop();
   carSounds.sound2.stop();
   carSounds.sound3.stop();
   if(gSceneStates.__get__state() == gSceneStates.INIT)
   {
      houseJump.id = null;
      bigWheelTracks._visible = false;
   }
   gParticleContainer = this.createEmptyMovieClip("particleContainer", this.getNextHighestDepth());
   gParticles = new fx.Pyro(gParticleContainer);
   switch(gSceneStates.__get__state())
   {
      case gSceneStates.GAME_COMPLETE:
      case gSceneStates.FINALE:
         showFinale();
      case gSceneStates.SHOW_GANG:
      case gSceneStates.SNOWPLOW_SHOWN:
      case gSceneStates.SHOW_SNOWPLOW:
      case gSceneStates.FREGLEY_REVEALED:
      case gSceneStates.GARAGE_OPEN:
         openGarage();
      case gSceneStates.BEAT_GAME:
      case gSceneStates.GOT_MEMBERSHIP_CARD:
         setupRowleyDadCar();
      case gSceneStates.HIT_BY_BIGWHEEL:
      case gSceneStates.EXIT_FROM_WINDOW:
         mannyFootprints._visible = true;
      case gSceneStates.INIT:
         showGreg();
         showFregley();
         showRowley();
         showGang();
         openRowleyHouse();
         showRollingSnowBall();
         setupHidingBush();
         _global.setTimeout(Delegate.create(this, showSnowPlow), 750);
         break;
   }
   char.swapDepths(_root.camera.scene.getNextHighestDepth());
}
function dadDoorOpen()
{
   var _loc4_ = function()
   {
      rowleyDoor.gotoAndPlay("CloseDoor");
      _global.setTimeout(Delegate.create(this, dadDoorClosed), 700);
      delete MrJefferson.sayFunction;
   };
   if(gSceneStates.__get__state() >= gSceneStates.BEAT_GAME)
   {
      MrJefferson.sayFunction = Delegate.create(this, _loc4_);
      _root.manualSay(MrJefferson, "You look like a friend\nof that Heffley kid. Rowley\ncan't come out to play.");
   }
   else
   {
      MrJefferson.sayFunction = Delegate.create(this, _loc4_);
      _root.manualSay(MrJefferson, "I'm busy! I work from\nhome, you know!");
   }
}
function dadDoorClosed()
{
   MrJefferson._visible = false;
   rowleyDoor._visible = false;
   doorBG._visible = false;
   MrJefferson.setMask(null);
   MrJefferson.ground = MrJefferson.targetY = MrJefferson._y = 847;
   MrJefferson._xscale = MrJefferson._yscale = 100;
   _root.takeClick._visible = false;
}
function showRowleyDad()
{
   var _loc3_ = function()
   {
      MrJefferson.ground = MrJefferson.targetY = MrJefferson._y = 825;
      rowleyDoor._visible = true;
      MrJefferson._xscale = -80;
      MrJefferson._yscale = 80;
      MrJefferson.setMask(doorMask);
      doorBG._visible = true;
      MrJefferson._visible = true;
      rowleyDoor.gotoAndPlay("OpenDoor");
      _global.setTimeout(Delegate.create(this, dadDoorOpen), 1100);
   };
   _global.setTimeout(Delegate.create(this, _loc3_), 500);
}
function setupHidingBush() /*: 5 */
{
   hidingBush.onRollOver = function()
   {
      _root.useArrow();
   };
   hidingBush.onPress = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(hidingBush);
      hidingBush.targetFunction = Delegate.create(this, hideInBush);
   };
   var hideInBush = function() /*: 4 */
   {
      _root.takeClick._visible = false;
      if(gSceneStates.__get__state() == gSceneStates.BEAT_GAME)
      {
         if(!gCarAlarmActive)
         {
            _root.manualSay(char, "I should cause a distraction\nbefore hiding back there.");
         }
         else
         {
            gCharHidden = true;
            char.swapDepths(_root.camera.scene.getNextHighestDepth());
            gTopBush = _root.camera.scene.attachMovie("bush", "bush", _root.camera.scene.getNextHighestDepth(), {_x: hidingBush._x, _y: hidingBush._y});
         }
      }
      else
      {
         _root.manualSay(char, "I don't need to hide\nin the bushes right now.");
      }
   };
}
function setupRowleyDadCar()
{
   if(gSceneStates.__get__state() == gSceneStates.BEAT_GAME)
   {
      _loc2_ = function()
      {
         if(char.currentHit._name == "carPlatform")
         {
            startCarAlarm();
         }
      };
      carLights.onEnterFrame = Delegate.create(this, _loc2_);
   }
}
function startCarAlarm()
{
   if(!gCarAlarmActive)
   {
      MrJefferson.isMasked = true;
      gCarAlarmActive = true;
      carSounds._visible = true;
      carSounds.sound1.play();
      carSounds.sound2.play();
      carSounds.sound3.play();
      carLights.play();
      hidingBush.onRollOver = function()
      {
         _root.pointer.gotoAndStop("exit3D");
         _root.pointer.labelFld.text = "HIDE";
      };
      _loc4_ = function()
      {
         rowleyDoorBehind._visible = true;
         MrJefferson._visible = true;
         MrJefferson._xscale = -100;
         MrJefferson.reachedTargetFunction = Delegate.create(this, turnOffCarAlarm);
         MrJefferson.clickClipTarget(carAlarmTarget);
         if(!gCharHidden)
         {
            if(Math.abs(char._x - rowleyHouseTarget._x) > 400 && char.currentHit._name != "carPlatform")
            {
               delete rowleyHouseDoor.onRelease;
               delete rowleyHouseDoor.onRollOver;
            }
            else
            {
               _root.takeClick._visible = true;
            }
         }
         else
         {
            rowleyHouseDoor.onRelease = function()
            {
               char.clickClipTarget(rowleyHouseTarget);
               rowleyHouseTarget.targetFunction = Delegate.create(this, enterScene, "RowleysHouse", 300, 342);
            };
         }
      };
      char.swapDepths(_root.camera.scene.getNextHighestDepth());
      _global.setTimeout(Delegate.create(this, _loc4_), 4000);
   }
}
function turnOffCarAlarm()
{
   delete MrJefferson.reachedTargetFunction;
   carSounds._visible = false;
   carSounds.sound1.stop();
   carSounds.sound2.stop();
   carSounds.sound3.stop();
   carLights.gotoAndStop(1);
   _root.manualSay(MrJefferson, "Don't touch my car!");
   var reachedHouse = function()
   {
      trace("mr jeff : reachedHouse");
      var _loc2_ = function()
      {
         delete MrJefferson.reachedTargetFunction;
         rowleyDoorBehind._visible = false;
         MrJefferson._visible = false;
         MrJefferson.isMasked = false;
         _root.takeClick._visible = false;
         openRowleyHouse();
         gCarAlarmActive = false;
      };
      delete MrJefferson.reachedTargetFunction;
      gTopBush.removeMovieClip();
      if(gCharHidden)
      {
         gCharHidden = false;
         _root.manualSay(char, "I bet I could sneak inside\nwhen his back is turned.");
         _loc2_();
      }
      else if(char._x < rowleyHouseTarget._x)
      {
         MrJefferson.sayFunction = _loc2_;
         _root.manualSay(MrJefferson, "Hey! I see you there!");
      }
      else
      {
         _loc2_();
      }
   };
   var _loc5_ = function()
   {
      MrJefferson.reachedTargetFunction = Delegate.create(this, reachedHouse);
      MrJefferson.clickClipTarget(dadTarget);
   };
   var _loc6_ = function()
   {
      _root.takeClick._visible = true;
   };
   hidingBush.onRollOver = _root.useArrow;
   _global.setTimeout(Delegate.create(this, _loc5_), 1600);
   _global.setTimeout(Delegate.create(this, _loc6_), 2200);
}
function stopClicks()
{
   _root.takeClick._visible = true;
}
function showRowley()
{
   rowleyWindowFade._visible = rowleyWindow._visible = false;
   if(gSceneStates.__get__state() == gSceneStates.INIT)
   {
      Rowley.interaction = "chat";
      Rowley.q1 = "Who are you?";
      Rowley.a1 = "Rowley Jefferson. I'm\nGreg Heffley's best\nfriend!";
      Rowley.q2 = "What's that you got there?";
      Rowley.a2 = "A Rumble Bike! It was\na Christmas present!";
      Rowley.q3 = "Can I borrow it?";
      Rowley.a3 = "Sorry, but Dad says\nI can't let anyone\nplay with my toys!";
      bigWheelInit._visible = true;
   }
   else if(gSceneStates.__get__state() == gSceneStates.EXIT_FROM_WINDOW)
   {
      Rowley._x = Rowley.targetX = carAlarmTarget._x;
      Rowley._y = Rowley.targetY = Rowley.ground = carAlarmTarget._y + 100;
      Rowley._xscale = -100;
      Rowley.interaction = "chat";
      Rowley.q1 = "What's going on?";
      Rowley.a1 = "Somebody stole my Rumble Bike!";
      Rowley.q2 = "Who do you think it was?";
      Rowley.a2 = "Probably one of those\nWhirley Street kids!";
      Rowley.q3 = "Which way did they go?";
      Rowley.a3 = "There are Rumble Bike\ntracks going up the hill!";
      char.askFunction3 = Delegate.create(this, stopClicks);
      Rowley.chatFunction3 = Delegate.create(this, showBigWheel);
   }
   else if(gSceneStates.__get__state() == gSceneStates.HIT_BY_BIGWHEEL && !char.avatar.checkItem(bigWheelNum))
   {
      Rowley._x = Rowley.targetX = carAlarmTarget._x;
      Rowley._y = Rowley.targetY = Rowley.ground = carAlarmTarget._y + 100;
      Rowley._xscale = -100;
      Rowley.interaction = "phrase";
      Rowley.talkyText = "Go after him! I'm not\nallowed to leave the yard!";
   }
   else if(gSceneStates.__get__state() == gSceneStates.BEAT_GAME)
   {
      rowleyWindowFade._visible = rowleyWindow._visible = true;
      Rowley.targetX = 840;
      Rowley.targetY = 853;
      Rowley._x = 840;
      Rowley._y = 853;
      <MovieClip>(Rowley).setMask(rowleyWindow);
      Rowley._yscale = -100;
      changeWimpyAvatar(Rowley, "AvatarWindow");
      Rowley.isMasked = true;
      Rowley.interaction = "phrase";
      Rowley.talkyText = "My dad won't let\nme come outside...\ncan you come in?";
      Rowley.targetFunction = function()
      {
         Rowley.sayFunction = function()
         {
            delete Rowley.sayFunction;
            _root.manualSay(Rowley, "And don't go near\nmy dad's car!");
         };
      };
   }
   else
   {
      Rowley._visible = false;
   }
}
function showBigWheel()
{
   delete Rowley.chatFunction3;
   delete char.askFunction3;
   var rotationSpeed = 25;
   if(!_root.char.avatar.checkEvent("wimpy_sawMannyOnBigWheel"))
   {
      Rowley.interaction = "phrase";
      Rowley.talkyText = "Go after him! I'm not\nallowed to leave the yard!";
      gSceneStates.__set__state(gSceneStates.HIT_BY_BIGWHEEL);
      _root.char.avatar.completeEvent("wimpy_sawMannyOnBigWheel");
      _root.takeClick._visible = true;
      panChar = bigWheelTarget;
      bigWheel.onEnterFrame = function()
      {
         bigWheelTarget._x = bigWheel.hit._x + bigWheel._x;
         bigWheelTarget._y = bigWheel.hit._y + bigWheel._y;
         bigWheel.hit.wheel._rotation -= rotationSpeed;
         bigWheel.hit.pedal._rotation -= rotationSpeed;
         if(bigWheelTarget.hitTest(char.hit))
         {
            if(!gCharHit)
            {
               gCharHit = true;
               char.action("dizzy");
            }
         }
      };
      bigWheel.play();
   }
}
function showSnowPlow()
{
   if(gSceneStates.__get__state() == gSceneStates.SHOW_SNOWPLOW)
   {
      snowPlow.swapDepths(this.getNextHighestDepth());
      snowPlow._visible = true;
      _root.char.avatar.completeEvent("wimpy_plowedLaundromat");
      _root.takeClick._visible = true;
      _loc4_ = function()
      {
         panChar = snowPlowTarget;
      };
      _global.setTimeout(Delegate.create(this, _loc4_), 1000);
      var counter = 0;
      snowPlow.onEnterFrame = function()
      {
         createExhaust();
         counter++;
         snowPlowTarget._x = snowPlow.hit._x + snowPlow._x;
         snowPlowTarget._y = snowPlow.hit._y + snowPlow._y;
         snowPlow.hit.frontWheel._rotation += 15;
         snowPlow.hit.rearWheel._rotation += 15;
         snowPlow.hit.body._y += Math.sin(counter) * 1.5;
      };
      snowPlow.play();
   }
   else
   {
      snowPlow._visible = false;
   }
}
function endSnowPlow()
{
   delete snowPlow.onEnterFrame;
   panChar = char;
   _global.setTimeout(Delegate.create(this, removeSnowPlow), 1000);
}
function endBigWheel()
{
   panChar = char;
   _global.setTimeout(Delegate.create(this, removeBigWheel), 1000);
}
function removeSnowPlow()
{
   _root.takeClick._visible = false;
   snowPlow._visible = false;
}
function removeBigWheel()
{
   delete bigWheel.onEnterFrame;
   _root.takeClick._visible = false;
   bigWheel._visible = false;
}
function moveToAndFreeFregley()
{
   if(gSceneStates.__get__state() >= gSceneStates.FREGLEY_REVEALED)
   {
      return;
   }
   _root.takeClick._visible = true;
   char.reachedTargetFunction = Delegate.create(this, freeFregley);
   char.clickClipTarget(fregleyTarget);
}
function freeFregley()
{
   delete char.reachedTargetFunction;
   Fregley.onPress = gFregleyPress;
   Fregley.onEnterFrame = gFregleyEnterFrame;
   Fregley.avatar.gotoAndPlay("blownStart");
   Fregley.interaction = "phrase";
   var _loc4_ = function()
   {
      Fregley.sayFunction = statement3;
      _root.manualSay(Fregley, "Here's a token of my gratitude.");
   };
   var statement3 = function()
   {
      delete snowMan.onEnterFrame;
      Fregley.sayFunction = giveItem;
      _root.manualSay(Fregley, "Take care of Fredrick...\nhe's my only friend!");
      Fregley.targetFunction = function()
      {
         curDialogue = dialogueArray[dialogueNum];
         Fregley.talkyText = curDialogue;
         dialogueNum++;
         if(dialogueNum >= dialogueArray.length)
         {
            dialogueNum = 0;
         }
      };
   };
   var giveItem = function()
   {
      delete Fregley.sayFunction;
      _root.takeClick._visible = false;
      _root.pickedItem = bingoTrollNum;
      _root.popup("getcard.swf");
      char.avatar.getItem(bingoTrollNum);
   };
   Fregley.sayFunction = _loc4_;
   _global.setTimeout(Delegate.create(this, charResponse, "You should never\nbuild a snowman\nfrom the inside out!", Fregley), 3000);
}
function useCarrot()
{
   if(gSceneStates.__get__state() >= gSceneStates.FREGLEY_REVEALED)
   {
      return;
   }
   var getMeOut = function()
   {
      _root.takeClick._visible = false;
      delete Fregley.sayFunction;
   };
   Fregley.sayFunction = function()
   {
      char._xscale = -char.charScale;
      Fregley.sayFunction = Delegate.create(this, getMeOut);
      _root.manualSay(Fregley, "Hey, can you get\nme out of here?");
   };
   _root.takeClick._visible = true;
   var fregleyResponse = function()
   {
      _root.manualSay(Fregley, "Ouch!");
      Fregley.avatar.snowman.gotoAndStop("carrot");
      delete Fregley.giveFunction;
   };
   char.reachedTargetFunction = function()
   {
      _root.char.avatar.completeEvent("wimpy_usedCarrot");
      _root.char.avatar.deleteItem(carrotNum);
      Fregley.giveFunction = fregleyResponse;
      _root.giveTarget = Fregley;
      _root.pickedItem = carrotNum;
      _root.popup("givecard.swf");
      delete char.reachedTargetFunction;
   };
   char.clickClipTarget(fregleyTarget);
}
function showFregley()
{
   Fregley.isMasked = true;
   Fregley.swapDepths(fregleyTarget);
   if(gSceneStates.__get__state() >= gSceneStates.FREGLEY_REVEALED)
   {
      Fregley.interaction = "phrase";
      Fregley.targetFunction = function()
      {
         curDialogue = dialogueArray[dialogueNum];
         Fregley.talkyText = curDialogue;
         dialogueNum++;
         if(dialogueNum >= dialogueArray.length)
         {
            dialogueNum = 0;
         }
      };
   }
   else
   {
      changeWimpyAvatar(Fregley, "AvatarSnowman");
      if(_root.char.avatar.checkEvent("wimpy_usedCarrot"))
      {
         Fregley.avatar.snowman.gotoAndStop("carrot");
      }
      Fregley._yscale = -100;
      Fregley.targetFunction = Delegate.create(this, beginRock, Fregley);
      gFregleyPress = Fregley.onPress;
      gFregleyEnterFrame = Fregley.onEnterFrame;
      delete Fregley.onPress;
      delete Fregley.onEnterFrame;
      Fregley.onPress = Delegate.create(this, beginRock, Fregley);
   }
}
function showRollingSnowBall()
{
   if(gSceneStates.__get__state() == gSceneStates.SHOW_GANG)
   {
      rollingSnowBall._visible = true;
      rollingSnowBall.onPress = Delegate.create(this, beginRollSnowball);
      rollingSnowBall.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
   }
   else
   {
      rollingSnowBall._visible = false;
   }
}
function snowBallPushComplete()
{
   trace("SceneStates :: push complete!");
   Greg.onEnterFrame = gGregEnterFrame;
   Greg.avatar.gotoAndStop("stand");
   char.action("stand");
   _root.popup("Wimpy/GiantSnowball.swf");
}
function beginRollSnowball()
{
   trace("SceneStates :: begin roll : " + rollingSnowBall);
   snowBallPushTarget.targetFunction = Delegate.create(this, rollSnowBall);
   char.clickClipTarget(snowBallPushTarget);
}
function rollSnowBall() /*: 5 */
{
   delete snowBallPushTarget.targetFunction;
   delete rollingSnowBall.onRelease;
   delete rollingSnowBall.onRollOver;
   char._xscale = -char.charScale;
   char.action("push");
   gGregEnterFrame = Greg.onEnterFrame;
   delete Greg.onEnterFrame;
   _root.takeClick._visible = true;
   rollingSnowBall._visible = false;
   Greg.avatar.gotoAndStop("pushingSnowball");
   caurina.transitions.Tweener.addTween(Greg, {_x: Greg._x + 100, time: 2, transition: "easeInSine"});
   caurina.transitions.Tweener.addTween(char, {_x: Greg._x + 160, time: 2, transition: "easeInSine"});
   SnowballThrower1.avatar.stop();
   SnowballThrower2.avatar.stop();
   SnowballThrower3.avatar.stop();
   SnowballThrower4.avatar.stop();
   SnowballThrower1._visible = false;
   SnowballThrower2._visible = false;
   SnowballThrower3._visible = false;
   SnowballThrower4._visible = false;
}
function rollingSnowBallComplete()
{
   removeAllSnowballs();
   _root.closePopup();
   _root.takeClick._visible = true;
   var launchSledGame = function()
   {
      _root.takeClick._visible = false;
      delete Greg.sayFunction;
      char.loadScene("Sledding", 0, 0);
   };
   var _loc4_ = function()
   {
      Greg.sayFunction = Delegate.create(this, launchSledGame);
      _root.manualSay(Greg, "Direct hit!  With them\nout of the way,\nwe can sled home!");
   };
   _global.setTimeout(Delegate.create(this, _loc4_), 1500);
}
function showFinale()
{
   if(gSceneStates.__get__state() == gSceneStates.FINALE)
   {
      _root.takeClick._visible = true;
      char._x = 3340;
      char._xscale = -char.charScale;
      panChar = GregMom;
      var giveMedallion = function()
      {
         _root.takeClick._visible = false;
         char.avatar.getItem(medallionNum);
         _root.pickedItem = medallionNum;
         _root.popup("congrats.swf");
      };
      GregMom.sayFunction = function()
      {
         Greg.sayFunction = function()
         {
            Greg.sayFunction = function()
            {
               _global.setTimeout(giveMedallion, 1000);
               delete Greg.sayFunction;
            };
            panChar = char;
            Greg._xscale = 100;
            Manny._xscale = 100;
            _root.manualSay(Greg, "Thanks for bailing me out!\nI think I owe you this!");
         };
         _root.manualSay(Greg, "Of course you could, Mom!");
         delete GregMom.sayFunction;
      };
      _loc3_ = function()
      {
         _root.manualSay(GregMom, "I knew I could trust\nyou to keep an eye on\nManny, Greg!");
      };
      _global.setTimeout(_loc3_, 2000);
      GregMom._visible = true;
      GregMom._x += 300;
      Manny._visible = true;
      Manny._xscale = -100;
      delete GregMom.onPress;
      delete GregMom.onRollOver;
   }
}
function beginRock(target)
{
   _root.manualSay(Fregley, "MRRF!");
   if(target.vel == undefined)
   {
      target.vel = 0;
   }
   if(target.vel == 0)
   {
      target.dir = 1;
      target.maxVel = 2.5;
      if(char._x > target._x)
      {
         target.dir = -1;
      }
      if(!target.onEnterFrame)
      {
         target.onEnterFrame = Delegate.create(this, rockTarget, target);
      }
   }
}
function rockTarget(target)
{
   var _loc3_ = 0.001;
   var _loc2_ = 0.5;
   if(target.dir > 0 && (target.vel >= target.maxVel && target._rotation >= 0) || target.dir < 0 && (target.vel <= -target.maxVel && target._rotation <= 0))
   {
      target.maxVel *= 0.7;
      target.dir = -target.dir;
   }
   else
   {
      if(target.maxVel < 0.4)
      {
         target._rotation = 0;
         target.vel = 0;
         delete target.onEnterFrame;
         return;
      }
      else if(target.dir > 0 && target.vel < target.maxVel || target.dir < 0 && target.vel > -target.maxVel)
      {
         target.vel += _loc2_ * target.dir;
      }
      target._rotation += target.vel;
   }
}
function gregEnterHouse()
{
   Greg.reachedTargetFunction = function()
   {
      delete Greg.reachedTargetFunction;
      Greg._visible = false;
      delete Greg.onPress;
      delete Greg.onRollOver;
      delete Greg.onEnterFrame;
   };
   var _loc3_ = function()
   {
      Greg.clickClipTarget(gregHouseDoorTarget);
   };
   Greg.sayFunction = Delegate.create(this, _loc3_);
   _root.manualSay(Greg, "Maybe playing some video\ngames will inspire me.");
}
function showGreg()
{
   switch(gSceneStates.__get__state())
   {
      case gSceneStates.INIT:
         Greg.interaction = "phrase";
         Greg.talkyText = "Manny's not in the\nhouse, but I can't\nfind his footprints\noutside, either!";
         Greg.sayFunction = function()
         {
            _global.setTimeout(Delegate.create(this, gregEnterHouse), 5000);
            delete Greg.sayFunction;
         };
         break;
      case gSceneStates.SHOW_GANG:
         Greg._xscale = -100;
         Greg._x = 253;
         Greg._y = 842;
         Greg.targetX = 253;
         Greg.targetY = 842;
         Greg.ground = 842;
         Greg.interaction = "phrase";
         Greg.talkyText = "Help me push this\nsnow ball to clear\nthe path!";
         break;
      case gSceneStates.FINALE:
         Greg.targetX = Greg._x = 3430;
         Greg._xscale = -100;
         Greg.interaction = "phrase";
         Greg.talkyText = "Thanks for all your help!";
         break;
      case gSceneStates.GAME_COMPLETE:
         Greg.interaction = "phrase";
         Greg.talkyText = "Thanks for all your help!";
         break;
      default:
         Greg._visible = false;
   }
}
function showGang()
{
   snowBlocker._xscale = 100;
   var _loc4_ = false;
   if(gSceneStates.__get__state() == gSceneStates.SHOW_GANG)
   {
      _loc4_ = true;
   }
   SnowballThrower1.avatar.stop();
   SnowballThrower2.avatar.stop();
   SnowballThrower3.avatar.stop();
   SnowballThrower4.avatar.stop();
   if(!_loc4_)
   {
      SnowballThrower1._visible = false;
      SnowballThrower2._visible = false;
      SnowballThrower3._visible = false;
      SnowballThrower4._visible = false;
   }
   else
   {
      MAX_RANGE = 2800;
      MIN_VELOCITY_X = -10;
      MIN_VELOCITY_Y = -5;
      MAX_VELOCITY_X = -26;
      MAX_VELOCITY_Y = -27;
      Fregley._visible = false;
      delete Fregley.onPress;
      delete Fregley.onRollOver;
      initSnowBallThrower();
      _root.takeClick._visible = true;
      char.sayFunction = Delegate.create(this, cameraPanToGang);
      char._xscale = -char.charScale;
      _root.manualSay(char, "Oh no! The Whirley Street kids!");
      _global.setTimeout(Delegate.create(this, playClip, SnowballThrower1.avatar), 250);
      _global.setTimeout(Delegate.create(this, playClip, SnowballThrower2.avatar), 400);
      _global.setTimeout(Delegate.create(this, playClip, SnowballThrower3.avatar), 600);
      _global.setTimeout(Delegate.create(this, playClip, SnowballThrower4.avatar), 100);
   }
}
function cameraPanToGang()
{
   panChar = SnowballThrower2;
   _global.setTimeout(Delegate.create(this, cameraPanBackToGreg), 3800);
}
function cameraPanBackToGreg()
{
   Greg.sayFunction = function()
   {
      delete Greg.sayFunction;
      _root.takeClick._visible = false;
      panChar = char;
   };
   var _loc4_ = function()
   {
      _root.manualSay(Greg, "Help me push this\nsnowball to clear\nthe path!");
   };
   _global.setTimeout(Delegate.create(this, _loc4_), 1500);
   panChar = Greg;
}
function openGarage()
{
   if(gSceneStates.__get__state() == gSceneStates.GARAGE_OPEN && !char.avatar.checkItem(leafBlowerNum))
   {
      _root.manualSay(char, "Rodrick's van is gone!\nI can get into the garage now!");
   }
   van._visible = false;
   garageDoor.onRelease = function()
   {
      char.clickClipTarget(garageTarget);
      garageTarget.targetFunction = Delegate.create(this, enterScene, "Garage", 318, 422);
   };
   garageDoor.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "ENTER";
   };
}
function openRowleyHouse()
{
   rowleyHouseDoor.onRollOver = _root.useArrow;
   rowleyHouseDoor.onRelease = function()
   {
      if(!gCarAlarmActive)
      {
         char.clickClipTarget(rowleyHouseTarget);
      }
   };
   rowleyHouseTarget.targetFunction = function()
   {
      if(gSceneStates.__get__state() >= gSceneStates.GOT_MEMBERSHIP_CARD)
      {
         char.loadScene("RowleysHouse", 300, 342);
      }
      else
      {
         _root.takeClick._visible = true;
         char._xscale = char.charScale;
         char.action("knock");
      }
   };
}
function knockFunction()
{
   showRowleyDad();
}
function createExhaust()
{
   if(eNum % 3 == 0)
   {
      _loc1_ = snowPlow.hit.exhaustTarget.attachMovie("exhaust", "e" + eNum, snowPlow.hit.exhaustTarget.getNextHighestDepth());
      _loc1_.gotoAndStop(randRange(1, 2));
      _loc1_._x += randRange(-2, 2);
      _loc1_._y += randRange(-2, 2);
      _loc1_._xscale = _loc1_._yscale = 5;
      _loc1_.vx = randRange(-2, -4);
      _loc1_.vy = randRange(0.5, -1);
      _loc1_.rot = randRange(5, 10);
      _loc1_.onEnterFrame = moveExhaust;
   }
   eNum++;
}
function moveExhaust()
{
   if(this._xscale < 100)
   {
      this._rotation -= this.rot;
      this._xscale += 2;
      this._yscale += 2;
      this._alpha -= 3;
      this._x += this.vx;
      this._y += this.vy;
   }
   else
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function initSnowBallThrower()
{
   mSnowballContainer = bg.createEmptyMovieClip("snowBallContainer", bg.getNextHighestDepth());
   mSnowBalls = new Array();
   mSnowParticles = new fx.Pyro(mSnowballContainer);
   mSnowballContainer.onEnterFrame = Delegate.create(this, updateSnowballs);
}
function throwSnowball(x, y) /*: 16 14 15 */
{
   var _loc9_ = x;
   var _loc8_ = y;
   var _loc6_ = utils.Utils.getRandomNumber(85, 105);
   var _loc4_ = MAX_VELOCITY_X + utils.Utils.getRandomNumber(-3, 3);
   var _loc2_ = MAX_VELOCITY_Y + utils.Utils.getRandomNumber(-2, 2);
   var _loc7_ = mSnowballContainer.getNextHighestDepth();
   if(Math.random() > 0.5)
   {
      _loc3_ = Math.abs(char._x - x);
      if(_loc3_ > MAX_RANGE)
      {
         _loc3_ = MAX_RANGE;
      }
      _loc1_ = _loc3_ / MAX_RANGE;
      if(_loc1_ < 0.35)
      {
         _loc1_ = 0.35;
      }
      _loc4_ *= _loc1_;
      _loc2_ *= _loc1_;
   }
   else
   {
      _loc4_ = utils.Utils.getRandomNumber(MIN_VELOCITY_X, MAX_VELOCITY_X);
      _loc2_ = utils.Utils.getRandomNumber(MIN_VELOCITY_Y, MAX_VELOCITY_Y);
   }
   var _loc5_ = mSnowballContainer.attachMovie(SNOWBALL_ASSET, SNOWBALL_ASSET + _loc7_, _loc7_, {_x: _loc9_, _y: _loc8_, _xscale: _loc6_, _yscale: _loc6_});
   _loc5_.velX = _loc4_;
   _loc5_.velY = _loc2_;
   mSnowBalls.push(_loc5_);
}
function removeAllSnowballs()
{
   for(var _loc1_ = 0; _loc1_ < mSnowBalls.length; _loc1_++)
   {
      mSnowBalls[_loc1_].removeMovieClip();
   }
   mSnowBalls = new Array();
}
function updateSnowballs()
{
   var _loc1_ = undefined;
   mSnowParticles.update();
   for(var _loc2_ = 0; _loc2_ < mSnowBalls.length; _loc2_++)
   {
      _loc1_ = mSnowBalls[_loc2_];
      _loc1_._x += _loc1_.velX;
      _loc1_._y += _loc1_.velY;
      _loc1_._rotation += _loc1_.velY;
      _loc1_.velY += GRAVITY;
      if(char.hit.hitTest(_loc1_))
      {
         hitReaction(_loc1_);
         removeSnowBall(_loc1_, true);
      }
      else if(_loc1_._y - char._y > 600)
      {
         removeSnowBall(_loc1_);
      }
   }
}
function removeSnowBall(snowBall, explode) /*: 4 1 3 */
{
   if(explode)
   {
      mSnowParticles.createParticleBurst(snowBall._x, snowBall._y, 4, SNOW_PARTICLE, 16316664, {gravity: GRAVITY});
   }
   utils.ArrayUtils.removeElement(snowBall, mSnowBalls);
   snowBall.removeMovieClip();
}
function hitReaction(target)
{
   var _loc1_ = 1;
   if(target._x < char._x)
   {
      _loc1_ = -1;
   }
   char.enemyHit(target, -2, -15, _loc1_ * 10, "splat");
}
function playClip(clip)
{
   clip.play();
}
function startup()
{
   isOutdoor = true;
   sizeGuide._visible = false;
   _root.makeBackdrop();
   _root.makeBackground();
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([Greg, Rowley, MrJefferson, Fregley, GregMom, Manny, SnowballThrower1, SnowballThrower2, SnowballThrower3, SnowballThrower4]);
}
function initWimpyChars()
{
   Greg.createNPC(0, 0, 0, 0);
   Greg.avatar.nextFrame();
   Rowley.createNPC(0, 0, 0, 0);
   Rowley.avatar.nextFrame();
   MrJefferson.createNPC(0, 0, 0, 0);
   MrJefferson.avatar.nextFrame();
   Fregley.createNPC(0, 0, 0, 0);
   Fregley.avatar.nextFrame();
   GregMom.createNPC(0, 0, 0, 0);
   GregMom.avatar.nextFrame();
   Manny.createNPC(0, 0, 0, 0);
   Manny.avatar.nextFrame();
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
var baseGround = 1450;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Surrey Street";
var roomNo = 420;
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
var gCarAlarmActive = false;
var curDialogue;
var dialogueArray = new Array("Wanna see my secret freckle?", "Wanna talk about\nmy ''hygiene issues''?", "Does this scab smell\nfunny to you?");
var dialogueNum = 0;
var PARTICLE_GRAVITY = 0.45;
var gParticleContainer;
var gParticles;
var gFregleyPress;
var gFregleyEnterFrame;
var gGregEnterFrame;
var gCharHidden = false;
var gCharHit = false;
var gTopBush;
var eNum = 1;
var mSnowballContainer;
var SNOWBALL_ASSET = "snowBall";
var SNOW_PARTICLE = "Snow";
var mSnowBalls;
var mSnowParticles;
var GRAVITY = 0.45;
var MIN_VELOCITY_X = -10;
var MIN_VELOCITY_Y = -5;
var MAX_VELOCITY_X = -30;
var MAX_VELOCITY_Y = -20;
var MAX_RANGE = 2000;
startup();
