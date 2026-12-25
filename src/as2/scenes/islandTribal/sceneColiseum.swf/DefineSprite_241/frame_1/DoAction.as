function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(10);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 13806194, 4404779, "casual", 358, "wwdeputy", 1, "pgmc", "pgmc", "pgmc", 1, "ppopgirl1", 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 15121533, 4536617, "casual", 290, "athena", 1, "athena", "pgfan01", "pgfan01", "hero4", "probinhood1", 1, 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char10.createNPC(0, 0, 0, 0, "specific", 1, 1, 14735539, 4740668, "squint", 17, "pgwarrior", "pgwarrior", 1, "bare", "pgwarrior", 1, 1, 1, 1);
   char10.avatar.nextFrame();
   for(i = 3; i <= 9; i++)
   {
      npc = this["char" + i];
      npc.createNPC(50, 50, 0, 0, "specific", 1, 1, 13806194, 4404779, "casual", 358, "wwdeputy", 1, "pgmc", "pgmc", "pgmc", 1, "ppopgirl1", 1, 1);
      npc.avatar.nextFrame();
   }
   sharedContent.loadPoptropolis();
}
function init()
{
   poptropolis = sharedContent.poptropolis;
   sharedContent.makeWaterDrops();
   stepHit1.id = null;
   stepHit2.id = null;
   char10._visible = false;
   initNpcs();
   if(char.avatar.checkEvent("tribal_startedGames"))
   {
      setStarted();
      flame.init();
      if(char.avatar.checkEvent("tribal_bonusCompleted"))
      {
         setCompletedEvents();
         setBonusCompleted();
         hidePodium();
      }
      else if(char.avatar.checkEvent("tribal_wrestlingCompleted"))
      {
         setCompletedEvents();
         setCompletingBonus();
         hidePodium();
      }
      else if(char.avatar.checkItem(medalNum))
      {
         setCompletedEvents();
         setAncientWarrior();
         hidePodium();
      }
      else if(checkEventsCompleted())
      {
         showFinalWinner();
      }
      else if(checkEventsStarted())
      {
         showLastWinner();
      }
      else
      {
         hidePodium();
      }
   }
   else
   {
      setCeremony();
      hidePodium();
   }
}
function tribeChanged()
{
   trace("TRIBE CHANGED");
   sharedContent.poptropolis.tribeChanged();
   initNpcs();
   char3.talkyText = "The " + char3.tribeName + " are\ngoing to win this time!";
   char5.talkyText = "I'm going to win this\nfor the " + char5.tribeName + "!";
   char6.talkyText = "The " + char6.tribeName + " rule!";
   char8.talkyText = "I'm representing the " + char8.tribeName + ".";
   trace("PLAYER TRIBE: " + char.tribeName);
   if(winner1 != null)
   {
      tribalFlag.gotoAndStop(winner1.tribeName);
   }
}
function initNpcs()
{
   var _loc5_ = poptropolis.getOpponents();
   players = new Array(_loc5_.length);
   var _loc3_ = undefined;
   var _loc4_ = undefined;
   for(var _loc2_ = _loc5_.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc4_ = _loc5_[_loc2_];
      _loc3_ = this["char" + (_loc2_ + 3)];
      _loc3_.oppObj = _loc4_;
      _loc4_.changeLook(_loc3_);
      _loc3_.tribeName = _loc4_.getTribe().getName();
      players[_loc2_] = _loc3_;
   }
   char.oppObj = poptropolis.getPlayer();
   char.tribeName = char.oppObj.getTribe().getName();
   players.push(char);
}
function init2()
{
   if(completingBonus)
   {
      _root.takeClick._visible = true;
      char10.onPress();
   }
   else if(showingFinalWinner)
   {
      doFinale();
   }
   else if(showingWinner)
   {
      _root.takeClick._visible = true;
      panChar = char1;
      _root.manualSay(char1, "Congratulations to\nthe " + winner1.tribeName + ",\nwinner of our last event!");
      char1.sayFunction = function()
      {
         _root.takeClick._visible = false;
         panChar = char;
      };
   }
   else if(startingGames)
   {
      startCeremony();
   }
}
function checkEventsCompleted()
{
   completedAllEvents = true;
   for(i = 0; i < completedEventNames.length; i++)
   {
      if(!char.avatar.checkEvent(completedEventNames[i]))
      {
         completedAllEvents = false;
      }
   }
   if(completedAllEvents)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function checkEventsStarted()
{
   startedAnEvent = false;
   for(i = 0; i < completedEventNames.length; i++)
   {
      if(char.avatar.checkEvent(completedEventNames[i]))
      {
         startedAnEvent = true;
      }
   }
   if(startedAnEvent)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function changeCrowdEmotions()
{
   for(i = 1; i <= 4; i++)
   {
      cs = this["cs" + i];
      frameIndexArray = new Array(0, 1, 4);
      cs.frameIndex = frameIndexArray[Math.floor(Math.random() * 3)];
      cs.frameNum = cs.framesArray[cs.frameIndex] + Math.round(Math.random() * 4);
   }
}
function setCeremony()
{
   char._x = 50;
   startingGames = true;
   for(i = 3; i <= 9; i++)
   {
      npc = this["char" + i];
      npc.Static = true;
      npc._x = npc.targetX = 2420 + Math.random() * 40;
   }
}
function startCeremony()
{
   _root.createEmptyMovieClip("tribalSkipButton", _root.getNextHighestDepth());
   _root.tribalSkipButton.loadMovie("scenes/islandTribal/assets/skipButton.swf");
   _root.camera.scene.skipFunction = function()
   {
      _root.tribalSkipButton._visible = false;
      char.avatar.completeEvent("tribal_startedGames");
      char.loadScene(_root.desc, char1StartTarget._x + 150, char1StartTarget._y, _root.island);
   };
   _root.takeClick._visible = true;
   char1._x = 200;
   panChar = char1;
   savedPanMax = _root.panMax;
   _root.panMax = 10;
   char1.checkHits = true;
   char1.clickClipTarget(char1Target);
   char1.reachedTargetFunction = function()
   {
      positionMic();
      _root.manualSay(char1, "Ladies and gentlemen,\nit is my honor to welcome you to\nthe centennial Poptropolis Games!");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         panToSign();
      };
   };
}
function positionMic()
{
   char1.avatar.hand1._x = -50;
   char1.avatar.hand1._y = -10;
}
function resetMic()
{
   char1.avatar.hand1._x = 0;
   char1.avatar.hand1._y = 30;
}
function panToSign()
{
   changeCrowdEmotions();
   panChar = signTarget;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         panChar = char1;
         _root.manualSay(char1, "Will the representatives from\neach tribe please come forward.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            startLineUp();
         };
      }
   };
}
function startLineUp()
{
   char._x = -_root.camera._x - 200;
   char.clickClipTarget(lineTarget);
   lineTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      panChar = lineTarget2;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait % 10 == 0)
         {
            charNum = wait / 10 + 2;
            this["char" + charNum].targetX = lineTarget._x + 60 * wait / 10;
         }
         if(wait == 120)
         {
            _root.panMax = 10;
            panChar = lineTarget3;
         }
         if(wait > 180)
         {
            delete onEnterFrame;
            _root.manualSay(char1, "Let the Poptropolis Flame\nilluminate this contest and\nignite our thirst for victory!");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               char1._xscale = char1.charScale;
               lightFlame();
            };
         }
      };
   };
}
function lightFlame()
{
   panChar = char2;
   wait = 0;
   bolt.radius = 32;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         wait = 0;
         bolt._visible = true;
         char2.avatar.head.eyes.eyelids._visible = false;
         onEnterFrame = function()
         {
            char2.avatar.head.eyes.pupils.gotoAndStop("up");
            char2.avatar.hand1._x += (-25 - char2.avatar.hand1._x) / 12;
            char2.avatar.hand1._y += (-100 - char2.avatar.hand1._y) / 12;
            bolt._x = char2._x - char2.avatar._x - 0.36 * char2.avatar.hand1._x;
            bolt._y = char2._y + char2.avatar._y + 0.36 * char2.avatar.hand1._y;
            bolt._rotation = -char2.avatar.item._rotation + 90;
            bolt.radians = 3.141592653589793 * bolt._rotation / 180;
            addBoltFlame();
            wait++;
            if(wait > 90)
            {
               delete onEnterFrame;
               fireBolt();
            }
         };
      }
   };
}
function fireBolt()
{
   panChar = bolt;
   _root.panMax = savedPanMax;
   bolt.vx = 7;
   bolt.vy = -50;
   bolt.onEnterFrame = function()
   {
      this.vy += 1;
      this._x += this.vx;
      this._y += this.vy;
      this._rotation = (2 * (this.vy > 0) - 1) * 75;
      if(this.vy > 0 && this._y > 960)
      {
         delete this.onEnterFrame;
         this._visible = false;
         panChar = signTarget;
         flame.init();
         waitForFlame();
         changeCrowdEmotions();
      }
      this.radians = 3.141592653589793 * this._rotation / 180;
      addBoltFlame();
      addBoltFlame();
   };
}
function addBoltFlame()
{
   boltFlame = fg.attachMovie("BoltFlameAnimation", "flame" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
   boltFlame._x = bolt._x + bolt.radius * Math.cos(bolt.radians) + Math.random() * 10 - 5;
   boltFlame._y = bolt._y + bolt.radius * Math.sin(bolt.radians) + Math.random() * 10 - 5;
   boltFlame._xscale = boltFlame._yscale = Math.random() * 50 + 50;
   boltFlame.vy = 0;
   boltFlame.onEnterFrame = moveBoltFlame;
}
function moveBoltFlame()
{
   this.vy += -0.5;
   this._y += this.vy;
   this._xscale = this._yscale += 2;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function waitForFlame()
{
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         char2.avatar.head.eyes.pupils.gotoAndStop(1);
         char2.avatar.hand1._x = 10;
         char2.avatar.hand1._y = 40;
         doEmotions();
         panChar = char1;
         char1._xscale = -char1.charScale;
         _root.manualSay(char1, "Let the games begin!");
         _root.tribalSkipButton._visible = false;
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            resetMic();
            char1.clickClipTarget(char1StartTarget);
            char1.reachedTargetFunction = function()
            {
               this._xscale = -this.charScale;
               this.checkHits = false;
               _root.manualSay(char1, "Talk to me when you're\nready to compete.");
               char1.sayFunction = function()
               {
                  delete this.sayFunction;
                  setStarted();
                  panChar = char;
                  _root.takeClick._visible = false;
                  char.avatar.completeEvent("tribal_startedGames");
                  char1.talkyText = "Which event will you\nbe competing in first?";
                  for(i = 3; i <= 9; i++)
                  {
                     npc = this._parent["char" + i];
                     npc.Static = false;
                  }
               };
            };
         };
      }
   };
}
function doEmotions()
{
   for(i = 3; i <= 9; i++)
   {
      this["char" + i].action(actionsArray[Math.floor(Math.random() * actionsArray.length)]);
   }
   char.action("score");
}
function setStarted()
{
   for(i = 1; i <= 9; i++)
   {
      this["char" + i].interaction = "phrase";
   }
   char1.talkyText = "Which event will you\nbe competing in next?";
   char1.targetFunction = function()
   {
      delete char1.targetFunction;
      char1.sayFunction = function()
      {
         _root.popup("Tribal/selectEvent.swf", true);
      };
   };
   char2.avatar.itemFrame = 1;
   char2.avatar.item._visible = false;
   char2.talkyText = "Here are the overall rankings.";
   char2.sayFunction = function()
   {
      _root.popup("Tribal/overallRankingsScreen.swf", true, true);
   };
   scoreboard.onRollOver = _root.useArrow;
   scoreboard.onRelease = function()
   {
      _root.popup("Tribal/overallRankingsScreen.swf", true, true);
   };
   char3.talkyText = "The " + char3.tribeName + " are\ngoing to win this time!";
   char4.talkyText = "You don't stand a chance.";
   char5.talkyText = "I'm going to win this\nfor the " + char5.tribeName + "!";
   char6.talkyText = "The " + char6.tribeName + " rule!";
   char7.talkyText = "Good luck out there.\nYou're going to need it.";
   char8.talkyText = "I'm representing the " + char8.tribeName + ".";
   char9.talkyText = "I've been training my whole\nlife for this competition.";
   createEmptyMovieClip("crowdEmotionChanger", getNextHighestDepth());
   crowdEmotionChanger.wait = 0;
   crowdEmotionChanger.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 155)
      {
         this.wait = 0;
         changeCrowdEmotions();
      }
   };
}
function hidePodium()
{
   podium._visible = false;
   tribalFlag._visible = false;
   for(i = 1; i <= 3; i++)
   {
      this["podiumHit" + i].id = null;
      if(char.currentHit == this["podiumHit" + i])
      {
         char.platformOff();
      }
   }
   stepHit1.id = "hit";
   stepHit2.id = "hit";
}
function showLastWinner()
{
   var _loc6_ = char.avatar.FunBrain_so.data.TribeLastMatch;
   if(_loc6_ == null)
   {
      hidePodium();
      return;
   }
   var _loc5_ = undefined;
   var _loc4_ = undefined;
   for(var _loc3_ = players.length - 1; _loc3_ >= 0; _loc3_--)
   {
      _loc5_ = players[_loc3_];
      _loc4_ = _loc5_.oppObj.getRank(_loc6_);
      if(_loc4_ >= 3)
      {
      }
      else
      {
         this["winner" + (_loc4_ + 1)] = _loc5_;
      }
   }
   showingWinner = true;
   char._x = char1._x + 150;
   char._y = baseGround;
   char._xscale = char.charScale;
   _root.camera._x = 0 - (char._x - 320);
   winner1.talkyText = "I won!";
   winner2.talkyText = "Second place!";
   winner3.talkyText = "Third place isn't bad.";
   positionWinners();
}
function showFinalWinner()
{
   showingFinalWinner = true;
   char._x = char1._x + 300;
   char._y = baseGround;
   char._xscale = char.charScale;
   char1.checkHits = true;
   char1._x = char1.targetX = char1EndTarget._x;
   char1._y = char1.targetY = char1EndTarget._y;
   char1._xscale = -char1.charScale;
   panChar = char1;
   var _loc4_ = poptropolis.getLeaders();
   var _loc1_ = undefined;
   var _loc3_ = undefined;
   for(var _loc2_ = players.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = players[_loc2_];
      _loc3_ = _loc1_.oppObj;
      if(_loc3_ == _loc4_[0])
      {
         winner1 = _loc1_;
      }
      else if(_loc3_ == _loc4_[1])
      {
         winner2 = _loc1_;
      }
      else if(_loc3_ == _loc4_[2])
      {
         winner3 = _loc1_;
      }
   }
   winner1.talkyText = "I am the champion!";
   winner2.talkyText = "I was so close!";
   winner3.talkyText = "Third place isn't bad.";
   positionWinners();
}
function positionWinners()
{
   for(i = 1; i <= 3; i++)
   {
      winner = this["winner" + i];
      winner.Static = true;
      winner._x = winner.targetX = this["podiumHit" + i]._x;
      winner._y = winner.targetY = winner.ground = this["podiumHit" + i]._y;
      winner._xscale = winner.charScale;
      winner.onPress = function()
      {
         _root.manualSay(this, this.talkyText);
      };
   }
   createEmptyMovieClip("winnerMover", getNextHighestDepth());
   winnerMover.onEnterFrame = function()
   {
      if(!winner1.engaged && winner1.charState != "action" && Math.random() * 30 < 1)
      {
         if(Math.random() < 0.5)
         {
            winner1.action("proud");
         }
         else
         {
            winner1.action("score");
         }
      }
   };
   tribalFlag.gotoAndStop(winner1.tribeName);
}
function doFinale()
{
   _root.takeClick._visible = true;
   positionMic();
   _root.manualSay(char1, "My friends, the tribal champions\nhave all competed with honor.\nHere are the final results.");
   char1.sayFunction = function()
   {
      scoreboard.onRelease();
      _root.closePopupFunction = function()
      {
         delete _root.closePopupFunction;
         continueFinale();
      };
   };
}
function continueFinale()
{
   _root.manualSay(char1, "In the Poptropolis Games, there can be\nonly one winner. I present to you the\ngrand champion of all Poptropica...");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "The " + winner1.tribeName + "!");
      char1.sayFunction = function()
      {
         char1.checkHits = false;
         char1.platformOff();
         char1.clickClipTarget(char1StartTarget);
         resetMic();
         char1.reachedTargetFunction = function()
         {
            doCry();
            _root.manualSay(char1, winner1.tribeName + ", I bestow\nupon you the Gold Medallion.");
            char1.sayFunction = function()
            {
               winner1.action("proud");
               _root.manualSay(char1, "Your tribe reigns supreme--\nuntil the next Poptropolis Games.");
               char1.sayFunction = function()
               {
                  delete char1.sayFunction;
                  _root.takeClick._visible = false;
                  panChar = char;
                  setCompletedEvents();
                  if(winner1 == char)
                  {
                     _root.pickedItem = medalNum;
                     char.avatar.getItem(medalNum);
                     _root.popup("congratsBonus.swf", true);
                     _root.closePopupFunction = function()
                     {
                        delete _root.closePopupFunction;
                        startBonusQuest();
                     };
                  }
                  else
                  {
                     setLost();
                     _root.popup("Tribal/gameOver.swf", true);
                  }
               };
            };
         };
      };
   };
}
function doCry()
{
   winner1.action("score");
   for(i = 3; i <= 9; i++)
   {
      if(this["char" + i] != winner1)
      {
         this["char" + i].action("cry");
      }
   }
   if(char != winner1)
   {
      char.action("cry");
   }
}
function setCompletedEvents()
{
   char1.talkyText = "You've already competed\nin all the events.";
   delete char1.targetFunction;
   char3.talkyText = "That was a tough competition!";
   char4.talkyText = "It's finally over.";
   char5.talkyText = "Time to head back home.";
   char6.talkyText = "I'm exhausted!";
   char7.talkyText = "Good job out there.";
   char8.talkyText = "I'm getting out of here before\nthe island sinks back into the sea!";
   char9.talkyText = "This has been the greatest\nexperience of my life!";
}
function setLost()
{
   char1.sayFunction = function()
   {
      _root.popup("Tribal/gameOver.swf", true);
   };
}
function startBonusQuest()
{
   _root.takeClick._visible = true;
   delete winnerMover.onEnterFrame;
   createEmptyMovieClip("earthShaker", getNextHighestDepth());
   earthShaker.mag = 6;
   earthShaker.t = 0;
   earthShaker.onEnterFrame = function()
   {
      this.t += 0.7853981633974483;
      _y = this.mag * Math.sin(this.t);
      if(this.mag > 0)
      {
         this.mag += -0.2;
      }
      if(this.t > 30)
      {
         this.t = 0;
         this.mag = 4;
      }
   };
   _root.manualSay(winner1, "Is that an earthquake?");
   winner1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(winner2, "Is it the island sinking\nback into the sea!?");
      winner2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(winner3, "Is it something I ate?");
         winner3.sayFunction = function()
         {
            delete this.sayFunction;
            showAncientWarrior();
         };
      };
   };
}
function showAncientWarrior()
{
   char10._visible = true;
   panChar = char10;
   char10.clickClipTarget(char10Target);
   char10.reachedTargetFunction = function()
   {
      delete earthShaker.onEnterFrame;
      _root.manualSay(char10, "Who dares to call themselves\nthe Champion of Poptropica?");
      char10.sayFunction = function()
      {
         panChar = char;
         _root.manualSay(char, "Well, um... me?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char10;
            _root.manualSay(char10, "Fraud! I challenge you\nto the most ancient of\ncontests: wrestling!");
            char10.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char;
               _root.takeClick._visible = false;
               char10.onPress();
               setAncientWarrior();
            };
         };
      };
   };
}
function setAncientWarrior()
{
   char1.targetX = char1StartTarget._x + 70;
   char10._visible = true;
   char10._x = char10.targetX = char10Target._x;
   char10._xscale = -char10.charScale;
   char10.interaction = "chat";
   char10.q2 = "I accept!";
   char10.a2 = "Prepare for battle. There can\nbe only one champion!";
   char10.q3 = "I'd rather not.";
   char10.a3 = "As I thought! You are a coward,\nnot worthy of that medallion\naround your neck.";
   char10.chatFunction2 = function()
   {
      if(_root.isActiveMember() || testMode)
      {
         if(!char.avatar.checkEvent("tribal_bonusStarted"))
         {
            char.avatar.completeEvent("tribal_bonusStarted");
            if(char.avatar.checkEvent("tribal_blockedFromBonus"))
            {
               _root.trackCampaign(gCampaignName, "Started", "Bonus Quest", "Converted");
            }
            else
            {
               _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
            }
         }
         char.loadScene("Wrestling", 347, 411, _root.island);
      }
      else
      {
         char.avatar.completeEvent("tribal_blockedFromBonus");
         _root.popup("Tribal/bonusBlock.swf", true);
      }
   };
   char10.targetFunction = function()
   {
      char1._xscale = char1.charScale;
   };
}
function setCompletingBonus()
{
   completingBonus = true;
   setAncientWarrior();
   char10.interaction = "phrase";
   char10.talkyText = "Such strength! You... you truly\nare the champion of Poptropica!";
   char.avatar.completeEvent("tribal_bonusCompleted");
   if(char.avatar.checkEvent("tribal_blockedFromBonus"))
   {
      _root.trackCampaign(gCampaignName, "Won", "Bonus Quest", "Converted");
   }
   else
   {
      _root.trackCampaign(gCampaignName, "Won", "Bonus Quest");
   }
   setBonusCompleted();
   char10.sayFunction = function()
   {
      delete this.sayFunction;
      this.onEnterFrame = function()
      {
         this._alpha -= 1;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
            char._xscale = -char.charScale;
            _root.manualSay(char1, char1.talkyText);
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
               char.avatar.getItem(bonusOutfitNum);
               _root.pickedItem = bonusOutfitNum;
               _root.popup("getcard.swf");
               getFunction = function()
               {
                  delete getFunction;
                  char1.action("score");
                  char.airControl = false;
                  char.action("celebrate");
               };
            };
         }
      };
   };
}
function setBonusCompleted()
{
   char1.talkyText = "All hail " + char.avatar.loadName() + ":\nthe greatest champion\nPoptropica has ever known!";
   delete char1.targetFunction;
}
baseGround = 1288;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Coliseum";
roomNo = 641;
actionsArray = ["score", "proud", "celebrate"];
completedEventNames = ["tribal_archeryCompleted", "tribal_divingCompleted", "tribal_hurdlesCompleted", "tribal_javelinCompleted", "tribal_longJumpCompleted", "tribal_poleVaultCompleted", "tribal_powerLiftingCompleted", "tribal_shotPutCompleted", "tribal_tripleJumpCompleted"];
bolt._visible = false;
if(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base")
{
}
gCampaignName = "TribalPromo";
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var poptropolis;
var players;
