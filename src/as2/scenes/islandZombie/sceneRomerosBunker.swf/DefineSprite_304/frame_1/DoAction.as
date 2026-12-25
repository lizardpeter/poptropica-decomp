function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(9);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 15783342, 12893362, "open", 229, "huntergiveup", 7, "haroldmews", "dadchar1", "bartholdi", 1, 1, "labcoat", "skullcannon");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 15783342, 12893362, "open", 229, "huntergiveup", 7, "haroldmews", "dadchar1", "bartholdi", 1, 1, "labcoat", "skullcannon");
   char2.avatar.nextFrame();
   char2._visible = false;
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 13806194, 4470824, "casual", 99, "shadow2", 1, "tt_goon", 1, "conworker1", 1, 1, "wlconstr", "conworker1");
   char3.avatar.nextFrame();
   char3._visible = false;
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 3941905, "casual", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", "z_vidgme", 1, "z_vidgme", "barpatron1");
   char4.avatar.nextFrame();
   char4._visible = false;
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 13806194, 16362008, "squint", 15, 1, "z_sbrains", "z_sbrains", "z_sbrains", "mtpoliceman", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char5._visible = false;
   char6.createNPC(15, 15, 0, 0, "specific", 1, 1, 13806194, 4470824, "casual", 99, "shadow2", 1, "tt_goon", 1, "conworker1", 1, 1, "wlconstr", "conworker1");
   char6.avatar.nextFrame();
   char6._visible = false;
   char6.isMasked = true;
   char7.createNPC(15, 15, 0, 0, "specific", 1, 1, 6514591, 4471431, "zombie", "z_zombie", "z_zombie", 1, 1, "z_dancer1", "z_dancer1", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char7._visible = false;
   char7.isMasked = true;
   char8.createNPC(0, 0, 0, 0, "specific", 1, 1, 16760231, 5323563, 3, 355, "z_survivalist", "z_survivalist", "z_survivalist", "z_survivalist", "pvampire_girl02", 1, 1, "z_survivalist", 1);
   char8.avatar.nextFrame();
   char8._visible = false;
   char9.createNPC(100, 100, 0, 0, "specific", 1, 1, 16760231, 5323563, 3, 355, "z_survivalist", "z_survivalist", "z_survivalist", "z_survivalist", "pvampire_girl02", 1, 1, "z_survivalist", 1);
   char9.avatar.nextFrame();
   char9._visible = false;
   _root.nextFrame();
}
function init()
{
   darkFade._visible = false;
   delete char3.onPress;
   delete char3.onRollOver;
   delete char3.onRelease;
   delete char4.onPress;
   delete char4.onRollOver;
   delete char4.onRelease;
   delete char5.onPress;
   delete char5.onRollOver;
   delete char5.onRelease;
   if(char.avatar.checkEvent("zombie_beatBunkerFPS") && !char.avatar.checkItem(medallionNum))
   {
      _root.trc("Position character for end game");
      charEOF = char.onEnterFrame;
      delete char.onEnterFrame;
      char._x = char.x = char.targetX = 1520;
      char._y = char.y = char.targetY = 870;
      char.currentHit = null;
      char.ground = 870;
   }
   for(var _loc3_ = 1; _loc3_ <= numRats; _loc3_++)
   {
      this["rat" + _loc3_]._visible = false;
   }
}
function init2()
{
   if(char.avatar.checkItem(cellPhoneNum) && !char.avatar.checkEvent("zombie_gotRomeroReceipt"))
   {
      cellPhone._visible = false;
      receipt.gotoAndStop("showReceipt");
      receipt.onRollOver = _root.useArrow;
      receipt.onPress = function()
      {
         char.clickClipTarget(receipt);
         receipt.targetFunction = function()
         {
            receipt._visible = false;
            char.avatar.FunBrain_so.data.zombieClueFrame = 3;
            char.avatar.completeEvent("zombie_gotRomeroReceipt");
            _root.pickedItem = notebookNum;
            _root.popup("getcard.swf");
         };
      };
   }
   else if(char.avatar.checkEvent("zombie_gotRomeroReceipt") && !char.avatar.checkItem(cellPhoneNum))
   {
      cellPhone._visible = true;
      cellClick.onRollOver = _root.useArrow;
      cellClick.onRelease = function()
      {
         char.clickClipTarget(cellPhone);
         cellPhone.targetFunction = function()
         {
            delete cellClick.onRollOver;
            delete cellClick.onRelease;
            cellPhone._visible = false;
            cellGlow.gotoAndStop(1);
            cellGlow._visible = false;
            char.avatar.getItem(cellPhoneNum);
            _root.pickedItem = cellPhoneNum;
            _root.popup("getcard.swf");
         };
      };
   }
   else
   {
      cellPhone._visible = false;
   }
   leftDoorMeter._visible = false;
   rightDoorMeter._visible = false;
   boards1._visible = false;
   boards2._visible = false;
   if(!char.avatar.checkEvent("zombie_openedBunker"))
   {
      char.avatar.completeEvent("zombie_openedBunker");
   }
   machineClick.onRollOver = _root.useArrow;
   machineClick.onPress = function()
   {
      char.clickClipTarget(ab_light);
      ab_light.targetFunction = function()
      {
         _root.manualSay(char, "This is some\nhigh-tech equipment.");
      };
   };
   whiteBoard.onRollOver = _root.useArrow;
   whiteBoard.onPress = function()
   {
      char.clickClipTarget(whiteBoard);
      whiteBoard.targetFunction = function()
      {
         _root.takeClick._visible = true;
         if(!_root.camera.scene.char.avatar.checkEvent("zombie_solvedWhiteboard") && charPondered != true)
         {
            _root.takeClick._visible = true;
            _root.manualSay(char, "I know the outbreak started\non October 22. Now,\nwhich food did only zombies ingest?");
            char.sayFunction = function()
            {
               charPondered = true;
               delete char.sayFunction;
               _root.popup("Zombie/whiteboard.swf", true, true, false);
            };
         }
         else
         {
            _root.popup("Zombie/whiteboard.swf", true, true, false);
         }
         _root.closePopupFunction = function()
         {
            _root.takeClick._visible = false;
            _root.camera.scene.char.avatar.FunBrain_so.data.zombie_wb_array = wb_array;
            if(solvedWB != true && _root.camera.scene.char.avatar.checkEvent("zombie_solvedWhiteboard") != true)
            {
               _root.manualSay(char, "I must be missing something...");
            }
            delete _root.closePopupFunction;
         };
      };
   };
   landline.onRollOver = _root.useArrow;
   landline.onPress = function()
   {
      char.clickClipTarget(landline);
      landline.targetFunction = function()
      {
         _root.popup("Zombie/bunkerLandLine.swf", true, true, false);
      };
   };
   if(!char.avatar.checkEvent("zombie_gotCoffee"))
   {
      if(!char.avatar.checkEvent("zombie_solvedWhiteboard"))
      {
         coffeeMaker.onRollOver = _root.useArrow;
         coffeeMaker.onPress = function()
         {
            char.clickClipTarget(coffeeMaker);
            coffeeMaker.targetFunction = function()
            {
               _root.manualSay(char, "Nothing happened.\nLooks like it's\non a timer.");
            };
         };
      }
      else
      {
         coffeeMachine.gotoAndStop("coffeeDone");
         coffee.onRollOver = _root.useArrow;
         coffee.onRelease = function()
         {
            char.clickClipTarget(coffee);
            coffee.targetFunction = function()
            {
               coffee._visible = false;
               coffeeMachine.gotoAndStop("taken");
               char.avatar.getItem(coffeeNum);
               char.avatar.completeEvent("zombie_gotCoffee");
               _root.pickedItem = coffeeNum;
               _root.popup("getcard.swf");
            };
         };
      }
   }
   else
   {
      coffeeMachine.gotoAndStop("taken");
   }
   if(!char.avatar.checkEvent("zombie_curedRomero"))
   {
      zombieArea.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            inZombieZone = true;
            char1.Static = true;
            RawrRomero();
         }
         else
         {
            inZombieZone = false;
         }
      };
   }
   sharedContent.useFlashlight();
   sharedContent.turnOnFlashlight();
   if(!char.avatar.checkEvent("zombie_curedRomero"))
   {
      sharedContent.makeZombie(char1);
   }
   else
   {
      char1._visible = false;
      char2._visible = true;
      if(!char.avatar.checkEvent("zombie_beatBunkerFPS"))
      {
         char2.interaction = "phrase";
         char2.talkyText = "Quick!\nBoard up that doorway!";
         _root.takeClick._visible = true;
         panChar = char2;
         _root.manualSay(char2, "They're coming!\nQuick!\nBoard up that doorway!");
         char2.sayFunction = function()
         {
            panChar = char;
            _root.takeClick._visible = false;
            doorExit1._visible = false;
            machineClick._visible = false;
            delete char2.sayFunction;
            boardPile1.onRollOver = _root.useArrow;
            boardPile1.onPress = function()
            {
               char.clickClipTarget(boards1);
               boards1.targetFunction = function()
               {
                  _root.takeClick._visible = true;
                  char._xscale = -100;
                  sharedContent.turnOnFlashlight();
                  char.action("hammer");
                  _global.setTimeout(Delegate.create(this, ReadyAttack), 3000);
               };
            };
         };
      }
      cage.play();
      cage.gotoAndStop("open");
      cageWall.id = null;
      cageWall.funcName = null;
      if(!char.avatar.checkEvent("zombie_bonusStarted"))
      {
         char2.checkHits = true;
         char2.baseGround = baseGround;
         char2.ground = baseGround;
         char2.clickClipTarget(charPoint2);
         char2.reachedTargetFunction = function()
         {
            char2._xscale = 100;
            if(char.avatar.checkEvent("zombie_beatBunkerFPS") && !char.avatar.checkItem(medallionNum))
            {
               char3._visible = true;
               char4._visible = true;
               char5._visible = true;
               _root.takeClick._visible = true;
               panChar = char2;
               char._xscale = -100;
               _root.manualSay(char2, "Brilliant Work!");
               char2.sayFunction = function()
               {
                  delete char2.sayFunction;
                  FinalSequence();
               };
            }
         };
      }
   }
   boards1.onRollOver = _root.useArrow;
   boards1.onPress = ClickBoard;
   boards2.onRollOver = _root.useArrow;
   boards2.onPress = ClickBoard;
   if(char.avatar.checkEvent("zombie_beatBunkerFPS") && !char.avatar.checkItem(medallionNum))
   {
      var c = 0;
      this.onEnterFrame = function()
      {
         if(c >= 1)
         {
            delete this.onEnterFrame;
            char.onEnterFrame = charEOF;
         }
         else
         {
            c++;
         }
      };
      char3._visible = true;
      char3.action("dizzy");
      machineClick._visible = false;
   }
   else if(char.avatar.checkItem(medallionNum) && !char.avatar.checkEvent("zombie_bonusStarted"))
   {
      char2.interaction = "phrase";
      char2.talkyText = "Well done!\nNow we should see\nabout cleaning up this mess!";
      char2.sayFunction = function()
      {
         QueryDay2();
      };
   }
   else if(char.avatar.checkEvent("zombie_bonusStarted") && char.avatar.checkItem(superAntidote) && !char.avatar.checkEvent("zombie_bonusCompleted"))
   {
      char2.checkHits = true;
      char2.baseGround = baseGround;
      char2.ground = baseGround;
      char2._x = char2.x = char2.targetX = 1114;
      char2._y = char2.y = char2.targetY = 667;
      char2._xscale = -100;
      char2.interaction = "chat";
      char2.q1 = "What was that?";
      char2.q2 = "We've got to go help him!";
      char2.q3 = "What's the plan?";
      char2.a1 = "Rats... zombified rats!\nWhen we dumped the blueberry juice\ninto the sewers, they must have gotten to it.";
      char2.a2 = "I'm afraid we may\nhave bigger problems.";
      char2.a3 = "Take this extra-concentrated\nzombie antidote.";
      char2.chatFunction2 = function()
      {
         _root.manualSay(char2, "If that sludge gets into the\nwater supply, it'll cause a zombie outbreak\nten times bigger than the last!");
      };
      char2.chatFunction3 = function()
      {
         _root.manualSay(char2, "Head outside and find an entrance to\nthe sewers and add it to each of the three\npumps feeding the city's water supply!");
      };
   }
   else if(char.avatar.checkEvent("zombie_bonusStarted") && !char.avatar.checkItem(superAntidote))
   {
      char2.checkHits = true;
      char2.baseGround = baseGround;
      char2.ground = baseGround;
      char2.clickClipTarget(charPoint2);
      char2.interaction = "phrase";
      char2.talkyText = "Well done!\nNow we should see\nabout cleaning up this mess!";
      char2.sayFunction = function()
      {
         continueBonusQuest();
      };
   }
   else if(char.avatar.checkEvent("zombie_bonusCompleted"))
   {
      char2.checkHits = true;
      char2.baseGround = baseGround;
      char2.ground = baseGround;
      char2.clickClipTarget(charPoint2);
      char2.interaction = "phrase";
      char2.talkyText = "Great Work! Now I\nhave to find something new\nto work on to keep me busy!";
   }
}
function SolvedWhiteboard()
{
   _root.closePopup();
   _root.takeClick._visible = true;
   _root.manualSay(char, "It's the blueberries!");
   char.sayFunction = function()
   {
      _root.manualSay(char, "Now, I just need to\nget my hands on some\nso I can run the tests...");
      char.sayFunction = function()
      {
         delete char.sayFunction;
         char._xscale = 100;
         panChar = coffeeMachine;
         delete coffeeMaker.onRollOver;
         delete coffeeMaker.onPress;
         coffeeMachine.play();
      };
   };
}
function FinishedCoffee()
{
   panChar = char;
   _root.takeClick._visible = false;
   delete coffeeMachine.onRollOver;
   delete coffeeMachine.onPress;
   coffee.onRollOver = _root.useArrow;
   coffee.onRelease = function()
   {
      char.clickClipTarget(coffee);
      coffee.targetFunction = function()
      {
         coffee._visible = false;
         coffeeMachine.gotoAndStop("taken");
         char.avatar.completeEvent("zombie_gotCoffee");
         char.avatar.getItem(coffeeNum);
         _root.pickedItem = coffeeNum;
         _root.popup("getcard.swf");
      };
   };
}
function BusySignal()
{
   _root.closePopup();
   _root.manualSay(char, "Busy signal.");
}
function Ringing()
{
   _root.closePopup();
   if(!char.avatar.checkItem(cellPhoneNum))
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "It's ringing!");
      char.sayFunction = function()
      {
         delete char.sayFunction;
         panChar = char1;
         char1.action("grief");
         _global.setTimeout(Delegate.create(this, DropCellPhone), 1200);
      };
   }
   else
   {
      _root.manualSay(char, "I already have\ndoctor Romero's cell phone.");
   }
}
function DropCellPhone() /*: 6 */
{
   cellPhone._visible = true;
   com.greensock.TweenLite.from(cellPhone, 1, {_x: char1._x, _y: char._y - 50, _rotation: 170, onComplete: FocusPhone});
   receipt.play();
   receipt.onRollOver = _root.useArrow;
   receipt.onPress = function()
   {
      char.clickClipTarget(receipt);
      receipt.targetFunction = function()
      {
         receipt._visible = false;
         char.avatar.FunBrain_so.data.zombieClueFrame = 3;
         char.avatar.completeEvent("zombie_gotRomeroReceipt");
         _root.pickedItem = notebookNum;
         _root.popup("getcard.swf");
      };
   };
}
function FocusPhone()
{
   panChar = cellPhone;
   _global.setTimeout(Delegate.create(this, ResetCamera), 1800);
   cellGlow.play();
   cellClick.onRollOver = _root.useArrow;
   cellClick.onRelease = function()
   {
      char.clickClipTarget(cellPhone);
      cellPhone.targetFunction = function()
      {
         delete cellClick.onRollOver;
         delete cellClick.onRelease;
         cellPhone._visible = false;
         cellGlow.gotoAndStop(1);
         cellGlow._visible = false;
         char.avatar.getItem(cellPhoneNum);
         _root.pickedItem = cellPhoneNum;
         _root.popup("getcard.swf");
      };
   };
}
function OpenNoteBook()
{
   _root.closePopup();
   _root.popup("Zombie/notebook.swf", true, true, false);
   savedOnClose = _root.popupClose.btnClose.onRelease;
   _root.popupClose.btnClose.onRelease = function()
   {
      _root.closePopup();
      _root.popup("Zombie/whiteboard.swf", true, true, false);
      _root.popupClose.btnClose.onRelease = savedOnClose;
   };
   openingNoteBook = false;
}
function RawrRomero()
{
   if(rawring != true)
   {
      if(startled != true)
      {
         StunChar();
      }
      rawring = true;
      char1.action("kissstart");
      this.onEnterFrame = function()
      {
         _root.trace(char1.charState);
         if(char1.charState == "stand")
         {
            _root.trc("finished action");
            rawring = false;
            delete this.onEnterFrame;
         }
      };
   }
}
function StartZombieAttack() /*: 6 */
{
   zombiesAttacking = true;
   b1bangNum = random(50);
   b2bangNum = random(50);
   b3bangNum = random(50);
   this.onEnterFrame = function()
   {
      if(boards1strength > 0)
      {
      }
      if(boards2strength > 0)
      {
      }
      var _loc5_ = Math.floor((1 - boards1strength / boardStrength) * 100);
      var _loc4_ = Math.floor((1 - boards2strength / boardStrength) * 100);
      rightDoorMeter.gotoAndStop(_loc5_);
      leftDoorMeter.gotoAndStop(_loc4_);
      if(_loc5_ > 50 || _loc4_ > 50)
      {
         if(repairAlert != true)
         {
            _root.manualSay(char2, "They are almost through!\nRepair the doors!");
            repairAlert = true;
            char2.sayFunction = function()
            {
               repairAlert = false;
            };
         }
      }
      if(_loc5_ == 100)
      {
         _root.takeClick._visible = true;
         delete this.onEnterFrame;
         panChar = boards1;
         boards1._visible = false;
         darkFade._visible = true;
         darkFade.play();
      }
      if(_loc4_ == 100)
      {
         _root.takeClick._visible = true;
         delete this.onEnterFrame;
         panChar = boards2;
         boards2._visible = false;
         darkFade._visible = true;
         darkFade.play();
      }
      for(var _loc3_ = 1; _loc3_ <= 3; _loc3_++)
      {
         if(this["c" + _loc3_] == this["b" + _loc3_ + "bangNum"])
         {
            boards1["plank" + _loc3_].play();
            _root.showSound("thump", boards1._x + 30, boards1._y - 78, 3);
            this["c" + _loc3_] = 0;
            this["b" + _loc3_ + "bangNum"] = random(50);
         }
         else
         {
            this["c" + _loc3_]++;
         }
      }
   };
}
function ClickBoard()
{
   if(zombiesAttacking)
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         if(this._name == "boards1")
         {
            char._xscale = -100;
            if(sharedContent.beam._visible)
            {
               RepairBoards(this);
            }
            else
            {
               _root.manualSay(char, "I need some\nlight to work.");
            }
         }
         else
         {
            char._xscale = 100;
            if(sharedContent.beam._visible)
            {
               RepairBoards(this);
            }
            else
            {
               _root.manualSay(char, "I need some\nlight to work.");
            }
         }
      };
   }
   else
   {
      _root.manualSay(char, "I sure hope\nthat's sturdy enough.");
   }
}
function RepairBoards($boards)
{
   char.action("hammer");
   $boards.onEnterFrame = function()
   {
      if(_root.camera.scene.char.charState == "action" && _root.camera.scene.sharedContent.beam._visible)
      {
         if($boards._name == "boards1")
         {
            if(boards1strength < boardStrength)
            {
               boards1strength += 10;
            }
         }
         else if(boards2strength < boardStrength)
         {
            boards2strength += 10;
         }
      }
      else
      {
         _root.camera.scene.char.action("stand");
         _root.trc("done");
         delete this.onEnterFrame;
      }
   };
}
function UseBlueberries()
{
   char.clickClipTarget(ab_light);
   ab_light.targetFunction = function()
   {
      if(!char.avatar.checkEvent("zombie_curedRomero"))
      {
         if(machineActive != true)
         {
            machineClick._visible = false;
            ab_screen.play();
            ab_light.play();
            ActivateMachine("normal");
            machineActive = true;
         }
      }
      else
      {
      }
   };
}
function UseEnergyBoost()
{
   char.hideSay();
   _root.manualSay(char2, "Let's get to work!");
   _root.takeClick._visible = true;
   char.clickClipTarget(ab_light);
   char2.sayFunction = function()
   {
      panChar = char;
      char._xscale = 100;
      _root.manualSay(char, "Did you hear that!?");
      char.sayFunction = function()
      {
         panChar = doorExit1;
         _global.setTimeout(Delegate.create(this, PrepareBoards1), 2500);
         delete char2.sayFunction;
         delete char.sayFunction;
      };
   };
}
function PrepareBoards1()
{
   panChar = char;
   char._xscale = -100;
   _root.manualSay(char2, "They're coming!\nQuick!\nBoard up that doorway!");
   char2.interaction = "phrase";
   char2.talkyText = "Quick! Board up that doorway!";
   doorExit1._visible = false;
   char2.sayFunction = function()
   {
      delete char2.sayFunction;
      _root.takeClick._visible = false;
      boardPile1.onRollOver = _root.useArrow;
      boardPile1.onPress = function()
      {
         char.clickClipTarget(boards1);
         boards1.targetFunction = function()
         {
            _root.takeClick._visible = true;
            char._xscale = -100;
            sharedContent.turnOnFlashlight();
            char.action("hammer");
            _global.setTimeout(Delegate.create(this, ReadyAttack), 3000);
         };
      };
   };
}
function ReadyAttack()
{
   delete boardPile1.onRollOver;
   delete boardPile1.onPress;
   char.action("stand");
   _root.manualSay(char, "That should hold them...\nfor a while.");
   boards1._visible = true;
   boards2._visible = true;
   char.sayFunction = function()
   {
      delete char.sayFunction;
      panChar = char2;
      ab_screen.play();
      ab_light.play();
      crankValue = 0;
      _root.manualSay(char2, "Great, the antidote is\nready for processing!");
      char2.sayFunction = function()
      {
         zombieArea2.onEnterFrame = function()
         {
            if(this.hitTest(char))
            {
               delete zombieArea2.onEnterFrame;
               _root.takeClick._visible = true;
               StartZombieAttack();
               sharedContent.makeZombie(char6);
               sharedContent.makeZombie(char7);
               char6._visible = true;
               char7._visible = true;
               panChar = boards1;
               _global.setTimeout(Delegate.create(this, ReadyAttack3), 2000);
            }
         };
         delete char2.sayFunction;
         _root.takeClick._visible = false;
         panChar = char;
      };
   };
}
function ReadyAttack2()
{
   panChar = boards2;
   _global.setTimeout(Delegate.create(this, ReadyAttack3), 2000);
}
function ReadyAttack3()
{
   panChar = char;
   char._xscale = -100;
   _root.takeClick._visible = false;
   ActivateMachine("boost");
   _root.manualSay(char2, "They're trying\nto break through!");
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "Hurry!\nTurn the crank as\nquick as you can!");
      char2.talkyText = "Hurry!\nTurn the crank as\nquick as you can!";
      delete char2.sayFunction;
   };
}
function ActivateMachine($mode)
{
   ab_crank.onRollOver = _root.useArrow;
   ab_crank.onPress = function()
   {
      cranking = true;
   };
   ab_crank.onRelease = function()
   {
      cranking = false;
   };
   ab_crank.onReleaseOutside = function()
   {
      cranking = false;
   };
   var p = 0;
   ab_crank.onEnterFrame = function()
   {
      if(cranking == true)
      {
         if(rotValue < 15)
         {
            rotValue += 0.2;
         }
      }
      else if(rotValue > 0)
      {
         rotValue -= 0.3;
         if(rotValue < 0)
         {
            rotValue = 0;
         }
      }
      this._rotation += rotValue;
      crankValue += rotValue;
      if($mode == "normal")
      {
         if(crankValue > crankTotal1)
         {
            crankValue = crankTotal1;
         }
         p = Math.floor(crankValue / crankTotal1 * 100);
      }
      else
      {
         if(crankValue > crankTotal2)
         {
            crankValue = crankTotal2;
         }
         if(crankValue / crankTotal2 > 0.75 && stage1 != true)
         {
            stage1 = true;
            _root.manualSay(char2, "We're almost there!");
            char2.action("score");
         }
         else if(crankValue / crankTotal2 > 0.5 && stage2 != true)
         {
            stage2 = true;
            _root.manualSay(char2, "Hurry!\nThey're almost through!");
            char2.action("grief");
         }
         p = Math.floor(crankValue / crankTotal2 * 100);
      }
      ab_meter.gotoAndStop(p);
      if(p >= 100)
      {
         ab_light.gotoAndPlay("getGun");
         ab_screen.gotoAndStop("complete");
         ab_crank.onRelease();
         delete ab_crank.onRollOver;
         delete ab_crank.onPress;
         delete ab_crank.onRelease;
         if($mode == "normal")
         {
            gunClick.onRollOver = _root.useArrow;
            gunClick.onRelease = function()
            {
               char.clickClipTarget(gunClick);
               gunClick.targetFunction = function()
               {
                  machineActive = false;
                  ab_meter.gotoAndStop(1);
                  ab_light.gotoAndStop(1);
                  ab_screen.gotoAndStop(1);
                  crankValue = 0;
                  if(!char.avatar.checkItem(medicalGunNum))
                  {
                     delete gunClick.onRollOver;
                     delete gunClick.onRelease;
                     char.avatar.getItem(medicalGunNum);
                     char.avatar.deleteItem(blueberriesNum);
                  }
                  _root.pickedItem = medicalGunNum;
                  _root.popup("getcard.swf");
               };
            };
         }
         else
         {
            FPSSequence();
         }
         delete this.onEnterFrame;
      }
   };
}
function FPSSequence()
{
   delete this.onEnterFrame;
   _root.takeClick._visible = true;
   panChar = char2;
   _root.manualSay(char2, "Great! It's ready!");
   if(!char.avatar.checkEvent("zombie_usedBlaster"))
   {
      char.deleteItem(blueberriesNum);
      char.deleteItem(energyBoostNum);
      char.avatar.completeEvent("zombie_usedBlaster");
   }
   boards1._visible = false;
   boards2._visible = false;
   rightDoorMeter._visible = false;
   leftDoorMeter._visible = false;
   char2.sayFunction = function()
   {
      sharedContent.makeZombie(char9);
      char6.clickClipTarget(zombiePoint1);
      char7.clickClipTarget(zombiePoint1);
      char9._visible = true;
      panChar = boards1;
      _global.setTimeout(Delegate.create(this, FPSSequence3), 3000);
   };
}
function FPSSequence3()
{
   panChar = char2;
   _root.manualSay(char2, "The zombies have\nbroken through!");
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "Quick, hit them\nwith the antidote!");
      char2.sayFunction = function()
      {
         char.clickClipTarget(ab_light);
         ab_light.targetFunction = function()
         {
            char.avatar.loadPart("item", "z_medgun");
            ab_screen.gotoAndStop(1);
            ab_light.gotoAndStop(1);
            ab_meter.gotoAndStop(1);
            panChar = char2;
            char2.clickClipTarget(charPoint3);
            char2.reachedTargetFunction = function()
            {
               cage.gotoAndPlay("close");
               char2._xscale = 100;
               _root.manualSay(char2, "I'm just going to\nhang out in here.\nYou can handle it!");
               char2.sayFunction = function()
               {
                  panChar = char;
                  char._xscale = 100;
                  _global.setTimeout(Delegate.create(this, startFPSGame), 500);
               };
            };
         };
      };
   };
}
function useMedicalGun()
{
   _root.takeClick._visible = true;
   sharedContent.turnOffFlashlight();
   char.avatar.loadPart("item", "z_medgun");
   startled = true;
   char.clickClipTarget(charPoint1);
   charPoint1.targetFunction = function()
   {
      char._xscale = -100;
      char.action("salute");
      _global.setTimeout(Delegate.create(this, cureRomero), 1000);
   };
}
function cureRomero() /*: 7 */
{
   function UpdateChar()
   {
      _root.trc(skinColor.color);
      char1.avatar.changeSkinColor(skinColor.color);
      char1.avatar.setColors();
   }
   function SwitchChars()
   {
      char2._visible = true;
      char1._visible = false;
      char1._x = 9000;
      char1._y = 8000;
      char1.Static = true;
      cageWall.id = null;
      cageWall.funcName = null;
      cage.play();
   }
   panChar = char2;
   splash.play();
   _root.manualSay(char1, "Gah!!");
   var skinColor = {color: 6514591};
   com.greensock.TweenMax.to(skinColor, 60, {hexColors: {color: 15783342}, onUpdate: UpdateChar, onComplete: SwitchChars, useFrames: true});
   delete char1.zombieUpdater.onEnterFrame;
   char1.avatar.head.eyes.zombieEyes.removeMovieClip();
   char1.avatar.head.eyes.gotoAndStop("open");
   char1.avatar.mouthFrame = "distressedMom";
   char1.avatar.marksFrame = "huntergiveup";
   char1.avatar.hairColor = 12893362;
   char1.avatar.setParts();
   char1.action("grief");
   var a = 0;
   char1.onEnterFrame = function()
   {
      if(a >= 8)
      {
         delete char1.onEnterFrame;
      }
      else
      {
         char1.avatar.head.eyes.gotoAndStop("open");
         a++;
      }
   };
}
function walkOut()
{
   char2.checkHits = true;
   char2.baseGround = baseGround;
   char2.ground = baseGround;
   char2.clickClipTarget(charPoint2);
   char2.reachedTargetFunction = function()
   {
      if(!char.avatar.checkEvent("zombie_beatBunkerFPS"))
      {
         char.avatar.loadPart("item", "");
         char.avatar.itemFrame = "flashlight";
         char.avatar.loadPart("item", char.avatar.itemFrame);
         char2._xscale = 100;
         _root.manualSay(char2, "You did it!");
         char2.action("score");
         char.avatar.completeEvent("zombie_curedRomero");
         char.avatar.deleteItem(medicalGunNum);
         char2.sayFunction = function()
         {
            _root.manualSay(char2, "But to make a big enough dose\nto cure the entire population,\nwe need to make more.");
            char2.sayFunction = function()
            {
               delete char2.sayFunction;
               char2.interaction = "phrase";
               char2.talkyText = "Quick,\nturn the crank!";
               UseEnergyBoost();
            };
         };
      }
      else
      {
      }
   };
}
function startFPSGame()
{
   char.loadScene("BunkerFPS", 1386, 1820, _root.island);
}
function ResetCamera()
{
   _root.takeClick._visible = false;
   panChar = char;
}
function StunChar($dir, $from)
{
   var _loc3_ = 0;
   var _loc4_ = -6;
   stunned = true;
   startled = true;
   _root.manualSay(char, "Cripes!\nIsn't that...");
   if(char.jumping == false && char.charState != "jump")
   {
      char.jumping = true;
      char.charState = "jump";
      char.hurting = true;
      char.ground = _root.camera.scene.baseGround;
      char.Static = true;
      char.avatar.onEnterFrame = Delegate.create(this, Recover);
   }
   else
   {
      char.hurting = true;
      char.ground = _root.camera.scene.baseGround;
      char.Static = true;
      char.avatar.onEnterFrame = Delegate.create(this, Recover);
   }
   if($dir == "right")
   {
      char.vSpeed = _loc4_;
      char.speed = _loc3_;
   }
   else
   {
      char.vSpeed = _loc4_;
      char.speed = -_loc3_;
   }
}
function Recover()
{
   UpdateCoords(char);
   if(char.hurting == false)
   {
      char.speed = 0;
      char.avatar.onEnterFrame = null;
   }
   stunned = false;
}
function UpdateCoords($char)
{
   $char.targetX = $char._x;
   $char.targetY = $char._y;
   $char.Static = true;
}
function ReloadScene($reason)
{
   loseText = $reason;
   retryText = "TRY AGAIN";
   quitText = "GIVE UP";
   cantQuit = true;
   doRetry = function()
   {
      char.loadScene(_root.desc, 2008, 454, _root.island);
   };
   doQuit = function()
   {
   };
   _root.popup("Zombie/loseScreen.swf");
}
function FinalSequence()
{
   boards2._visible = false;
   char._xscale = 100;
   panChar = char;
   char3.action("stand");
   char3.clickClipTarget(finalPoint1);
   char3.reachedTargetFunction = function()
   {
      delete char3.reachedTargetFunction;
      char3._xscale = -100;
      _root.manualSay(char3, "What happened?\nI feel like I just woke\nfrom the longest nap in history.");
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "And I'm starving!");
         char3.sayFunction = function()
         {
            delete char3.sayFunction;
            char4.clickClipTarget(finalPoint2);
            char4.reachedTargetFunction = function()
            {
               delete char4.reachedTargetFunction;
               char3._xscale = -100;
               _root.manualSay(char4, "Aww, man!\nThe zombie apocalypse\nis over? Bummer...");
               char4.sayFunction = function()
               {
                  delete char4.sayFunction;
                  char5.clickClipTarget(finalPoint3);
                  char5.reachedTargetFunction = function()
                  {
                     delete char5.reachedTargetFunction;
                     char3._xscale = 100;
                     char4._xscale = 100;
                     panChar = char5;
                     _root.manualSay(char5, "Excellent work, you two.\nThank you!");
                     char5.sayFunction = function()
                     {
                        panChar = char2;
                        char._xscale = -100;
                        char3._xscale = -100;
                        char4._xscale = -100;
                        char2.clickClipTarget(charPoint1);
                        char2.reachedTargetFunction = function()
                        {
                           _root.manualSay(char2, "Who are you?");
                           char2.sayFunction = function()
                           {
                              delete char2.sayFunction;
                              panChar = char5;
                              char._xscale = 100;
                              char3._xscale = 100;
                              char4._xscale = 100;
                              _root.manualSay(char5, "Samuel Brains,\nthe owner of\nBerry Delicious Smoothies.");
                              char5.sayFunction = function()
                              {
                                 panChar = char;
                                 _root.manualSay(char, "Hey, this is all your fault!");
                                 char.sayFunction = function()
                                 {
                                    _root.manualSay(char, "Your bootleg blueberries\ncaused this zombie outbreak!");
                                    char.sayFunction = function()
                                    {
                                       delete char.sayFunction;
                                       panChar = char5;
                                       char3._xscale = 100;
                                       char4._xscale = 100;
                                       _root.manualSay(char5, "And as an apology, I'd like\nto give you all these gift\ncertificates for free smoothies!");
                                       char5.sayFunction = function()
                                       {
                                          _root.manualSay(char5, "On the house!");
                                          char5.sayFunction = function()
                                          {
                                             delete char5.sayFunction;
                                             panChar = char;
                                             _root.manualSay(char3, "Why I ought to...");
                                             char3.sayFunction = function()
                                             {
                                                char5.canRun = true;
                                                char5.maxSpeed = char3.runMaxSpeed;
                                                char5.clickClipTarget(finalPoint4);
                                                char5.reachedTargetFunction = function()
                                                {
                                                   _root.manualSay(char4, "Brains!");
                                                   char4.sayFunction = function()
                                                   {
                                                      char3.canRun = true;
                                                      char3.maxSpeed = char4.runMaxSpeed;
                                                      char4.canRun = true;
                                                      char4.maxSpeed = char4.runMaxSpeed;
                                                      char3.clickClipTarget(finalPoint4);
                                                      char4.clickClipTarget(finalPoint4);
                                                      char3.reachedTargetFunction = function()
                                                      {
                                                         char3._visible = false;
                                                         char4._visible = false;
                                                         char5._visible = false;
                                                         delete char3.reachedTargetFunction;
                                                         char2.clickClipTarget(finalPoint3);
                                                         char2.reachedTargetFunction = function()
                                                         {
                                                            delete char2.reachedTargetFunction;
                                                            char2.action("place");
                                                         };
                                                      };
                                                   };
                                                };
                                             };
                                          };
                                       };
                                    };
                                 };
                              };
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
function placeFunction()
{
   char2.clickClipTarget(finalPoint1);
   char2.reachedTargetFunction = function()
   {
      delete char2.reachedTargetFunction;
      _root.manualSay(char2, "Hey, look,\nthat Brains guy\ndropped something.");
      char2.sayFunction = function()
      {
         char.avatar.getItem(medallionNum);
         _root.pickedItem = medallionNum;
         _root.popup("congratsBonus.swf", true);
         _root.takeClick._visible = false;
      };
   };
}
function startBonusQuest()
{
   _root.takeClick._visible = true;
   char.airControl = false;
   char.action("celebrate");
   _global.setTimeout(Delegate.create(this, Day2Line), 3000);
}
function Day2Line()
{
   char2.interaction = "phrase";
   char2.talkyText = "Well done!\nNow we should see\nabout cleaning up this mess!";
   _root.manualSay(char2, "Well done!\nNow we should see\nabout cleaning up this mess!");
   char2.sayFunction = function()
   {
      char.airControl = true;
      _root.takeClick._visible = false;
      QueryDay2();
   };
}
function QueryDay2()
{
   _root.popup("Zombie/bonusQuest.swf", true);
}
function continueBonusQuest()
{
   _root.takeClick._visible = true;
   darkFade._visible = true;
   darkFade.play();
}
function InitBonusQuest()
{
   _root.popup("Zombie/day2news.swf", true, true, true);
   char8._visible = true;
   delete char8.onRollOver;
   delete char8.onRelease;
   char5._visible = false;
   char4._visible = false;
   char3._visible = false;
   char._x = char.x = char.targetX = 1231;
   char._y = char.y = char.targetY = char2._y;
   char2._x = char2.x = char2.targetX = 1101;
   char2._xscale = -100;
   char._xscale = 100;
   sharedContent.turnOffFlashlight();
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      darkFade.play();
   };
}
function StartBonusQuest()
{
   var _loc2_ = 0;
   _root.takeClick._visible = true;
   _root.manualSay(char2, "It'll take a while to\nget back to normal,\nbut at least the worst has passed.");
   char2.sayFunction = function() /*: 3 */
   {
      _root.manualSay(char2, "And now I have\na new enigma to crack...");
      char2.sayFunction = function() /*: 3 */
      {
         _root.manualSay(char2, "How our friend here was able\nto survive for over 13 years in a\nshipping crate with no outside water!");
         char2.sayFunction = function() /*: 3 */
         {
            delete char2.sayFunction;
            char8._xscale = -100;
            _root.manualSay(char8, "Rats!");
            char8.action("grief");
            char._xscale = -100;
            char8.sayFunction = function() /*: 3 */
            {
               _root.manualSay(char2, "You...\ndrank rats?");
               char8._xscale = 100;
               char._xscale = 100;
               char2.sayFunction = function()
               {
                  delete char2.sayFunction;
                  char._xscale = -100;
                  char8._xscale = -100;
                  _root.manualSay(char8, "No, RATS!");
                  for(var _loc2_ = 1; _loc2_ <= numRats; _loc2_++)
                  {
                     _root.camera.scene["rat" + _loc2_]._visible = true;
                     _root.camera.scene["rat" + _loc2_].play();
                  }
                  panChar = char8;
                  char8.sayFunction = function()
                  {
                     delete char8.sayFunction;
                     _root.manualSay(char8, "See what happens when\nyou let your guard down\nfor one second?");
                     char8.action("hurt");
                     t = 0;
                     startY = char8._y;
                     char8.onEnterFrame = function()
                     {
                        t += 0.7;
                        char8._y = startY + 2 * Math.sin(t);
                        char8._x -= 8;
                     };
                     char2.clickClipTarget(jumpPoint1);
                     char.clickClipTarget(jumpPoint2);
                     char8.sayFunction = function()
                     {
                        _root.takeClick._visible = false;
                        panChar = char;
                        char2._xscale = -100;
                        char2.interaction = "chat";
                        char2.q1 = "What was that?";
                        char2.q2 = "We've got to go help him!";
                        char2.q3 = "What's the plan?";
                        char2.a1 = "Rats... zombified rats!\nWhen we dumped the blueberry juice\ninto the sewers, they must have gotten to it.";
                        char2.a2 = "I'm afraid we may\nhave bigger problems.";
                        char2.a3 = "Take this extra-concentrated\nzombie antidote.";
                        char2.chatFunction2 = function()
                        {
                           _root.manualSay(char2, "If that sludge gets into the\nwater supply, it'll cause a zombie outbreak\nten times bigger than the last!");
                        };
                        char2.chatFunction3 = function()
                        {
                           if(!char.avatar.checkItem(superAntidote))
                           {
                              char.avatar.getItem(superAntidote);
                              _root.pickedItem = superAntidote;
                              _root.popup("getcard.swf");
                              _root.camera.scene.getFunction = function()
                              {
                                 delete _root.camera.scene.getFunction;
                                 _root.manualSay(char2, "Head outside and find an entrance to\nthe sewers and add it to each of the three\npumps feeding the city's water supply!");
                              };
                           }
                           else
                           {
                              _root.manualSay(char2, "Head outside and find an entrance to\nthe sewers and add it to each of the three\npumps feeding the city's water supply!");
                           }
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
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
baseGround = 867;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "RomerosBunker";
roomNo = 753;
maxRight = 200;
maxLeft = 200;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var numRats = 11;
var openingNoteBook = false;
var startled = false;
var b1bangNum;
var b2bangNum;
var b3bangNum;
var c1 = 0;
var c2 = 0;
var c3 = 0;
var boardStrength = 1400;
var boards1strength = boardStrength;
var boards2strength = boardStrength;
var zombiesAttacking = false;
var wb_array;
var rotValue = 0;
var cranking = false;
var crankValue = 0;
var crankTotal1 = 5000;
var crankTotal2 = 6000;
var charEOF;
var savedOnClose;
