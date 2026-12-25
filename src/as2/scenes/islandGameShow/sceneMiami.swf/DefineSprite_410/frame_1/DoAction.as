function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3, char4, char5]);
   _root.loadSceneChars(5);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13557987, 0, "squint", 1, 1, "GSscaredHost", 1, "GSscaredHost", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16756940, 0, "squint", 1, 1, "GSventanaBright", 1, "GSventanaBright", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16756940, 0, "squint", 1, 1, "GSventanaBright", 1, "GSventanaBright", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16756940, 0, "squint", 1, 1, "GSventanaBright", 1, "GSventanaBright", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16756940, 0, "squint", 1, 1, "GSventanaBright", 1, "GSventanaBright", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char3.setMask(mask1);
   char4.setMask(mask2);
   char5.setMask(mask3);
   char1._alpha = 0;
   char1.talkHeight = 160;
   round = 1;
   prizes_mc._visible = false;
   char3._visible = char4._visible = char5._visible = false;
   char3.interaction = char4.interaction = char5.interaction = "none";
   char3.Static = char4.Static = char5.Static = true;
   delete char3.onRollOver;
   delete char3.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
   delete char5.onRollOver;
   delete char5.onPress;
   char2._xscale = -char2._xscale;
   char2.interaction = "none";
   char2.Static = true;
   if(!char.avatar.checkEvent("gameshow_hostShouting"))
   {
      this.onEnterFrame = function()
      {
         if(char._x > 2150 && char._x < 2300)
         {
            delete this.onEnterFrame;
            _root.takeClick._visible = true;
            char.clickClipTarget(hitclip);
            hitclip.targetFunction = function()
            {
               if(char._xscale > 0)
               {
                  char._xscale = -char._xscale;
               }
               _root.manualSay(char2, "You’ll pay for replacing me\nwith that sleek new model!");
               char2.sayFunction = function()
               {
                  delete this.sayFunction;
                  char2.clickTarget(-100);
                  pauseIt = setInterval(function()
                  {
                     clearInterval(pauseIt);
                     char2._visible = false;
                  }, 2500);
                  host_mc.host.gotoAndPlay("talkwide");
                  _root.manualSay(char1, "Ventana, please! This is no\nway to start your retirement!");
                  char1.sayFunction = function()
                  {
                     delete this.sayFunction;
                     host_mc.host.gotoAndPlay("idle");
                     _root.takeClick._visible = false;
                     char.avatar.completeEvent("gameshow_hostShouting");
                     doHostChat();
                  };
               };
            };
         }
      };
   }
   else if(!char.avatar.checkEvent("gameshow_hostChat"))
   {
      char2._visible = false;
      doHostChat();
   }
   else if(!char.avatar.checkEvent("gameshow_savedPrizes"))
   {
      char2._visible = false;
      char1.interaction = "phrase";
      char1.talkyText = "Find a way to get the\nprizes back to me safely!\nOtherwise, there’s no show!";
      char1.onRelease = function()
      {
         host_mc.host.gotoAndPlay("talk");
      };
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         host_mc.host.gotoAndPlay("idle");
         doStartGame();
      };
   }
   else if(!char.avatar.checkEvent("gameshow_wonSpin"))
   {
      char2._visible = false;
      char1.interaction = "phrase";
      char1.talkyText = "Just use your ticket when\nyou are ready to compete.";
      char1.onRelease = function()
      {
         host_mc.host.gotoAndPlay("talk");
      };
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         host_mc.host.gotoAndPlay("idle");
      };
   }
   else
   {
      char2._visible = false;
      host_mc._visible = false;
   }
   host_mc.onEnterFrame = function()
   {
      this._x = char1._x;
   };
   host_mc.host.gotoAndPlay("idle");
   Platform.InitWidth(this);
   initSectors();
}
function useSpinTicket()
{
   char.loadScene("SFRStudio", 223, 421);
}
function doHostChat()
{
   char1.interaction = "chat";
   char1.q2 = "What’s going on?";
   char1.a2 = "My cohost’s circuits were getting\nrusty, so we replaced her\nwith a faster processing unit.\nNow she’s threatening to\ndestroy the show’s prizes!";
   char1.q3 = "What can I do?";
   char1.a3 = "Find a way to get the\nprizes back to me safely!\nOtherwise, there’s no show!";
   char1.askFunction2 = function()
   {
      delete this.askFunction2;
      host_mc.host.gotoAndPlay("talk");
   };
   char1.chatFunction2 = function()
   {
      delete this.chatFunction2;
      host_mc.host.gotoAndPlay("idle");
   };
   char1.askFunction3 = function()
   {
      delete this.askFunction3;
      host_mc.host.gotoAndPlay("talk");
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      delete this.chatFunction3;
      host_mc.host.gotoAndPlay("idle");
      char.avatar.completeEvent("gameshow_hostChat");
      _root.takeClick._visible = false;
      doStartGame();
   };
}
function doStartGame()
{
   char1.interaction = "phrase";
   char1.talkyText = "Stop Ventana!";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      host_mc.host.gotoAndPlay("idle");
   };
   _root.takeClick._visible = false;
   _root.popup("GameShow/prizeDropInstructions.swf", true, true, true);
   char1.clickTarget(1968);
}
function doGameReset()
{
   char1.onPress = function()
   {
      _root.takeClick._visible = true;
      host_mc.host.gotoAndPlay("talk");
      _root.manualSay(char1, "Find a way to get the\nprizes back to me safely!\nOtherwise, there’s no show!");
      char1.sayFunction = function()
      {
         host_mc.host.gotoAndPlay("idle");
         delete this.sayFunction;
         doStartGame();
      };
   };
}
function isOnGround(MC)
{
   onground = false;
   for(i = 0; i < 15; i++)
   {
      for(j = 0; j < 20; j++)
      {
         if(MC.hit.hitTest(ground["p" + i]["h" + j]))
         {
            onground = true;
            break;
         }
      }
   }
   if(onground == true)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function moveTheprizes_mc()
{
   accel += 0.3;
   speedX = speed + accel;
   if(prizes_mc.rot > 0 && prizes_mc._y < 2495)
   {
      prizes_mc._x += speedX * Math.cos(prizes_mc.rot * 0.017453292519943295);
      prizes_mc._y += speedX * Math.sin(prizes_mc.rot * 0.017453292519943295);
      prizes_mc.p.prize._rotation += 5;
   }
   else if(prizes_mc.rot < 0 && prizes_mc._y < 2495)
   {
      prizes_mc._x -= speedX * Math.cos(prizes_mc.rot * 0.017453292519943295);
      prizes_mc._y -= speedX * Math.sin(prizes_mc.rot * 0.017453292519943295);
      prizes_mc.p.prize._rotation -= 5;
   }
}
function movePrizes()
{
   if(!isOnGround(prizes_mc))
   {
      if(lastGround == true)
      {
         fallCount = 0;
         accel = 0;
         newX = 8;
         if(newX < 0)
         {
            newX = -newX;
         }
      }
      lastGround = false;
      accel += 0.8;
      prizes_mc._y += speed + accel;
      if(firstFall != true)
      {
         prizes_mc.txt = newX;
         if(prizes_mc.rot > 0 && newX > 0.5)
         {
            prizes_mc._x += newX;
            prizes_mc.p.prize._rotation += 5;
         }
         if(prizes_mc.rot < 0 && newX > 0.5)
         {
            prizes_mc._x -= newX;
            prizes_mc.p.prize._rotation -= 5;
         }
         newX -= accel / 2;
      }
      fallCount++;
   }
   else
   {
      firstFall = false;
      if(lastGround == false)
      {
         accel = 0;
      }
      lastGround = true;
      moveTheprizes_mc();
   }
   if(prizes_mc.rot == 0 && isOnGround(prizes_mc))
   {
      accel = 0;
      panChar = char;
   }
   else
   {
      panChar = prizes_mc;
   }
   for(i = 0; i < 15; i++)
   {
      if(prizes_mc.hitTest(ground["p" + i]))
      {
         prizes_mc.rot = int(ground["p" + i]._rotation);
         break;
      }
   }
   if(prizes_mc._y >= 2495 || prizes_mc.hitTest(char1))
   {
      delete prizes_mc.onEnterFrame;
      _root.takeClick._visible = true;
      prizes_mc._visible = false;
      if(prizes_mc.hitTest(char1))
      {
         if(fallCount > 30)
         {
            loseType = 2;
            finishGame(false);
            delete this.onEnterFrame;
         }
         else
         {
            round++;
            doStartLevel();
         }
      }
      else
      {
         loseType = 1;
         panChar = char1;
         finishGame(false);
         delete this.onEnterFrame;
      }
      char.clickClipTarget(hitmc);
   }
}
function doStartLevel()
{
   panChar = char1;
   for(i = 0; i < 15; i++)
   {
      this["p" + i]._rotation = 0;
      this["platform" + i]._rotation = 0;
      ground["p" + i]._rotation = 0;
   }
   if(round == 2)
   {
      prizes_mc._x = 2093.5;
      prizes_mc._y = 1345.5;
      prizes_mc.p.prize.gotoAndStop(2);
      host_mc.host.gotoAndPlay("talkwide");
      _root.manualSay(char1, "Oh, my precious! You’re safe,\nbut two of your brothers\nare still in danger.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         host_mc.host.gotoAndPlay("idle");
         _root.takeClick._visible = false;
         panChar = char4;
         char4._visible = true;
         char3._visible = false;
         prizes_mc._visible = true;
         char4.action("angry");
         _root.manualSay(char4, "You can’t fire me! I’ve\nwon the Robots’ Choice\nAward seven years in a row!");
         char4.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            dropThePrize();
         };
      };
   }
   else if(round == 3)
   {
      prizes_mc._x = 2133.5;
      prizes_mc._y = 737.5;
      prizes_mc.p.prize.gotoAndStop(3);
      host_mc.host.gotoAndPlay("talk");
      _root.manualSay(char1, "Were you frightened, my darling?");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         host_mc.host.gotoAndPlay("idle");
         _root.takeClick._visible = false;
         panChar = char5;
         char5._visible = true;
         char4._visible = false;
         prizes_mc._visible = true;
         char5.action("angry");
         _root.manualSay(char5, "No one can replace me.\nPrepare for a hard reboot!");
         char5.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            dropThePrize();
         };
      };
   }
   else
   {
      finishGame(true);
   }
}
function dropThePrize()
{
   accel = 0;
   speed = 2;
   prizes_mc.rot = 0;
   fallCount = 0;
   firstFall = true;
   prizes_mc.onEnterFrame = movePrizes;
   panChar = prizes_mc;
}
function cancelGame()
{
   doGameReset();
   _root.savedClose();
   _root.closePopup();
}
function startPrizeGame()
{
   for(i = 0; i < 15; i++)
   {
      this["p" + i]._rotation = 0;
      this["platform" + i]._rotation = 0;
      ground["p" + i]._rotation = 0;
   }
   prizes_mc._x = 1760.5;
   prizes_mc._y = 1974.5;
   prizes_mc.p.prize.gotoAndStop(1);
   char3._visible = true;
   char5._visible = false;
   char4._visible = false;
   prizes_mc._visible = true;
   panChar = char3;
   _root.takeClick._visible = true;
   char4.action("laugh");
   _root.manualSay(char3, "Bombs away!");
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      dropThePrize();
   };
   lastPlatform = "";
   hspeed = 1;
   platRot = 0;
   this.onEnterFrame = movePlatforms;
   _root.savedClose();
   _root.closePopup();
}
function movePlatforms()
{
   for(i = 0; i < 15; i++)
   {
      if(char.currentHit == this["p" + i])
      {
         if(char._x < this["p" + i]._x - 40 && this["platform" + i]._rotation > -20)
         {
            if(lastSide != "L" || lastPlatform != i)
            {
               hspeed = 1;
            }
            platRot = this["platform" + i]._rotation - 0.1 * hspeed;
            this["p" + i]._rotation = platRot;
            this["platform" + i]._rotation = platRot;
            ground["p" + i]._rotation = platRot;
            hspeed += 0.25;
            lastSide = "L";
         }
         else if(char._x > this["p" + i]._x + 40 && this["platform" + i]._rotation < 20)
         {
            if(lastSide != "R" || lastPlatform != i)
            {
               hspeed = 1;
            }
            platRot = this["platform" + i]._rotation + 0.1 * hspeed;
            this["p" + i]._rotation = platRot;
            this["platform" + i]._rotation = platRot;
            ground["p" + i]._rotation = platRot;
            hspeed += 0.25;
            lastSide = "R";
         }
         lastPlatform = i;
      }
      if(hspeed > 10)
      {
         hspeed = 10;
      }
   }
}
function finishGame(bol)
{
   if(!char.avatar.checkEvent("gameshow_savedPrizes"))
   {
      if(bol == true)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         host_mc.host.gotoAndPlay("happytalk");
         _root.manualSay(char1, "You did it! You saved my\nbabies! And for your heroism,\nI’d like to invite you to be a\ncontestant on Spin for Riches!");
         char1.sayFunction = function()
         {
            host_mc.host.gotoAndPlay("idle");
            delete this.sayFunction;
            panChar = char;
            char5._visible = false;
            char.avatar.completeEvent("gameshow_savedPrizes");
            char.avatar.getItem(spinTicketNum);
            _root.pickedItem = spinTicketNum;
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
            char1.interaction = "phrase";
            char1.talkyText = "Just use your\nSpin for Riches ticket when\nyou are ready to compete.";
            char1.onRelease = function()
            {
               host_mc.host.gotoAndPlay("talk");
            };
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               host_mc.host.gotoAndPlay("idle");
            };
         };
      }
      else
      {
         _root.takeClick._visible = true;
         _root.manualSay(char1, "Oh no! My poor baby!");
         host_mc.host.gotoAndPlay("cry");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            if(round == 1)
            {
               char3._visible = true;
               char3.avatar.gotoAndPlay("score");
               panChar = char3;
               _root.manualSay(char3, "HA! HA! HA!");
               char3.sayFunction = function()
               {
                  delete this.sayFunction;
                  panChar = char;
                  _root.popup("GameShow/prizeDropLose.swf", true, true, true);
                  _root.takeClick._visible = false;
               };
            }
            else if(round == 2)
            {
               char4._visible = true;
               char4.action("score");
               panChar = char4;
               _root.manualSay(char4, "HA! HA! HA!");
               char4.sayFunction = function()
               {
                  delete this.sayFunction;
                  panChar = char;
                  _root.popup("GameShow/prizeDropLose.swf", true, true, true);
                  _root.takeClick._visible = false;
               };
            }
            else
            {
               char5._visible = true;
               char5.action("score");
               panChar = char5;
               _root.manualSay(char5, "HA! HA! HA!");
               char5.sayFunction = function()
               {
                  delete this.sayFunction;
                  panChar = char;
                  _root.popup("GameShow/prizeDropLose.swf", true, true, true);
                  _root.takeClick._visible = false;
               };
            }
            round = 1;
            host_mc.host.gotoAndPlay("idle");
         };
      }
   }
   _root.pointer._alpha = 100;
   _root.savedClose();
   _root.closePopup();
}
function init2()
{
}
baseGround = 2650;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Miami";
roomNo = 519;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
