function setOverlay()
{
   createEmptyMovieClip("overlay",getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf",overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = - _root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = - _root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy,dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function init()
{
   if(char.avatar.checkItem(matchesNum) || char.avatar.checkEvent("cryptid_usedMatches"))
   {
      matches._visible = false;
   }
   else
   {
      matches.id = "hit";
      matches.item = matchesNum;
      matches.funcName = "itemHit";
   }
   if(!char.avatar.checkEvent("cryptid_haveDart3"))
   {
      bulletinBoard._visible = false;
   }
   bulletinBoard.onRollOver = _root.useArrow;
   bulletinBoard.onPress = showBulletinBoard;
   customerDrinks.onRollOver = _root.useArrow;
   customerDrinks.onPress = customerDrinksComment;
   barDrinks.onRollOver = _root.useArrow;
   barDrinks.onPress = barDrinksComment;
   barFood.onRollOver = _root.useArrow;
   barFood.onPress = barFoodComment;
   tap.onRollOver = _root.useArrow;
   tap.onPress = tapComment;
   lochPopBarrel.onRollOver = _root.useArrow;
   lochPopBarrel.onPress = lochPopBarrelComment;
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,13806194,14665392,"squint","barPatron1","barPatron1","barPatron1",1,"barPatron1","tourist",1,1,1,"barPatron1");
   char1.avatar.nextFrame();
   char1._xscale = - char1.charScale;
   char2.createNPC(0,0,0,0,"specific",1,null,16506827,9203025,"squint","BigFoot",1,"barPatron2","surlyDartMan","barPatron2","policeman",1,1,1,1);
   char2.avatar.nextFrame();
   char3.createNPC(0,0,0,0,"specific",1,null,16703704,13536302,"squint","surlyDartMan",1,"surlyDartMan","surlyDartMan","surlyDartMan","MaintenanceMan",1,"dart",1,"surlyDartMan");
   char3.avatar.nextFrame();
   char4.createNPC(0,300,0,0,"specific",1,null,16703704,4207656,"squint","bartenderPub",1,"bartenderPub","bartenderPub","bartenderPub",2,1,1,"bartenderPub",1);
   char4.avatar.nextFrame();
   if(char.avatar.checkItem(whistleNum))
   {
      setFinalTextChar1();
      if(char.avatar.checkEvent("cryptid_haveLochPhoto3"))
      {
         char2.interaction = "phrase";
         char2.talkyText = "Your magic whistle works?\nI don\'t believe it!";
      }
      else
      {
         setFinalTextChar2();
      }
      dartGameRequired = false;
      char3.targetX = CHAR3_FINAL_X_POSITION;
      char3._x = char3.targetX;
      char3.interaction = "none";
      char3.targetFunction = launchDartGameIntroFinal;
   }
   else if(char.avatar.checkEvent("cryptid_haveDart3"))
   {
      setFinalTextChar1();
      setNextToFinalTextChar2();
      char3.Static = true;
      placeChar3OnRight();
      char3.interaction = "none";
      char3.targetFunction = launchDartGameIntroThree;
   }
   else if(char.avatar.checkEvent("cryptid_haveLochPhoto2"))
   {
      setFinalTextChar1();
      char2.interaction = "phrase";
      char2.talkyText = "I would be surprised if\nyou found evidence of\nNessie out there.";
      char3._visible = false;
      char3.Static = true;
      char3.interaction = "none";
      char3.targetFunction = launchDartGameIntroThree;
   }
   else if(char.avatar.checkItem(submarineNum))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I hope you can find\nNessie. Good luck!";
      char2.interaction = "phrase";
      char2.talkyText = "Enjoy yourself, but you\'re\nwasting your time. There\'s\nnaught out there but minnows.";
      char3._visible = false;
   }
   else if(char.avatar.checkEvent("cryptid_usedPhoto1"))
   {
      char1.interaction = char2.interaction = "none";
      char1.targetFunction = char2.targetFunction = launchDartGameIntroTwo;
      char3._visible = false;
   }
   else
   {
      char1.interaction = char2.interaction = "none";
      char1.targetFunction = launchInitialConversationChar1;
      char2.targetFunction = launchInitialConversationChar2;
      if(char.avatar.checkEvent("cryptid_haveDart2"))
      {
         char3._visible = false;
      }
      else
      {
         char3.interaction = "none";
         char3.targetFunction = launchDartGameIntroOne;
         faceChar3Right();
      }
   }
   char4.interaction = "phrase";
   if(char.avatar.checkEvent("cryptid_haveLochPhoto3"))
   {
      char4.talkyText = "So you\'ve seen the\nbeast! No one will\never believe you.";
   }
   else if(char.avatar.checkItem(whistleNum))
   {
      char4.talkyText = "Make sure to row far\nenough out that Nessie\ncan hear your whistle.";
   }
   else if(char.avatar.checkEvent("cryptid_haveDart3"))
   {
      char4.talkyText = "Sounds like your dive\nwas sub-standard.";
   }
   else if(char.avatar.checkEvent("cryptid_usedPhoto1"))
   {
      char4.talkyText = "That crooked oarsman\ndeserves a good\npaddling.";
   }
   else
   {
      char4.talkyText = "Another monster hunter, eh?\nOnly the twelfth one\nthis morning. Slow day!";
   }
   _root.nextFrame();
}
function setFinalTextChar1()
{
   char1.interaction = "phrase";
   char1.talkyText = "I will always\nbelieve in Nessie,\nno matter what!";
}
function setFinalTextChar2()
{
   char2.interaction = "phrase";
   char2.talkyText = "Do you really believe\nin a magic whistle?\nYou\'re just wasting your time!";
}
function setNextToFinalTextChar2()
{
   char2.interaction = "phrase";
   char2.talkyText = "You really shouldn\'t waste\nyour time like this\nchasing Nessie.";
}
function placeChar3OnRight()
{
   char3.targetX = 1812.9;
   char3._x = char3.targetX;
}
function setSourGrapesTextChar3()
{
   delete char3.targetFunction;
   char3.interaction = "phrase";
   char3.talkyText = "You beat me fair\nand square.  Beginner\'s\nluck, I say.";
   faceChar3Right();
}
function faceChar3Right()
{
   if(char3._xscale > 0)
   {
      char3._xscale = - char.charScale;
   }
}
function showBulletinBoard()
{
   _root.popup("Cryptid/newspaperArticle.swf",true,true);
}
function customerDrinksComment()
{
   _root.manualSay(char2,"Hands off, you wee nyaff!");
}
function barDrinksComment()
{
   _root.manualSay(char,"Those bottles are\nolder than I am!");
}
function barFoodComment()
{
   _root.manualSay(char,"All those carbs would\njust slow me down.");
}
function tapComment()
{
   _root.manualSay(char,"I don\'t think I\'m allowed\nto touch that.");
}
function lochPopBarrelComment()
{
   _root.manualSay(char,"The strong stuff, I see.");
}
function cleanInitialConversation()
{
   _root.takeClick._visible = true;
   conversationStepNumber = 0;
}
function launchInitialConversationChar1()
{
   cleanInitialConversation();
   char1.sayFunction = char2.sayFunction = stepThroughInitialConversationChar1;
   stepThroughInitialConversationChar1();
}
function launchInitialConversationChar2()
{
   cleanInitialConversation();
   char1.sayFunction = char2.sayFunction = stepThroughInitialConversationChar2;
   stepThroughInitialConversationChar2();
}
function stepThroughInitialConversationChar1()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         if(char._xscale < 0)
         {
            char._xscale = char.charScale;
         }
         _root.manualSay(char1,"Aye, I\'ve seen Nessie,\nwhen I was a wee one. I\'ll\nnever forget such a sight!");
         break;
      case 2:
         char._xscale = - char.charScale;
         _root.manualSay(char2,"Seen Nessie – ha! A psychiatrist,\nthat\'s what you need to see.");
         break;
      case 3:
         endInitialConversation();
      default:
         return;
   }
}
function stepThroughInitialConversationChar2()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         if(char._xscale > 0)
         {
            char._xscale = - char.charScale;
         }
         _root.manualSay(char2,"Sorry you came all this\nway. The Loch Ness Monster\nis nothing but a myth.");
         break;
      case 2:
         char._xscale = char.charScale;
         _root.manualSay(char1,"You wouldn\'t believe in\nNessie if she boxed your\nears with her flippers!");
         break;
      case 3:
         endInitialConversation();
      default:
         return;
   }
}
function endInitialConversation()
{
   delete char1.sayFunction;
   delete char2.sayFunction;
   _root.takeClick._visible = false;
}
function launchDartGameIntroOne()
{
   _root.takeClick._visible = true;
   if(char.avatar.checkEvent("cryptid_haveDart1"))
   {
      char3.sayFunction = launchFirstDartGame;
      _root.manualSay(char3,"You still want that ticket,\nright?  Then it\'s a rematch!");
   }
   else
   {
      char.sayFunction = char3.sayFunction = stepThroughDartGameIntroOne;
      conversationStepNumber = 0;
      stepThroughDartGameIntroOne();
   }
}
function stepThroughDartGameIntroOne()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         _root.manualSay(char,"What do you know about\nthe Loch Ness Monster?");
         break;
      case 2:
         _root.manualSay(char3,"I know loads about Nessie!\nPerhaps we can discuss it\no\'er a game of darts.");
         break;
      case 3:
         _root.manualSay(char,"I don\'t have time for\ndarts. I need to find a way onto\none of those boats outside.");
         break;
      case 4:
         _root.manualSay(char3,"Tell you what – beat me\nat darts, an\' I\'ll give\nyou a ticket for the rowboat.");
         break;
      case 5:
         endDartGameIntroOne();
      default:
         return;
   }
}
function endDartGameIntroOne()
{
   delete char.sayFunction;
   delete char3.sayFunction;
   char.avatar.completeEvent("cryptid_haveDart1");
   char.avatar.getItem(dartsNum);
   getFunction = launchFirstDartGame;
   _root.pickedItem = dartsNum;
   _root.popup("getcard.swf");
}
function launchFirstDartGame()
{
   delete getFunction;
   pauseCounter = 0;
   onEnterFrame = waitToLaunchDartGame;
}
function launchDartGameIntroTwo()
{
   _root.takeClick._visible = true;
   conversationStepNumber = 0;
   if(char.avatar.checkEvent("cryptid_lostDartGame2"))
   {
      char1.sayFunction = char2.sayFunction = stepThroughDartGameShortIntroTwo;
      stepThroughDartGameShortIntroTwo();
   }
   else
   {
      char.sayFunction = char1.sayFunction = char2.sayFunction = stepThroughDartGameIntroTwo;
      stepThroughDartGameIntroTwo();
   }
}
function stepThroughDartGameIntroTwo()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         if(char._xscale < 0)
         {
            char._xscale = char.charScale;
         }
         _root.manualSay(char,"You said you saw Nessie\nwhen you were younger.");
         break;
      case 2:
         _root.manualSay(char1,"When I was a lad,\nI saw the beastie as\nclear as I\'m looking at you.");
         break;
      case 3:
         _root.manualSay(char1,"I was scuba diving in the loch.");
         break;
      case 4:
         char._xscale = - char.charScale;
         _root.manualSay(char2,"Ha! You\'re just as daft\nas all those tourists.");
         break;
      case 5:
         char._xscale = char.charScale;
         _root.manualSay(char1,"It\'s true! I was\ndiving near Cherry Island.");
         break;
      case 6:
         char._xscale = - char.charScale;
         _root.manualSay(char2,"Prove it!");
         break;
      case 7:
         char._xscale = char.charScale;
         _root.manualSay(char1,"You\'re the one with\nthe submarine ticket.");
         break;
      case 8:
         char._xscale = - char.charScale;
         _root.manualSay(char,"Submarine ticket!\nCan I have it?");
         break;
      case 9:
         if(1 == char.avatar.gender)
         {
            _root.manualSay(char2,"You\'ll have to earn\nit, laddie.");
         }
         else
         {
            _root.manualSay(char2,"You\'ll have to earn\nit, lassie.");
         }
         break;
      case 10:
         _root.manualSay(char2,"Beat me at a game of\ndarts and the submarine\nticket is yours!");
         break;
      case 11:
         break;
      default:
         return;
   }
   launchSecondDartGame();
}
function stepThroughDartGameShortIntroTwo()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         if(char._xscale > 0)
         {
            char._xscale = - char.charScale;
         }
         _root.manualSay(char2,"Can you beat me at a\ngame of darts this time?");
         break;
      case 2:
         char._xscale = char.charScale;
         _root.manualSay(char1,"I think you can!");
         break;
      case 3:
         char._xscale = - char.charScale;
         _root.manualSay(char2,"Let\'s see if you can\nwin and earn yourself a ticket.");
         break;
      case 4:
         launchSecondDartGame();
      default:
         return;
   }
}
function launchSecondDartGame()
{
   delete char.sayFunction;
   delete char1.sayFunction;
   delete char2.sayFunction;
   wait = 0;
   onEnterFrame = waitToLaunchDartGame;
}
function usePhoto()
{
   if(char.avatar.checkEvent("cryptid_usedPhoto3"))
   {
      _root.manualSay(char,"I\'ve already proved that\nthis is a photo of Nessie!");
   }
   else if(char.avatar.checkEvent("cryptid_haveLochPhoto2") && !char.avatar.checkEvent("cryptid_haveDart3"))
   {
      char2.interaction = "none";
      char2.targetFunction = launchSubPhotoConversation;
      char2.onPress();
   }
   else if(char.avatar.checkEvent("cryptid_haveLochPhoto2") && char.avatar.checkEvent("cryptid_haveDart3") && !char.avatar.checkEvent("cryptid_haveLochPhoto3"))
   {
      _root.manualSay(char,"I can\'t believe this\npicture of Nessie is a prop!");
   }
   else if(char.avatar.checkEvent("cryptid_usedPhoto1") && !char.avatar.checkEvent("cryptid_haveLochPhoto2"))
   {
      _root.manualSay(char,"I can\'t believe this\npicture of Nessie is just a\nbunch of tires!");
   }
   else
   {
      _root.manualSay(char,"I should take this photo back\nto the lab for verification.");
   }
}
function launchSubPhotoConversation()
{
   delete char2.targetFunction;
   _root.takeClick._visible = true;
   char.sayFunction = char2.sayFunction = stepThroughSubPhotoConversation;
   conversationStepNumber = 0;
   stepThroughSubPhotoConversation();
}
function stepThroughSubPhotoConversation()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         _root.manualSay(char,"I\'ve got a photo of Nessie,\nexactly where your friend\nsays he spotted it.");
         break;
      case 2:
         _root.manualSay(char2,"Ha! I knew his story was\nbunk. Take a look at that\nnewspaper clipping on the wall.");
         break;
      case 3:
         breakSubPhotoConversation();
      default:
         return;
   }
}
function breakSubPhotoConversation()
{
   delete char2.targetFunction;
   char2.interaction = "phrase";
   char2.talkyText = "Take a look at that\nnewspaper clipping on the wall.";
   closeButtonSavedOnRelease = _root.popupClose.btnClose.onRelease;
   _root.popupClose.btnClose.onRelease = exitNewspaperArticle;
   bulletinBoard._visible = true;
   _root.takeClick._visible = false;
}
function exitNewspaperArticle()
{
   closeButtonSavedOnRelease();
   _root.popupClose.btnClose.onRelease = closeButtonSavedOnRelease;
   wrapUpSubPhotoConversation();
}
function wrapUpSubPhotoConversation()
{
   _root.takeClick._visible = true;
   char2.interaction = "none";
   char2.targetFunction = sendPeregrineFeatheredDarts;
   char2.onPress();
}
function sendPeregrineFeatheredDarts()
{
   delete char2.targetFunction;
   char2.sayFunction = getPeregrineFeatheredDarts;
   if(1 == char.avatar.gender)
   {
      _root.manualSay(char2,"Thanks for the laugh, lad.\nNo hard feelings. Here, take\nthese darts as a souvenir.");
   }
   else
   {
      _root.manualSay(char2,"Thanks for the laugh, lass.\nNo hard feelings. Here, take\nthese darts as a souvenir.");
   }
}
function getPeregrineFeatheredDarts()
{
   delete char2.sayFunction;
   char.avatar.completeEvent("cryptid_haveDart3");
   getFunction = endSubPhotoConversation;
   _root.pickedItem = dartsNum;
   _root.popup("getcard.swf");
}
function endSubPhotoConversation()
{
   delete getFunction;
   setNextToFinalTextChar2();
   char4.talkyText = "Sounds like your dive\nwas sub-standard.";
   _root.takeClick._visible = false;
   allowDartGameIntroThree();
}
function allowDartGameIntroThree()
{
   placeChar3OnRight();
   char3._visible = true;
   onEnterFrame = checkPlayerPosition;
}
function checkPlayerPosition()
{
   if(char._x > 1425)
   {
      delete onEnterFrame;
      _root.takeClick._visible = true;
      char3.onPress();
   }
}
function launchDartGameIntroThree()
{
   delete onEnterFrame;
   _root.takeClick._visible = true;
   if(char.avatar.checkEvent("cryptid_lostDartGame3"))
   {
      char3.sayFunction = launchThirdDartGame;
      _root.manualSay(char3,"Another round?  But you can\'t\ndefeat me! I guess you really want\nto find Nessie. Let\'s play!");
   }
   else
   {
      char.sayFunction = char3.sayFunction = stepThroughDartGameIntroThree;
      conversationStepNumber = 0;
      stepThroughDartGameIntroThree();
   }
}
function stepThroughDartGameIntroThree()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         _root.manualSay(char3,"Hold it right there.\nI want a rematch!");
         break;
      case 2:
         _root.manualSay(char,"No thanks.");
         break;
      case 3:
         _root.manualSay(char3,"I\'ll make it worth your while.\n");
         break;
      case 4:
         _root.manualSay(char3,"If you beat me again,\nI\'ll give you something that will\nhelp you find Nessie – guaranteed!");
         break;
      case 5:
         _root.manualSay(char,"You\'re on.");
         break;
      case 6:
         launchThirdDartGame();
      default:
         return;
   }
}
function launchThirdDartGame()
{
   delete char.sayFunction;
   delete char3.sayFunction;
   wait = 0;
   onEnterFrame = waitToLaunchDartGame;
}
function launchDartGameIntroFinal()
{
   _root.takeClick._visible = true;
   char3.sayFunction = launchFinalDartGame;
   _root.manualSay(char3,"No more trinkets or\ntoys – now, we play\nfor pride!");
}
function launchFinalDartGame()
{
   delete char3.sayFunction;
   wait = 0;
   onEnterFrame = waitToLaunchDartGame;
}
function waitToLaunchDartGame()
{
   pauseCounter++;
   if(pauseCounter >= BRIEF_PAUSE)
   {
      delete onEnterFrame;
      launchDartGame();
   }
}
function launchDartGame()
{
   closeButtonSavedOnRelease = _root.popupClose.btnClose.onRelease;
   _root.popupClose.btnClose.onRelease = abortDartGame;
   closeButtonSavedOnRollOut = _root.popupClose.btnClose.onRollOut;
   closeButtonSavedOnRollOver = _root.popupClose.btnClose.onRollOver;
   if(char.avatar.checkEvent("cryptid_haveDart3"))
   {
      _root.dartGameLevel = 3;
   }
   else if(char.avatar.checkEvent("cryptid_haveDart2"))
   {
      _root.dartGameLevel = 2;
   }
   else
   {
      _root.dartGameLevel = 1;
   }
   _root.popup("Cryptid/DartGame.swf",true,true);
   _root.takeClick._visible = false;
}
function dartGameWon()
{
   _root.takeClick._visible = true;
   closeButtonSavedOnRelease();
   _root.popupClose.btnClose.onRelease = closeButtonSavedOnRelease;
   _root.popupClose.btnClose.onRollOut = closeButtonSavedOnRollOut;
   _root.popupClose.btnClose.onRollOver = closeButtonSavedOnRollOver;
   onEnterFrame = waitToProcessDartGameWon;
}
function waitToProcessDartGameWon()
{
   pauseCounter++;
   if(pauseCounter >= BRIEF_PAUSE)
   {
      delete onEnterFrame;
      processDartGameWon();
   }
}
function processDartGameWon()
{
   switch(_root.dartGameLevel)
   {
      case 1:
         char3.action("angry");
         char3.avatar.mouthFrame = "angry";
         getOspreyFeatheredDarts();
         break;
      case 2:
         char2.sayFunction = getSubTicket;
         _root.manualSay(char2,"Enjoy yourself, but you\'re\nwasting your time. There\'s\nnaught out there but minnows.");
         break;
      case 3:
         if(dartGameRequired)
         {
            launchDartGameClosingThree();
         }
         else
         {
            char3.sayFunction = dartGameFinalConcluded;
            _root.manualSay(char3,"You got lucky\nonce again!");
         }
      default:
         return;
   }
}
function dartGameLost()
{
   _root.takeClick._visible = true;
   closeButtonSavedOnRelease();
   _root.popupClose.btnClose.onRelease = closeButtonSavedOnRelease;
   _root.popupClose.btnClose.onRollOut = closeButtonSavedOnRollOut;
   _root.popupClose.btnClose.onRollOver = closeButtonSavedOnRollOver;
   onEnterFrame = waitToProcessDartGameLost;
}
function waitToProcessDartGameLost()
{
   pauseCounter++;
   if(pauseCounter >= BRIEF_PAUSE)
   {
      delete onEnterFrame;
      processDartGameLost();
   }
}
function processDartGameLost()
{
   switch(_root.dartGameLevel)
   {
      case 1:
         char3.sayFunction = dartGameOneLostConcluded;
         _root.manualSay(char3,"Looks like I keep me ticket\nfor now. If you can stand to lose\nagain, I\'ll give you a rematch.");
         break;
      case 2:
         char2.sayFunction = dartGameTwoLostConcluded;
         _root.manualSay(char2,"You\'ll have to do\nbetter than that if you\nwant this submarine ticket!");
         break;
      case 3:
         if(dartGameRequired)
         {
            char3.sayFunction = dartGameThreeLostConcluded;
            _root.manualSay(char3,"I knew I was the best!\nYou can challenge me\nagain if you dare.");
         }
         else
         {
            char3.sayFunction = dartGameFinalConcluded;
            _root.manualSay(char3,"I win!\nI\'m the best!");
         }
      default:
         return;
   }
}
function abortDartGame()
{
   closeButtonSavedOnRelease();
   _root.popupClose.btnClose.onRelease = closeButtonSavedOnRelease;
   onEnterFrame = waitToProcessDartGameAborted;
}
function waitToProcessDartGameAborted()
{
   pauseCounter++;
   if(pauseCounter >= BRIEF_PAUSE)
   {
      delete onEnterFrame;
      processDartGameAborted();
   }
}
function processDartGameAborted()
{
   switch(_root.dartGameLevel)
   {
      case 1:
         char3.sayFunction = dartGameOneLostConcluded;
         _root.manualSay(char3,"Giving up?  Then I guess I keep\nthat ticket. If you can stand to lose\nagain, I\'ll give you a rematch.");
         break;
      case 2:
         char2.sayFunction = dartGameTwoLostConcluded;
         _root.manualSay(char2,"I won\'t give you this submarine\nticket unless you win! Come back\nwhen you want to play again.");
         break;
      case 3:
         char3.sayFunction = dartGameThreeLostConcluded;
         _root.manualSay(char3,"What\'s wrong? Not so lucky this\ntime? I suppose you can challenge me\nagain if you dare.");
      default:
         return;
   }
}
function getOspreyFeatheredDarts()
{
   char.avatar.completeEvent("cryptid_haveDart2");
   getFunction = sendRowboatTicket;
   _root.pickedItem = dartsNum;
   _root.popup("getcard.swf");
}
function sendRowboatTicket()
{
   delete getFunction;
   char3.sayFunction = getRowboatTicket;
   _root.manualSay(char3,"Bah! It\'s these no-good darts.\nThey couldn\'t hit the side\nof a barn from ten centimeters.");
}
function getRowboatTicket()
{
   char.avatar.getItem(rowboatNum);
   _root.pickedItem = rowboatNum;
   getFunction = dartGameOneWonConcluded;
   _root.popup("getcard.swf");
}
function dartGameOneWonConcluded()
{
   delete getFunction;
   delete char3.sayFunction;
   delete char3.targetFunction;
   char3.targetX = CHAR3_OFFSCREEN_X_POSITION;
   onEnterFrame = runOffChar3FirstTime;
}
function runOffChar3FirstTime()
{
   if(char3._x >= char._x + 600)
   {
      delete onEnterFrame;
      char3._visible = false;
      _root.takeClick._visible = false;
   }
}
function dartGameOneLostConcluded()
{
   delete char3.sayFunction;
   _root.takeClick._visible = false;
}
function getSubTicket()
{
   delete char2.sayFunction;
   char.avatar.getItem(submarineNum);
   _root.pickedItem = submarineNum;
   getFunction = dartGameTwoWonConcluded;
   _root.popup("getcard.swf");
}
function dartGameTwoWonConcluded()
{
   delete getFunction;
   delete char1.targetFunction;
   delete char2.targetFunction;
   char1.interaction = "phrase";
   char1.talkyText = "I hope you can find\nNessie. Good luck!";
   char2.interaction = "phrase";
   char2.talkyText = "Enjoy yourself, but you\'re\nwasting your time. There\'s\nnaught out there but minnows.";
   _root.takeClick._visible = false;
}
function dartGameTwoLostConcluded()
{
   delete char2.sayFunction;
   char.avatar.completeEvent("cryptid_lostDartGame2");
   _root.takeClick._visible = false;
}
function launchDartGameClosingThree()
{
   _root.takeClick._visible = true;
   char4.Static = true;
   if(char4._xscale > 0)
   {
      char4._xscale = - char.charScale;
   }
   char.sayFunction = char3.sayFunction = char4.sayFunction = stepThroughDartGameClosingThree;
   conversationStepNumber = 0;
   stepThroughDartGameClosingThree();
}
function stepThroughDartGameClosingThree()
{
   conversationStepNumber++;
   switch(conversationStepNumber)
   {
      case 1:
         _root.manualSay(char3,"I cannae believe it.\nYou\'ve won!");
         break;
      case 2:
         _root.manualSay(char,"Well? Where\'s my prize?");
         break;
      case 3:
         if(1 == char.avatar.gender)
         {
            _root.manualSay(char3,"Nay, you must have cheated.\nDidn\'t he cheat, barman?");
         }
         else
         {
            _root.manualSay(char3,"Nay, you must have cheated.\nDidn\'t she cheat, barman?");
         }
         break;
      case 4:
         panChar = char4;
         _root.manualSay(char4,"\'twas an honest game.");
         break;
      case 5:
         panChar = char;
         char3.action("angry");
         char3.avatar.mouthFrame = "angry";
         _root.manualSay(char3,"Liars, the lot of you!");
         break;
      case 6:
         char3.targetX = CHAR3_FINAL_X_POSITION;
         char3.action("angry");
         onEnterFrame = runOffChar3SecondTime;
         break;
      case 7:
         if(char._xscale < 0)
         {
            char._xscale = char.charScale;
         }
         panChar = char4;
         if(1 == char.avatar.gender)
         {
            _root.manualSay(char4,"Lad, you deserve a fair\nreward. Here, take this\npennywhistle.");
         }
         else
         {
            _root.manualSay(char4,"Lass, you deserve a fair\nreward. Here, take this\npennywhistle.");
         }
         break;
      case 8:
         _root.manualSay(char4,"Me auld pop says that\nif you blow it, then\nNessie will appear.");
         break;
      case 8:
         _root.manualSay(char4,"Maybe you should try\nthat \'round Cherry Island.");
         break;
      case 9:
         getWhistle();
      default:
         return;
   }
}
function runOffChar3SecondTime()
{
   if(char3._x <= char._x - 500)
   {
      delete onEnterFrame;
      stepThroughDartGameClosingThree();
   }
}
function getWhistle()
{
   char.avatar.getItem(whistleNum);
   _root.pickedItem = whistleNum;
   getFunction = dartGameThreeWonConcluded;
   _root.popup("getcard.swf");
}
function dartGameThreeWonConcluded()
{
   delete char.sayFunction;
   delete char3.sayFunction;
   delete char3.targetFunction;
   delete char4.sayFunction;
   delete getFunction;
   char4.Static = false;
   char4.talkyText = "Make sure to row far\nenough out that Nessie\ncan hear your whistle.";
   dartGameRequired = false;
   char3._x = CHAR3_FINAL_X_POSITION;
   char3.targetFunction = launchDartGameIntroFinal;
   setFinalTextChar2();
   panChar = char;
   _root.takeClick._visible = false;
}
function dartGameThreeLostConcluded()
{
   delete char3.sayFunction;
   char.avatar.completeEvent("cryptid_lostDartGame3");
   _root.takeClick._visible = false;
}
function dartGameFinalConcluded()
{
   delete char3.sayFunction;
   _root.takeClick._visible = false;
}
baseGround = 560;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 368;
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
var conversationStepNumber;
var pauseCounter;
var dartGameRequired = true;
var BRIEF_PAUSE = 10;
var CHAR3_OFFSCREEN_X_POSITION = 1713;
var CHAR3_FINAL_X_POSITION = 225;
var closeButtonSavedOnRelease;
var closeButtonSavedOnRollOver;
var closeButtonSavedOnRollOut;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
