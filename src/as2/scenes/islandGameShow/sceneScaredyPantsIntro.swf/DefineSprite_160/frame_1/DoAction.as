function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3, char4]);
   _root.loadSceneChars(3);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16777215, 0, "squint", 1, 1, 1, 1, "GSscaredContest1", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 200;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16777215, 0, "squint", 1, 1, "GSscaredContest2", 1, "GSscaredContest2", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 13557987, 0, "squint", 1, 1, "GSscaredHost", 1, "GSscaredHost", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale = char3._yscale = char3.charScale = 120;
   char3.talkHeight = 160;
   _root.nextFrame();
}
function init()
{
   setCharacters();
   setStage();
}
function init2()
{
   hostEnters();
}
function setCharacters()
{
   char.charState = null;
   char._xscale = -char.charScale;
   char._x = 92;
   char._y = baseGround;
   char1._xscale *= -1;
   char1.avatar._y += 15;
   char.onEnterFrame = char1.onEnterFrame = char2.onEnterFrame = checkCharState;
}
function checkCharState()
{
   if(this.charState == null)
   {
      if(doingEmotions)
      {
         if(Math.random() * 30 < 1)
         {
            this.action(this.emotion);
         }
      }
      else
      {
         this.charState = "stand";
         this.avatar.gotoAndPlay("stand");
      }
   }
}
function setStage()
{
   _root.takeClick._visible = true;
   _root.takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   instructions._alpha = 0;
   roundResults._alpha = 0;
   roundResults._visible = false;
   playerNames = [char.avatar.loadName(), "Ironhead V-2", "Dan-e Dictionot"];
   cookie = char.avatar.FunBrain_so.data;
   if(cookie.ScaredyPantsStage == undefined || cookie.ScaredyPantsStage > 3 || cookie.ScaredyPantsStage <= 0)
   {
      cookie.ScaredyPantsStage = 0;
      cookie.ScaredyPantsRoundScores = [0, 0, 0];
      cookie.ScaredyPantsScores = [0, 0, 0];
   }
   cookie.ScaredyPantsScores[0] += cookie.ScaredyPantsRoundScores[0];
   cookie.ScaredyPantsScores[1] += cookie.ScaredyPantsRoundScores[1];
   cookie.ScaredyPantsScores[2] += cookie.ScaredyPantsRoundScores[2];
   roundScores = cookie.ScaredyPantsRoundScores;
   cookie.ScaredyPantsRoundScores = [0, 0, 0];
   _root.trc(cookie.ScaredyPantsScores);
}
function advanceStage()
{
   cookie.ScaredyPantsStage++;
}
function setPedestals()
{
   maxScore = 0;
   minScore = 1000000;
   for(i = 1; i <= 3; i++)
   {
      pedestal = this["pedestal" + i];
      _root.convertToBitmap(pedestal.vectorArt, false);
      charNum = i - 1;
      if(charNum == 0)
      {
         pedestal.player = char;
      }
      else
      {
         pedestal.player = this["char" + charNum];
      }
      pedestal.playerName = playerNames[i - 1];
      curScore = cookie.ScaredyPantsScores[i - 1];
      if(curScore > maxScore)
      {
         maxScore = curScore;
      }
      if(curScore < minScore)
      {
         minScore = curScore;
      }
      if(cookie.ScaredyPantsStage == 0)
      {
         pedestal.rank._visible = false;
         pedestal.fldScore._visible = false;
      }
      else if(curScore >= 1000)
      {
         curScoreString = String(curScore / 1000);
         if(curScore % 1000 == 0)
         {
            curScoreString += ".";
         }
         newScoreString = "";
         newScoreLength = String(curScore).length + 1;
         for(j = 0; j < newScoreLength; j++)
         {
            if(curScoreString.charAt(j) == undefined || curScoreString.charAt(j) == "")
            {
               newScoreString += "0";
            }
            else if(curScoreString.charAt(j) == ".")
            {
               newScoreString += ",";
            }
            else
            {
               newScoreString += curScoreString.charAt(j);
            }
         }
         pedestal.fldScore.text = newScoreString;
      }
      else
      {
         pedestal.fldScore.text = curScore;
      }
   }
   for(i = 1; i <= 3; i++)
   {
      pedestal = this["pedestal" + i];
      curScore = cookie.ScaredyPantsScores[i - 1];
      pedestal.targetY = pedestal._y - 55;
      if(curScore == minScore)
      {
         pedestal.rank.gotoAndStop(3);
         loser = pedestal;
      }
      else if(curScore == maxScore)
      {
         pedestal.rank.gotoAndStop(1);
         pedestal.targetY -= 50;
         winner = pedestal;
      }
      else
      {
         pedestal.rank.gotoAndStop(2);
         pedestal.targetY -= 25;
      }
      pedestal.onEnterFrame = movePedestal;
   }
}
function movePedestal()
{
   if(_root.sceneIsVisible)
   {
      if(this._y > this.targetY)
      {
         this._y = this.player._y -= 1;
      }
      else
      {
         delete this.onEnterFrame;
      }
   }
}
function hostEnters()
{
   char3.clickClipTarget(hostTarget);
   char3.reachedTargetFunction = startAnnouncement;
}
function startAnnouncement()
{
   if(cookie.ScaredyPantsStage == 0)
   {
      _root.manualSay(char3, "Welcome to Scaredy Pants,\nthe game show that everyone is\nhaving nightmares about!");
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "You will compete in\nthree hair-raising races\nagainst the clock!");
         char3.sayFunction = function()
         {
            _root.manualSay(char3, "Here's some information\nabout our first challenge!");
            char3.sayFunction = function()
            {
               showInstructions();
               _root.manualSay(char3, "Click anywhere when\nyou're ready to begin.");
               delete this.sayFunction;
            };
         };
      };
   }
   else
   {
      showResults();
      char3.talkyText = "The results of round " + cookie.ScaredyPantsStage + " are in!";
      _root.manualSay(char3, char3.talkyText);
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "Let's take a look\nat those scores.");
         char3.sayFunction = function()
         {
            showPopResults();
         };
      };
   }
}
function continueAnnouncement()
{
   if(cookie.ScaredyPantsStage == 3)
   {
      _root.manualSay(char3, "It looks like we have\nour final winner!");
      char3.sayFunction = function()
      {
         setPedestals();
         doPlayerAnticipation();
         doHostEmotion("tremble");
         char3.talkyText = "And the winner is...";
         _root.manualSay(char3, char3.talkyText);
         char3.sayFunction = function()
         {
            doPlayerEmotions();
            char3.talkyText = winner.playerName + "!!! Congratulations,\nyou're the new\nScaredy Pants champion!";
            _root.manualSay(char3, char3.talkyText);
            char3.sayFunction = function()
            {
               if(winner.player == char)
               {
                  char.avatar.completeEvent("gameshow_wonScaredy");
                  showInstructions("win");
               }
               else
               {
                  showInstructions("lose");
               }
               delete this.sayFunction;
            };
         };
      };
   }
   else
   {
      setPedestals();
      doHostEmotion("pop");
      doPlayerAnticipation();
      char3.talkyText = "Overall, it looks like " + winner.playerName + "\nis in the lead!";
      _root.manualSay(char3, char3.talkyText);
      char3.sayFunction = function()
      {
         doPlayerEmotions();
         _root.manualSay(char3, "Here's some information\nabout our next challenge!");
         char3.sayFunction = function()
         {
            showInstructions();
            _root.manualSay(char3, "Click anywhere when\nyou're ready to begin.");
            delete this.sayFunction;
         };
      };
   }
}
function doPlayerEmotions()
{
   doingEmotions = true;
   doTheEmotions();
   bg.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      doTheEmotions();
   };
}
function doTheEmotions()
{
   for(i = 1; i <= 3; i++)
   {
      pedestal = this["pedestal" + i];
      if(pedestal == winner)
      {
         pedestal.player.action("score");
         pedestal.player.emotion = "score";
      }
      else if(pedestal == loser)
      {
         pedestal.player.action("stomp");
         pedestal.player.emotion = "stomp";
      }
      else if(pedestal == pedestal2)
      {
         pedestal.player.action("stomp");
         pedestal.player.emotion = "stomp";
      }
      else
      {
         pedestal.player.action("cry");
         pedestal.player.emotion = "cry";
      }
   }
}
function doPlayerAnticipation()
{
   for(i = 1; i <= 3; i++)
   {
      pedestal = this["pedestal" + i];
      pedestal.player.action("tremble");
   }
}
function doHostEmotion(frameName) /*: 2 0 */
{
   if(hostEmoter == undefined)
   {
      createEmptyMovieClip("hostEmoter", getNextHighestDepth());
   }
   hostEmoter.frameName = frameName;
   hostEmoter.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      char3.action(this.frameName);
   };
}
function showInstructions(frameLabel)
{
   if(frameLabel == undefined)
   {
      instructions.gotoAndStop(cookie.ScaredyPantsStage + 1);
   }
   else
   {
      instructions.gotoAndStop(frameLabel);
   }
   instructions.onEnterFrame = function()
   {
      curScreen._alpha -= 10;
      this._alpha += 10;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
         this._alpha = 100;
         curScreen._alpha = 0;
         curScreen._visible = false;
         clickToBegin();
      }
   };
}
function showResults()
{
   roundResults._visible = true;
   roundResults.fldResults.text = "ROUND " + cookie.ScaredyPantsStage + " RESULTS";
   for(i = 0; i < 3; i++)
   {
      roundResults["fldPlayer" + i].text = playerNames[i] + " + " + roundScores[i];
   }
   roundResults.onEnterFrame = function()
   {
      screen._alpha -= 10;
      this._alpha += 10;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
         this._alpha = 100;
         screen._alpha = 0;
         curScreen = this;
      }
   };
}
function showPopResults()
{
   createEmptyMovieClip("popResultShower", getNextHighestDepth());
   popResultShower.wait = 0;
   popResultShower.onEnterFrame = waitForPopResults;
}
function waitForPopResults()
{
   this.wait++;
   if(this.wait == 10)
   {
      popResult(0);
   }
   else if(this.wait == 30)
   {
      popResult(1);
   }
   else if(this.wait == 50)
   {
      popResult(2);
   }
   else if(this.wait > 110)
   {
      delete this.onEnterFrame;
      continueAnnouncement();
   }
}
function popResult(playerID)
{
   curPopResult = attachMovie("PopResult", "popResult" + playerID, getNextHighestDepth());
   curPedestal = this["pedestal" + (playerID + 1)];
   curPopResult.fldScore.text = "+ " + roundScores[playerID];
   if(playerID == 0)
   {
      curPlayer = char;
   }
   else
   {
      curPlayer = this["char" + playerID];
   }
   if(roundScores[playerID] > 0)
   {
      curPlayer.action("score");
   }
   else
   {
      curPlayer.action("stomp");
   }
   curPopResult._x = curPedestal._x;
   curPopResult._y = curPedestal._y - 120;
   curPopResult._xscale = curPopResult._yscale = 0;
   curPopResult.onEnterFrame = movePopResult;
}
function movePopResult()
{
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this._y -= 1;
   this._alpha -= 1;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function clickToBegin()
{
   _root.useArrow();
   _root.takeClick.onRollOver = _root.useArrow;
   _root.takeClick.onRelease = function()
   {
      if(cookie.ScaredyPantsStage == 0)
      {
         advanceStage();
         char.loadScene("ScaredyPants1", 96, 250);
      }
      else if(cookie.ScaredyPantsStage == 1)
      {
         advanceStage();
         char.loadScene("ScaredyPants2", 318, 447);
      }
      else if(cookie.ScaredyPantsStage == 2)
      {
         advanceStage();
         char.loadScene("ScaredyPants3", 492, 227);
      }
      else
      {
         advanceStage();
         char.loadScene("Istanbul", 4450, 1394);
      }
   };
}
baseGround = 447;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Scaredy Pants Hub";
roomNo = 522;
curScreen = screen;
_root.navBar._visible = false;
_root.makeBackground();
_root.makeForeground();
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
