function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 11390076, 3957004, "open", "TT_elfQueen", "TT_elfQueen", 1, "TT_elfQueen", "TT_elfQueen", "TT_elfQueen", "TT_elfQueen", 1, "TT_elfQueen", "TT_elfQueen");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16506822, 4470824, "casual", "prisoner4", "shadow2", "WLgoon", "WLcontr", "WLgoon", "lawyer", 1, "2axe", 1, "conWorker1");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "norm", 13806194, 15190919, "casual", "prisoner3", "wwSlouch01", "WLgoon", 1, "WLgoon", "lawyer", 1, "chainSaw", 1, "conWorker1");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16639670, 13792800, "casual", 17, "PuertoRicoFarmer2", "WLgoon", 1, "WLgoon", "lawyer", 1, "2axe", 1, "conWorker1");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "norm", 8084542, 0, "casual", "shark", "wwGSEvil", "WLgoon", 1, "WLgoon", "lawyer", 1, "chainSaw", 1, "conWorker1");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 15764267, "squint", "astroKing", "goat1", "SS", "TT_dev", "SS", "SS", 1, "TT_dev", 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "prisoner3", "TT_elf2", "TT_elf1", 1, "TT_elf1", "TT_elf1", "TT_elft1", "TT_elfSpear", "TT_elf1", "TT_elf1");
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "prisoner3", "TT_elf2", "TT_elf1", 1, "TT_elf1", "TT_elf1", "TT_elft1", "TT_elfSpear", "TT_elf1", "TT_elf1");
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "prisoner3", "TT_elf2", "TT_elf1", 1, "TT_elf1", "TT_elf1", "TT_elft1", "TT_elfSpear", "TT_elf1", "TT_elf1");
   char9.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   elf._visible = false;
   char8.interaction = "none";
   delete char8.onRollOver;
   delete char8.onPress;
   char9.interaction = "none";
   delete char9.onRollOver;
   delete char9.onPress;
   if(!char.avatar.checkEvent("woodland_enteredCavern"))
   {
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      cnt = 0;
      this.onEnterFrame = function()
      {
         if(cnt == 30)
         {
            panChar = char7;
         }
         else if(cnt == 100)
         {
            panChar = nokken;
         }
         else if(cnt == 150)
         {
            panChar = goblin;
         }
         else if(cnt == 200)
         {
            panChar = troll;
         }
         else if(cnt == 250)
         {
            char.avatar.gotoAndPlay("tremble");
            panChar = char;
         }
         else if(cnt == 350)
         {
            panChar = char1;
            delete this.onEnterFrame;
            char.avatar.gotoAndPlay("stand");
            _root.manualSay(char1, "Welcome, young human. You\nare the first of your kind\nto journey so deep into\nthese magical woods.");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char;
               _root.takeClick._visible = false;
               char.avatar.completeEvent("woodland_enteredCavern");
            };
         }
         cnt++;
      };
   }
   for(i = 0; i < 4; i++)
   {
      this["s" + i].onRollOver = _root.useArrow;
      this["s" + i].onRelease = function()
      {
         this.gotoAndPlay("hide");
      };
   }
   dryad.onRollOver = dryad1.onRollOver = _root.useArrow;
   dryad.onRelease = dryad1.onRelease = function()
   {
      this.gotoAndPlay("loopy");
   };
   nokken.onRollOver = _root.useArrow;
   nokken.onRelease = function()
   {
      nokken.nokken.gotoAndPlay(2);
   };
   goblin.onRollOver = _root.useArrow;
   goblin.onRelease = function()
   {
      _root.showSound("gr", this._x, this._y - 20);
   };
   troll.onRollOver = _root.useArrow;
   if(!char.avatar.checkEvent("woodland_chatQueen"))
   {
      orb_mc.hit.onRollOver = _root.useArrow;
      orb_mc.hit.onRelease = function()
      {
         _root.manualSay(char, "Wow, what is this thing?");
      };
      char7.interaction = "phrase";
      char7.talkyText = "Her highness the queen\nwishes to speak with you.";
      troll.onRelease = function()
      {
         _root.showSay(char9, "Are you my mommy?");
      };
      char1.interaction = "chat";
      char1.q1 = "Who are you?";
      char1.a1 = "I am the elf queen.\nI rule this magical realm.";
      char1.q2 = "What is this place?";
      char1.a2 = "You are in the sacred tree\nhollow. This is the last\nrefuge of the magical world.";
      char1.q3 = "Humans forced you here?";
      char1.a3 = "Yes. Their bulldozers and their\nwrecking balls and their chainsaws\nhave destroyed our home and robbed\nit of much of its magic.";
      char1.askFunction2 = function()
      {
         _root.takeClick._visible = true;
      };
      char1.askFunction3 = function()
      {
         _root.takeClick._visible = true;
         char.avatar.head.mouth.gotoAndStop("scuba");
         char.avatar.mouthFrame = "scuba";
      };
      char1.chatFunction2 = function()
      {
         _root.manualSay(char1, "Human construction and\ndevelopment has nearly destroyed\nour forest habitat.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            char.avatar.head.mouth.gotoAndStop("scuba");
            char.avatar.mouthFrame = "scuba";
            _root.takeClick._visible = false;
         };
      };
      char1.chatFunction3 = function()
      {
         delete this.chatFunction3;
         delete this.sayFunction;
         char1.interaction = "phrase";
         char1.talkyText = "The orb must be protected\nat all costs if we are\never to defend ourselves.";
         _root.manualSay(char1, "This orb is the source of all\nremaining magic in this realm.");
         pauseIt = setInterval(function()
         {
            clearInterval(pauseIt);
            panChar = orb_mc;
            panWait();
         }, 4500);
      };
   }
   if(char.avatar.checkEvent("woodland_wonBattle") && char.avatar.checkItem(medalNum))
   {
      stone_mc._y = 508;
      wall_mc._x = 3100;
      tunnelExit._x = 2790;
   }
   if(char.avatar.checkEvent("woodland_wonBattle") && !char.avatar.checkItem(medalNum))
   {
      dobonuschat = true;
   }
   if(char.avatar.checkEvent("woodland_day2Start") && !char.avatar.checkEvent("woodland_day2Complete"))
   {
      orb_mc.gotoAndStop(2);
      fadeQueen();
      continueBonusQuest();
   }
   if(char.avatar.checkEvent("woodland_day2Start") && char.avatar.checkEvent("woodland_day2Complete"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Twice you have saved our home.\nWe will never forget you.";
      char7.interaction = "phrase";
      char7.talkyText = "Thank you for helping us.";
      troll.onRelease = function()
      {
         _root.showSay(char9, "You fixed it!");
      };
   }
   if(char.avatar.checkItem(medalNum) && !char.avatar.checkEvent("woodland_day2Start"))
   {
      orb_mc.gotoAndStop(2);
      if(!char.avatar.checkEvent("woodland_bonusChat"))
      {
         char7.interaction = "phrase";
         char7.talkyText = "Her highness the queen\nwishes to speak with you.";
         char1.interaction = "phrase";
         char1.talkyText = "You have restored the power of the\nmagical orb. Thank you, human.\nNow, we can begin to rebuild.";
         troll.onRelease = function()
         {
            _root.showSay(char9, "Are you my mommy?");
         };
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            startBonusChat();
         };
      }
      else
      {
         fadeQueen();
         startBonusQuest();
      }
   }
   if(char.avatar.checkEvent("woodland_chatQueen") && !char.avatar.checkEvent("woodland_wonBattle") || char.avatar.checkEvent("woodland_wonBattle") && !char.avatar.checkItem(medalNum))
   {
      if(char.avatar.checkEvent("woodland_chatQueen") && !char.avatar.checkEvent("woodland_wonBattle"))
      {
         stone_mc._y = 508;
         wall_mc._x = 3100;
         battleExit._x = 2790;
         char1.interaction = "none";
         delete char1.onRollOver;
         delete char1.onPress;
         char7.interaction = "none";
         delete char7.onRollOver;
         delete char7.onPress;
         delete troll.onRollOver;
         delete troll.onRelease;
         delete goblin.onRollOver;
         delete goblin.onRelease;
         delete nokken.onRollOver;
         delete nokken.onRelease;
         delete dryad.onRollOver;
         delete dryad.onRelease;
         delete dryad1.onRollOver;
         delete dryad1.onRelease;
      }
      else
      {
         _root.takeClick._visible = true;
         char._x = 2607;
         char._y = 1117;
         stone_mc._y = 508;
         wall_mc._x = 3100;
         tunnelExit._x = 2790;
         char.clickClipTarget(runhit);
         runhit.targetFunction = function()
         {
            char.clickClipTarget(givehit);
            givehit.targetFunction = function()
            {
               char._xscale = -char.charScale;
               panChar = char8;
               cnt = 0;
               this.onEnterFrame = function()
               {
                  if(cnt == 5)
                  {
                     delete this.onEnterFrame;
                     _root.pickedItem = shardsNum;
                     char.avatar.deleteItem(shardsNum);
                     _root.giveTarget = char8;
                     _root.popup("givecard.swf");
                     char8.giveFunction = function()
                     {
                        cnt = 0;
                        this.onEnterFrame = function()
                        {
                           if(cnt == 20)
                           {
                              flaremc.gotoAndPlay(2);
                           }
                           else if(cnt == 30)
                           {
                              orb_mc.gotoAndStop(2);
                              orb_mc._visible = true;
                              stone._alpha = 0;
                              char1.action("stand");
                              char7._alpha = 100;
                              elf._visible = false;
                              nokken.gotoAndStop(1);
                              dryad.gotoAndStop(1);
                              dryad1.gotoAndStop(1);
                              dryad2.gotoAndStop(1);
                              goblin.gotoAndPlay(1);
                              troll.gotoAndStop(1);
                           }
                           else if(cnt == 70)
                           {
                              panChar = char;
                           }
                           else if(cnt == 80)
                           {
                              delete this.onEnterFrame;
                              giveEnd();
                           }
                           cnt++;
                        };
                     };
                  }
                  cnt++;
               };
            };
         };
      }
      orb_mc._visible = false;
      char1.avatar.gotoAndStop("dizzystart");
      stone.alphaTo(100, 0);
      char1.avatar.Star._visible = false;
      char7._alpha = 0;
      elf._visible = true;
      nokken.gotoAndStop("end");
      dryad.gotoAndStop("end");
      dryad1.gotoAndStop("end");
      dryad2.gotoAndStop("end");
      goblin.gotoAndStop("end");
      troll.gotoAndStop("end");
   }
}
function init2()
{
}
function giveEnd()
{
   _root.pickedItem = amuletNum;
   char.avatar.deleteItem(amuletNum);
   _root.giveTarget = char1;
   _root.popup("givecard.swf");
   char1.giveFunction = function()
   {
      sharedContent.hideAmuletMenu();
      char.avatar.overshirtFrame = 1;
      char.avatar.setParts();
      char.avatar.savePartsToSO();
      _root.manualSay(char1, "You have restored the power of the\nmagical orb. Thank you, human.\nNow, we can begin to rebuild.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = medalNum;
         char.avatar.getItem(medalNum);
         _root.popup("congratsBonus.swf", true);
         getFunction = function()
         {
            delete getFunction;
            startBonusChat();
         };
      };
   };
}
function panWait()
{
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      panChar = char;
      _root.manualSay(char1, "The orb must be protected\nat all costs if we are\never to defend ourselves.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         startGoons();
      };
   }, 1500);
}
function doEnd1()
{
   p0._y = 1003;
   char3.avatar.gotoAndPlay("stand");
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      panChar = r1;
      r1.tween("_y", 1210, 1, "easeOutBack", 0);
      p1.tween("_y", 1210, 2, "linear", 1, doEnd2);
   }, 1000);
}
function doEnd2()
{
   p1._y = 1230;
   char5.avatar.gotoAndPlay("stand");
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      panChar = r2;
      r2.tween("_y", 1125, 0.75, "easeOutBack", 0);
      p2.tween("_y", 1125, 1, "linear", 0.75, doEnd3);
   }, 1000);
}
function doEnd3()
{
   p2._y = 1145;
   char2.avatar.gotoAndPlay("stand");
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      panChar = r3;
      r3.tween("_y", 850, 1, "easeOutBack", 0);
      p3.tween("_y", 850, 0.5, "linear", 1, doEnd4);
   }, 1000);
}
function doEnd4()
{
   p3._y = 870;
   char4.avatar.gotoAndPlay("stand");
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      panChar = r4;
      r4.tween("_y", 1195, 2.5, "easeOutBack", 0);
      p4.tween("_y", 1195, 2.5, "linear", 2, doEnd5);
   }, 1000);
}
function doEnd5()
{
   p4._y = 1215;
   char6.avatar.gotoAndPlay("stand");
   char._xscale = char.charScale;
   _root.manualSay(char6, "I must thank you.  You’ve led me\nto the heart of the magical forest.");
   char6.sayFunction = function()
   {
      char.avatar.gotoAndPlay("grief");
      _root.manualSay(char6, "And by breaching the creatures’\nmagical defenses, it will now\nbe quite easy for my workers to\nbulldoze this entire forest.");
      char6.sayFunction = function()
      {
         char1.avatar.gotoAndPlay("cry");
         delete this.sayFunction;
         _root.manualSay(char6, "Soon, I’ll build the biggest\ncasino the world has ever seen!");
         char6.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char4;
            char.avatar.gotoAndPlay("cry");
            char1.avatar.gotoAndPlay("grief");
            char4.avatar.gotoAndPlay("attack");
            pauseIt = setInterval(function()
            {
               clearInterval(pauseIt);
               delete orb_mc.onEnterFrame;
               orb_mc._visible = false;
               smashorb.gotoAndPlay(2);
               flaremc.gotoAndPlay(2);
               generateParticles(0, 0, dust_mc, true);
            }, 600);
         };
      };
   };
}
function doClimbEnd() /*: 6 */
{
   panChar = char1;
   _root.manualSay(char1, "I see goodness in your heart.\nTake this necklace. It contains\nthe last remaining bit of\nmagic in this ancient realm.");
   char1.sayFunction = function() /*: 6 */
   {
      delete this.sayFunction;
      _root.manualSay(char1, "Use it to stop the developer and\nsave the forest. You... you must!");
      char1.sayFunction = function() /*: 6 */
      {
         delete this.sayFunction;
         _root.pickedItem = amuletNum;
         char.avatar.getItem(amuletNum);
         _root.popup("getcard.swf");
         getFunction = function() /*: 6 */
         {
            delete getFunction;
            _root.manualSay(char1, "Go!  Save the forest!\nTake the tunnel passage\nto stop the developers.");
            char1.sayFunction = function() /*: 6 */
            {
               delete this.sayFunction;
               char1.avatar.gotoAndStop("dizzystart");
               char1.avatar.colorTo("0xCCCCCC", 1);
               stone.alphaTo(100, 1);
               char1.avatar.Star._visible = false;
               char.avatar.completeEvent("woodland_chatQueen");
               char7._alpha = 0;
               elf._visible = true;
               nokken.gotoAndStop("end");
               dryad.gotoAndStop("end");
               dryad1.gotoAndStop("end");
               dryad2.gotoAndStop("end");
               goblin.gotoAndStop("end");
               troll.gotoAndStop("end");
               var cnt = 0;
               this.onEnterFrame = function() /*: 6 */
               {
                  if(cnt == 100)
                  {
                     panChar = elf;
                  }
                  else if(cnt == 150)
                  {
                     panChar = nokken;
                  }
                  else if(cnt == 200)
                  {
                     panChar = goblin;
                  }
                  else if(cnt == 250)
                  {
                     panChar = troll;
                  }
                  else if(cnt == 300)
                  {
                     char.avatar.gotoAndPlay("grief");
                     panChar = char1;
                  }
                  else if(cnt == 350)
                  {
                     char.clickClipTarget(hitclip);
                  }
                  else if(cnt == 400)
                  {
                     delete this.onEnterFrame;
                     _loc3_ = ["FinalBattle", 50, 1560];
                     _root.camera.scene.char.exitRoom({desc: _loc3_, island: "Woodland"});
                  }
                  cnt++;
               };
            };
         };
      };
   };
}
function placeFunction()
{
   smashorb._visible = false;
   if(placeDone != true)
   {
      placeDone = true;
      cnt = 0;
      this.onEnterFrame = function()
      {
         if(cnt == 50)
         {
            delete this.onEnterFrame;
            for(i = 0; i < 5; i++)
            {
               this["p" + i]._y -= 120;
               if(i == 0)
               {
                  this["p" + i].tween("_y", -130, 3, "linear", 0, doClimbEnd);
                  char._xscale = -char._xscale;
               }
               else
               {
                  this["p" + i].tween("_y", -130, 3, "linear", 0);
               }
               this["r" + i].tween("_y", -130, 1, "linear", 3);
            }
            for(i = 2; i < 7; i++)
            {
               this["char" + i].action("climb");
            }
         }
         cnt++;
      };
   }
}
function startGoons()
{
   panChar = r0;
   char2._xscale = -100;
   char3._xscale = -100;
   char6._xscale = -100;
   for(i = 2; i < 7; i++)
   {
      this["char" + i].action("climbdown");
   }
   r0.tween("_y", 983, 1, "easeOutBack", 0);
   p0.tween("_y", 983, 1.5, "linear", 1, doEnd1);
   p0.onEnterFrame = function()
   {
      char2.targetY = char2._y = p2._y;
      char3.targetY = char3._y = p0._y;
      char4.targetY = char4._y = p3._y;
      char5.targetY = char5._y = p1._y;
      char6.targetY = char6._y = p4._y;
   };
   char1.avatar.gotoAndPlay("tremble");
}
function endSmash()
{
   panChar = char5;
   char.avatar.gotoAndPlay("grief");
   char1.avatar.gotoAndPlay("grief");
   _root.manualSay(char5, "Hey boss, look!  Magic!");
   char5.sayFunction = function()
   {
      delete this.sayFunction;
      for(i = 2; i < 6; i++)
      {
         this._parent["char" + i].avatar.gotoAndPlay("laugh");
      }
      grabPieces();
   };
}
function grabPieces()
{
   panChar = char6;
   char1.avatar.gotoAndPlay("dizzy");
   _root.manualSay(char6, "Take some souvenirs, boys!\nThat’s the last of this fairy\nstuff the world will ever see.");
   char6.sayFunction = function()
   {
      delete this.sayFunction;
      char.avatar.gotoAndPlay("cry");
      for(i = 2; i < 7; i++)
      {
         this._parent["char" + i].action("place");
      }
   };
}
function generateParticles(xPos, yPos, mc, blend) /*: 10 9 8 6 0 */
{
   particleCounter = 0;
   var _loc7_ = 10 + Math.random() * 10;
   for(var _loc5_ = 0; _loc5_ < _loc7_; _loc5_++)
   {
      _loc2_ = mc.attachMovie("particleObj", "particleObj" + particleCounter, mc.getNextHighestDepth());
      _loc2_._x = xPos - Math.random() * 60 + 60;
      _loc2_._y = yPos - Math.random() * 60 + 60;
      _loc2_._alpha = 10;
      _loc2_._xscale = _loc2_._yscale = 2000 + Math.random() * 400;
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
function fadeIn()
{
   if(fadeStop != true)
   {
      char1.alphaTo(100, 1, "linear", 0, fadeQueen);
   }
}
function fadeQueen()
{
   if(fadeStop != true)
   {
      char1.alphaTo(50, 1, "linear", 0, fadeIn);
   }
}
function startBonusChat()
{
   fadeQueen();
   _root.manualSay(char1, "Oh my...\nI suddenly feel so strange...");
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char, "What’s the matter?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char1, "The orb... we have not fully\nrestored its power. Unless\nwe do, the woodland creatures\nwill once again turn to stone.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char, "What can I do?");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char1, "When those goons shattered the\norb, its essence escaped and\nspread throughout the forest.");
               char1.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char1, "Search the woods for more\nmagical shards and bring them\nback here. You must hurry!");
                  char1.sayFunction = function()
                  {
                     char.avatar.completeEvent("woodland_bonusChat");
                     delete this.sayFunction;
                     _root.takeClick._visible = false;
                     _root.popup("Woodland/bonusQuest.swf", true);
                     startBonusQuest();
                  };
               };
            };
         };
      };
   };
}
function startBonusQuest()
{
   if(dobonuschat == true)
   {
      dobonuschat = false;
      startBonusChat();
   }
   else
   {
      char7.interaction = "phrase";
      char7.talkyText = "Please find the magical shards.";
      char1.interaction = "phrase";
      char1.talkyText = "Search the woods for more\nmagical shards and bring them\nback here. You must hurry!";
      troll.onRelease = function()
      {
         _root.showSay(char9, "Can you help us?");
      };
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.popup("Woodland/bonusQuest.swf", true);
      };
   }
}
function continueBonusQuest()
{
   if(!char.avatar.checkEvent("woodland_day2Start"))
   {
      char.avatar.completeEvent("woodland_day2Start");
   }
   if(!char.avatar.checkItem(amuletNum))
   {
      _root.takeClick._visible = true;
      _root.manualSay(char1, "You can use those tunnels to\nthe right to travel quickly\nthrough the realm. Take the\namulet, you will need it.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = amuletNum;
         char.avatar.getItem(amuletNum);
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            _root.takeClick._visible = false;
         };
      };
   }
   if(char.avatar.checkEvent("woodland_gotShard1") && char.avatar.checkEvent("woodland_gotShard2") && char.avatar.checkEvent("woodland_gotShard3") && char.avatar.checkEvent("woodland_gotShard4") && char.avatar.checkEvent("woodland_gotShard5"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Now we can fix the orb.";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         if(!char.avatar.checkEvent("woodland_day2Complete"))
         {
            _root.takeClick._visible = true;
            char.avatar.completeEvent("woodland_day2Complete");
            panChar = char8;
            cnt = 0;
            this.onEnterFrame = function()
            {
               if(cnt == 5)
               {
                  delete this.onEnterFrame;
                  _root.pickedItem = shardsNum;
                  char.avatar.deleteItem(shardsNum);
                  _root.giveTarget = char8;
                  _root.popup("givecard.swf");
                  char1.avatar.gotoAndPlay("stand");
                  char8.giveFunction = function()
                  {
                     cnt = 0;
                     this.onEnterFrame = function()
                     {
                        if(cnt == 20)
                        {
                           flaremc.gotoAndPlay(2);
                           fadeStop = true;
                        }
                        else if(cnt == 70)
                        {
                           panChar = char;
                           char1.avatar.gotoAndPlay("stand");
                           char1.alphaTo(100, 1);
                           _root.manualSay(char1, "Twice you have saved our home.\nWe will never forget you.");
                           char1.sayFunction = function()
                           {
                              delete this.sayFunction;
                              _root.takeClick._visible = false;
                              _root.popup("Woodland/bonusQuestFinish.swf", true);
                              char1.interaction = "phrase";
                              char1.talkyText = "Twice you have saved our home.\nWe will never forget you.";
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
   else if(!char.avatar.checkEvent("woodland_gotShard1") && !char.avatar.checkEvent("woodland_gotShard2") && !char.avatar.checkEvent("woodland_gotShard3") && !char.avatar.checkEvent("woodland_gotShard4") && !char.avatar.checkEvent("woodland_gotShard5"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Search the woods for more\nmagical shards and bring them\nback here. You must hurry!";
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "The orb grows stronger. But\nit is not enough. There are\nstill more shards to find!";
   }
   char7.interaction = "phrase";
   char7.talkyText = "Please find the magical shards.";
   troll.onRelease = function()
   {
      _root.showSay(char9, "Can you help us?");
   };
}
function closeFunction()
{
   if(char.avatar.checkEvent("woodland_day2Start"))
   {
      continueBonusQuest();
   }
   else
   {
      _root.manualSay(char1, "You can use those tunnels\nto the right to travel\nquickly through the realm.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char1.interaction = "phrase";
         char1.talkyText = "Search the woods for more\nmagical shards and bring them\nback here. You must hurry!";
         char1.sayFunction = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Woodland/bonusQuest.swf", true);
         };
      };
   }
}
baseGround = 1478;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Cavern";
roomNo = 628;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(9);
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
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
var blurfilter = new flash.filters.BlurFilter(9, 9, 1);
