function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "casual", 22, 1, 1, "MTHreferee", "MTHreferee", "MTHreferee", 1, "sumoFan", 1, "MTHreferee");
   char1.avatar.itemFrame = "sumoFan";
   char1.avatar.nextFrame();
   char2.createBackPlayer();
   char2.avatar.eyesFrame = "squint";
   char2.avatar.setParts();
   char2.avatar.meanEyes();
   char3.createNPC(0, 0, 0, 0, "random", Math.round(Math.random()), "both");
   char3.avatar.itemFrame = 1;
   char3.avatar.eyesFrame = "squint";
   char3.avatar.setParts();
   char3.avatar.meanEyes();
   char4.createNPC(0, 0, 0, 0, "random");
   look = char3.avatar.getLook();
   char4.avatar.setLook(look.split(","));
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 0, null, 16639670, 0, "open", "sponsorTSBRjess", 1, 1, "MTHtownie02", "MTHtownie02", "MTHtownie02", 1, 1, 1, "MTHtownie02");
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 0, "casual", "eatSalad", 1, 1, "MTHreferee", "MTHtownie01", "MTHtownie01", 1, 1, 1, "MTHtownie01");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "open", "hercules", 1, "MTHfishmonger", 1, "MTHfisherman", "MTHfisherman", 1, 1, "MTHfishmonger", 1);
   char7.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setLevel();
   setBanner();
   setMembershipBtn();
   char.makeSumo();
   char4.makeSumo();
   matchTarget.targetFunction = function()
   {
      _root.hideSay(char1);
      char._xscale = -char.charScale;
      _root.popup("Japan/matchInstructions.swf", true, false, true);
   };
   char4.interaction = "phrase";
   char4.targetFunction = function()
   {
      this.talkyText = opponentTalkyText[Math.floor(Math.random() * opponentTalkyText.length)];
   };
   char5.interaction = "phrase";
   char5.talkyText = "Good luck on your\nmatch today, " + playerRank + "!";
   char5.avatar.body.pants.questOnly = true;
   char6.interaction = "phrase";
   char6.talkyText = "Sumo wrestling matches\nare great for business!";
   char6.avatar.body.pants.questOnly = true;
   char7.interaction = "phrase";
   char7.talkyText = "Check out this cool item\nfrom the Poptropica Store!";
   createEmptyMovieClip("char4Check", getNextHighestDepth());
   char4Check.onEnterFrame = function()
   {
      if(!char4.engaged && Math.random() * 120 < 1)
      {
         if(Math.random() < 0.5)
         {
            char4.action("stomp");
         }
         else
         {
            char4.action("laugh");
         }
      }
   };
   setRefDialogue();
}
function init2()
{
}
function setRefDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "Ready?";
   char1.q2 = "Let's go!";
   char1.a2 = "Take your positions!";
   char1.q3 = "No, not yet.";
   char1.a3 = "Your opponent is\ngrowing impatient.";
   char1.askFunction2 = function()
   {
      delete char4Check.onEnterFrame;
      _root.takeClick._visible = true;
      panChar = panMatch;
      char.clickClipTarget(matchTarget);
   };
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      this.interaction = "chat";
      char1.onPress();
   };
   if(wins >= 9)
   {
      if(_root.isActiveMember())
      {
         delete char1.targetFunction;
      }
      else
      {
         delete char1.sayFunction;
         char1.interaction = "phrase";
         char1.talkyText = "Sorry, but only Poptropica members\ncan progress to the next three\nsumo ranks and rewards!";
         char1.targetFunction = setRefDialogue;
      }
   }
}
function setLevel()
{
   if(char.avatar.FunBrain_so.data[gameName + "Wins"] == undefined)
   {
      char.avatar.FunBrain_so.data[gameName + "Wins"] = 0;
   }
   if(char.avatar.FunBrain_so.data[gameName + "Losses"] == undefined)
   {
      char.avatar.FunBrain_so.data[gameName + "Losses"] = 0;
   }
   wins = Number(char.avatar.FunBrain_so.data[gameName + "Wins"]);
   losses = Number(char.avatar.FunBrain_so.data[gameName + "Losses"]);
   if(wins < 5)
   {
      playerRank = ranks[0];
      opponentRank = ranks[1];
   }
   else if(wins < 10)
   {
      playerRank = ranks[1];
      opponentRank = ranks[2];
   }
   else if(wins < 15)
   {
      playerRank = ranks[2];
      opponentRank = ranks[3];
   }
   else if(wins < 20)
   {
      playerRank = ranks[3];
      opponentRank = ranks[4];
   }
   else if(wins >= 20)
   {
      playerRank = ranks[4];
      opponentRank = ranks[4];
   }
   opponentStartTime = 20 - wins / 2.5;
   if(opponentStartTime < 5)
   {
      opponentStartTime = 5;
   }
}
function setBanner()
{
   bgVector.fldName1.text = char.avatar.loadName();
   bgVector.fldName2.text = opponentName;
   bgVector.fldRank1.text = "rank: " + playerRank + "\nrecord: " + wins + "-" + losses;
   opponentWins = wins + 5;
   opponentLosses = wins + Math.round(Math.random() * 10);
   bgVector.fldRank2.text = "rank: " + opponentRank + "\nrecord: " + opponentWins + "-" + opponentLosses;
   for(i = 2; i <= 3; i++)
   {
      curChar = this["char" + i];
      curChar.filters = savedFilters;
      curChar.blendMode = "multiply";
      for(var _loc3_ in curChar.avatar)
      {
         curPart = curChar.avatar[_loc3_];
         if(curPart._name != "head" && curPart._name != "hair")
         {
            curPart._visible = false;
         }
      }
      curChar.avatar.head.eyes.pupils.gotoAndStop(2);
      curChar.avatar.head._rotation = curChar.avatar.hair._rotation = -7;
   }
   onEnterFrame = function()
   {
      _root.makeBackground();
      delete onEnterFrame;
   };
}
function startMatch()
{
   char.avatar.gotoAndPlay("standNinja");
   char.animationFrameSuffix = "Ninja";
   char4.avatar.gotoAndPlay("standNinja");
   char4.animationFrameSuffix = "Ninja";
   char1.avatar.gotoAndPlay("standNinja");
   char1.animationFrameSuffix = "Ninja";
   delete char.onEnterFrame;
   delete char4.onEnterFrame;
   char.avatar.meanEyes();
   char4.avatar.meanEyes();
   _root.takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   _root.manualSay(char1, "Get ready.");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Get set.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         beginWait();
      };
   };
}
function beginWait()
{
   _root.takeClick.onPress = userClick;
   onEnterFrame = function()
   {
      if(Math.random() * 31 * 4 < 1)
      {
         _root.manualSay(char1, "Begin!");
         char1.avatar.gotoAndPlay("blockNinja");
         canClick = true;
         onEnterFrame = function()
         {
            playerStartTime++;
            if(playerStartTime > opponentStartTime)
            {
               _root.takeClick.onPress();
            }
         };
      }
   };
}
function userClick()
{
   delete this.onPress;
   this.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   _root.pointer.gotoAndStop("loading");
   delete onEnterFrame;
   if(canClick)
   {
      startRunning();
   }
   else
   {
      _root.manualSay(char1, "False start!\nYou lose!");
      char.avatar.gotoAndPlay("cry");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         lostMatch = true;
         _root.saveHighscore(gameName, null, null, true, null);
         _root.popup("Japan/matchInstructions.swf", true, false, true);
      };
   }
}
function startRunning()
{
   char.avatar.gotoAndPlay("runNinja");
   char4.avatar.gotoAndPlay("runNinja");
   if(playerStartTime <= opponentStartTime)
   {
      char.speed = 10;
      char4.speed = -6;
   }
   else
   {
      char.speed = 6;
      char4.speed = -10;
   }
   shakeMag = 0;
   shakeT = 0;
   createEmptyMovieClip("shakeClip", getNextHighestDepth());
   shakeClip.onEnterFrame = function()
   {
      shakeT += 1.5707963267948966;
      shakeMag *= 0.8;
      _y = shakeMag * Math.sin(shakeT);
   };
   onEnterFrame = function()
   {
      char._x += char.speed;
      char4._x += char4.speed;
      if(!collided && Math.abs(char._x - char4._x) < 60)
      {
         collided = true;
         char.speed = char4.speed = char.speed + char4.speed;
         char.avatar.gotoAndPlay("push");
         char4.avatar.gotoAndPlay("push");
         shakeMag = 8;
         if(char.speed > 0)
         {
            panChar = char;
         }
         else
         {
            panChar = char4;
         }
      }
      if(char._x < arenaPlatform._x - arenaPlatform._width / 2)
      {
         loseMatch();
      }
      else if(char4._x > arenaPlatform._x + arenaPlatform._width / 2)
      {
         winMatch();
      }
   };
}
function loseMatch()
{
   lostMatch = true;
   _root.saveHighscore(gameName, null, null, true, null);
   char4.avatar.resetFace();
   char4.avatar.gotoAndPlay("score");
   char.avatar.gotoAndPlay("hurt");
   char.speed = -10;
   char.vSpeed = -5;
   char.turn = 5;
   char.onEnterFrame = fallDown;
   delete onEnterFrame;
}
function winMatch()
{
   wonMatch = true;
   _root.saveHighscore(gameName, null, true, null, null);
   char.avatar.resetFace();
   char.avatar.gotoAndPlay("score");
   char4.avatar.gotoAndPlay("hurt");
   char4.speed = 10;
   char4.vSpeed = -5;
   char4.turn = 5;
   char4.onEnterFrame = fallDown;
   delete onEnterFrame;
}
function fallDown()
{
   this.vSpeed += gravity;
   this._x += this.speed;
   this._y += this.vSpeed;
   this.avatar._rotation += this.turn;
   if(this._y >= baseGround + 30)
   {
      this._y = baseGround + 30;
      this.avatar.gotoAndPlay("hurt");
      shakeMag = 8;
      endWait = 0;
      this.onEnterFrame = function()
      {
         endWait++;
         if(endWait > 10)
         {
            delete this.onEnterFrame;
            _root.popup("Japan/matchInstructions.swf", true, false, true);
         }
      };
   }
}
function waitToBitmapCard()
{
   bgVector.anchorCard.wait = 0;
   bgVector.anchorCard.onEnterFrame = function()
   {
      if(this.card.outfit.model.loadingFinished && !this.card.waitForBitmap)
      {
         this.wait++;
         if(this.wait > 1)
         {
            delete this.onEnterFrame;
            _root.makeBackground();
         }
      }
   };
}
function changePauseGame()
{
   savedPauseGame = _root.pauseGame;
   _root.pauseGame = function()
   {
      savedPauseGame();
      _root.cameraPaused._visible = false;
      _root.camera._visible = true;
   };
}
function loadYouTubeVideo()
{
   videoHolder.loadMovie("http://www.youtube.com/apiplayer");
   createEmptyMovieClip("videoWait", getNextHighestDepth());
   videoWait.onEnterFrame = function()
   {
      if(videoHolder.isPlayerLoaded())
      {
         delete this.onEnterFrame;
         videoHolder.cueVideoByUrl("-s5B6HNlHLg");
         videoHolder.setSize(320, 240);
         videoHolder.addEventListener("onStateChange", onPlayerStateChange);
      }
   };
   videoHit.isPaused = true;
   videoHit.onRollOver = _root.useArrow;
   videoHit.onRelease = function()
   {
      if(!this.hasStarted)
      {
         this.hasStarted = true;
         _root.trackCampaign(gCampaignName, "VideoClicked");
      }
      if(this.isPaused)
      {
         videoHolder.playVideo();
      }
      else
      {
         videoHolder.pauseVideo();
      }
      this.isPaused = !this.isPaused;
      this.gotoAndStop(this.isPaused + 1);
   };
   btnMembership.onRollOver = btnReplay.onRollOver = _root.useArrow;
   btnMembership.onRelease = function()
   {
      _root.trackCampaign(gCampaignName, "ClickToSponsor", "MemberLink");
      learnMore();
   };
   btnReplay.onRelease = function()
   {
      videoHit._visible = true;
      videoHolder._visible = true;
      videoHolder.seekTo(0);
      videoHolder.playVideo();
      _root.trackCampaign(gCampaignName, "VideoReplayed");
   };
}
function onPlayerStateChange(newState)
{
   if(newState == 0)
   {
      _root.trackCampaign(gCampaignName, "VideoComplete");
      videoHolder.onEnterFrame = function()
      {
         this._alpha -= 5;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            videoHit._visible = false;
            videoHit.isPaused = false;
            videoHit.gotoAndStop(1);
            this.stopVideo();
            this._visible = false;
            this._alpha = 100;
         }
      };
   }
}
function learnMore()
{
   _root.trackCampaign(gCampaignName, "Get MemberShip Clicked");
   var _loc3_ = this.createEmptyMovieClip("send_mc", this.getNextHighestDepth());
   trace("learn more!" + _loc3_);
   _loc3_.login = _root.avatar.loadLogin();
   _loc3_.logged_in = _root.avatar.isRegistred() ? 1 : 0;
   _loc3_.getURL("http://www.poptropica.com/about/membership-tour.html", "_blank", "POST");
}
gCampaignName = "RedDragonPromo";
gClickURL = "island-tour/red-dragon-island.html";
baseGround = 1375;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Red Dragon Promo";
roomNo = 0;
opponentStartTime = 15;
playerStartTime = 0;
gameName = "Sumo";
ranks = ["juryo", "maegashira", "sanyaku", "ozeki", "yokozuna"];
opponentTalkyText = ["My opponents tremble when\nthey see me coming.", "Physical strength is\nnothing compared to\nthe will to win!", "I apologize for the beating\nI'm about to inflict.", "You can still walk away.\nThere's no shame in forfeiting.", "Don't make me angry.\nYou wouldn't like me\nwhen I'm angry.", "I respect all my opponents\nequally. I don't respect\nthem at all!", "We can be friends outside\nof the ring, but we are\nenemies within it.", "Ah, my next victim!", "I will be known far and wide.\nYou will be squashed flat.", "When push comes to shove,\nonly I will be left standing.", "My fighting technique\nis unstoppable!", "Not in the face,\nnot in the face!", "Just stepping into\nthe ring doesn't make\nyou a real sumo.", "Getting in the ring with\nme is the closest you'll\never come to greatness!", "When I'm through with you,\nyou'll wish you'd never heard\nof sumo wrestling!", "Don't worry, I'll be gentle.", "I've been wrestling since\nyou were in diapers.", "I've defeated bigger\nand meaner than you,\nlittle one.", "I'll give you an autograph,\nright after I've crushed you.", "You'll tell your grandchildren\nabout the day you lost to a\nwrestler as great as me.", "You're too late – the children's\ndivision already fought!", "You aren't a contender,\nyou're just a pretender.", "You're a bothersome fly.\nPrepare for the swatter!", "Winning isn't everything.\nIt's the only thing.", "I won't even break a\nsweat fighting you."];
var FirstName = ["Red", "Blue", "White", "Green", "Orange", "Invisible", "Spotted", "Fast", "Speedy", "Happy", "Sneaky", "Short", "Scary", "Shiny", "Muddy", "Slippery", "Cool", "Curious", "Sleepy", "Hungry", "Quick", "Speedy", "Jumpy", "Nervous", "Grumpy", "Big", "Young", "Noisy", "Brave", "Skinny", "Shifty", "Crazy", "Serious", "Angry", "Calm", "Creepy", "Bony", "Busy", "Happy", "Hyper", "Moody", "Silly", "Thirsty", "Purple", "Maroon", "Yellow", "Grey", "Golden", "Silver", "Striped", "Shaky", "Shy", "Quiet", "Beefy", "Giant", "Tiny", "Shoeless", "Bendy", "Sporty", "Barefoot", "Bronze", "Chilly", "Dangerous", "Fierce", "Fearless", "Friendly", "Funny", "Little", "Lone", "Loud", "Lucky", "Mad", "Magic", "Mighty", "Messy", "Perfect", "Small", "Smart", "Super", "Tall", "Tough", "Trusty", "Wild", "Prickly", "Squeezy", "Zippy", "Bashful", "Cheerful", "Clean", "Comical", "Cuddly", "Dizzy", "Friendly", "Gentle", "Greedy", "Icy", "Incredible", "Lazy", "Massive", "Neat", "Nice", "Popular", "Rough", "Shaggy", "Sticky", "Strange", "Zany"];
var LastName = ["Lizard", "Whale", "Penguin", "Hawk", "Shark", "Ghost", "Bird", "Eagle", "Bear", "Skunk", "Leopard", "Eel", "Wolf", "Hippo", "Hammer", "Octopus", "Sneeze", "Tooth", "Eye", "Fang", "Leaf", "Dragon", "Belly", "Bean", "Bee", "Spider", "Fish", "Foot", "Coyote", "Bird", "Pelican", "Tiger", "Lion", "Crumb", "Peanut", "Cheetah", "Speck", "Bite", "Ant", "Bug", "Feather", "Glove", "Boot", "Hero", "Onion", "Pear", "Grape", "Crown", "Sun", "Moon", "Star", "Starfish", "Raptor", "Claw", "Dragon", "Monster", "Club", "Rock", "Melon", "Thunder", "Lightning", "Cloud", "Sky", "Paw", "Mosquito", "Storm", "Tornado", "Clown", "Wing", "Shadow", "Noodle", "Typhoon", "Snowball", "Icicle", "Ice", "Catfish", "Ring", "Socks", "Toes", "Skull", "Bones", "Scorpion", "Beetle", "Tomato", "Carrot", "Sword", "Axe", "Crush", "Heart", "Brain", "Lobster", "Crab", "Cactus", "Horse", "Kid", "Seal", "Panda", "Seagull", "Dolphin", "Goose", "Turtle", "Fire", "Flame", "Owl", "Fox", "Boa", "Burger", "Sponge", "Bubbles", "Chicken", "Comet", "Fly", "Berry", "Plug", "Crush", "Shell", "Hamburger", "Knuckle", "Tummy", "Biker", "Drummer", "Flipper", "Flyer", "Gamer", "Hopper", "Joker", "Jumper", "Popper", "Rider", "Runner", "Singer", "Sinker", "Spinner", "Stomper", "Walker"];
opponentName = FirstName[random(FirstName.length)] + " " + LastName[random(LastName.length)];
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
char2 = bgVector.avatar1;
char3 = bgVector.avatar2;
savedFilters = char2.filters;
_root.loadSceneChars(7);
loader = new MovieClipLoader();
loader.onLoadInit = function(target_mc)
{
   target_mc._xscale = 38.5;
   target_mc._yscale = 38.5;
   waitToBitmapCard();
};
loader.loadClip("items/item3184.swf", bgVector.anchorCard);
storeBtn.onRollOver = _root.useArrow;
storeBtn.onRelease = function()
{
   _root.loadStore = true;
   _root.loadStoreCard = true;
   _root.loadStoreCardNum = 3184;
   _root.trackCampaign("RedDragonPromo", "StoreEvent", "VendorItemClicked", "Red Dragon Ninja");
   _root.popup("stats.swf", true);
};
System.security.allowDomain("youtube.com");
loadYouTubeVideo();
changePauseGame();
