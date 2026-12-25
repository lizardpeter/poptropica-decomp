function init()
{
   darkness.swapDepths(getNextHighestDepth());
   char3._visible = false;
   char4._visible = false;
   char5._visible = false;
   char6._visible = false;
   char7._visible = false;
   if(char.avatar.checkItem(1010))
   {
      setFinal();
   }
   else if(char.avatar.checkEvent("cf_beatBoss"))
   {
      setReveal();
   }
   else if(char.avatar.checkItem(CARD_NUM))
   {
      setPackage();
      numPaintings = 14;
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay2();
      numPaintings = 14;
   }
   else if(char.avatar.checkEvent("cf_turnedNight"))
   {
      setNight();
   }
   else if(char.avatar.checkItem(SUPPLYKEY_NUM))
   {
      setCompletedDialogue();
   }
   else if(char.avatar.checkEvent("cf_gotJob"))
   {
      setJobDialogue();
   }
   else if(char.avatar.checkEvent("cf_appliedForJob"))
   {
      setMissionDialogue();
      setMission();
   }
   else if(char.avatar.checkEvent("cf_givenMission"))
   {
      stopCharFromEntering();
      setMissionDialogue();
      setMission();
   }
   else
   {
      stopCharFromEntering();
      setInitialDialogue();
   }
   if(char.avatar.checkEvent("cf_gotJob"))
   {
      setPaintingInfo();
   }
}
function init2()
{
}
function stopCharFromEntering()
{
   onEnterFrame = function()
   {
      if(char._x < 1600 || char._x > 2200)
      {
         _root.takeClick._visible = true;
         char1.onPress();
      }
   };
   char1.targetFunction = function()
   {
      _root.takeClick._visible = false;
   };
}
function setInitialDialogue()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "What type of museum is this?";
   char1.a2 = "An art museum. We have\npaintings, statues, and\nother works of fine art.";
   char1.q3 = "Can I come in?";
   char1.a3 = "Sorry, we don\'t open\nfor a little while.";
}
function setMissionDialogue()
{
   char1.interaction = "chat";
   char1.q1 = "What type of museum is this?";
   char1.a1 = "An art museum. We have\npaintings, statues, and\nother works of fine art.";
   char1.q2 = "Can I come in?";
   char1.a2 = "Sorry, we don\'t open\nfor a little while.";
   char1.q3 = "I\'m interested in\napplying for the job.";
   char1.a3 = "OK, in that case, go and\nspeak with the Assistant Curator.";
   char1.askFunction3 = function()
   {
      delete this.askFunction3;
      char.avatar.completeEvent("cf_appliedForJob");
      delete onEnterFrame;
   };
   char2.interaction = "chat";
   char2.q1 = "I\'d like to see the\nCurator and apply\nfor the job opening.";
   char2.a1 = "Sorry, the Curator\nis out of town on\nimportant museum business.";
   char2.q2 = "How can I apply for\nthe job opening?";
   char2.a2 = "We\'re opening in 5 minutes\nand some joker moved\na bunch of paintings around!\nHelp me and the job is yours.";
   char2.q3 = "What can I do?";
   char2.a3 = "Four paintings have been placed\nin the wrong wings. Find them and\nreturn them to their correct spots!";
   char2.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char2,"Talk to me when\nyou\'re done.");
         if(!startedMission)
         {
            startMission();
         }
         _root.takeClick._visible = false;
      };
   };
}
function setJobDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "Good work with those paintings!";
   char2.interaction = "phrase";
   char2.talkyText = "Ready to begin your training?\nJust step into the\nForgery Detection Lab.";
}
function setCompletedDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "Been a long day pal.\nBetter get some rest.";
   char2._visible = false;
   exitClick.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   if(char.avatar.checkEvent("cf_gotPiece4"))
   {
      exitClick.targetFunction = function()
      {
         _root.takeClick._visible = true;
         char.avatar.FunBrain_so.data.cf_turningNight = true;
         char1.onPress();
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            char.exitRoom(exitClick);
         };
      };
   }
   else
   {
      exitClick.targetFunction = function()
      {
         _root.manualSay(char,"Perhaps I should check\nout that supply room\nbefore leaving.");
      };
   }
}
function setMission()
{
   bgVector.nextFrame();
   _root.makeBackground();
   highestDepth = p1.getDepth();
   i = 1;
   while(i <= 4)
   {
      p = this["p" + i];
      p._visible = true;
      if(p.getDepth() > highestDepth)
      {
         highestDepth = p.getDepth();
      }
      i++;
   }
}
function startMission()
{
   startedMission = true;
   char2.interaction = "phrase";
   char2.talkyText = "The paintings still aren\'t\nin the right places. Talk\nto me when they\'re fixed.";
   i = 1;
   while(i <= 12)
   {
      h = this["h" + i];
      h.num = i;
      h.onRollOver = _root.useArrow;
      h.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      h.targetFunction = function()
      {
         checkPaintingClick(this,this.num);
      };
      i++;
   }
   h2.p = p1;
   h6.p = p3;
   h8.p = p2;
   h12.p = p4;
   var _loc3_;
}
function checkPaintingClick(clip, num)
{
   if(num != 2 && num != 6 && num != 8 && num != 12)
   {
      _root.manualSay(char,"This one looks like it\'s\nin the right place.");
   }
   else
   {
      carriedP.tx = clip._x;
      carriedP.ty = clip._y - 110;
      carriedP.onEnterFrame = hang;
      clip.p.onEnterFrame = carry;
      tempP = carriedP;
      carriedP = clip.p;
      clip.p = tempP;
      carriedP.swapDepths(highestDepth);
      checkPaintings();
   }
}
function carry()
{
   this._x += (char._x - this._x) / 4;
   this._y += (char._y + 0.36 * char.avatar.head._y - this._y) / 4;
   this._rotation = (this._x - char._x) / 2;
}
function hang()
{
   this._x += (this.tx - this._x) / 4;
   this._y += (this.ty - this._y) / 4;
   this._rotation += (- this._rotation) / 4;
}
function checkPaintings()
{
   if(h2.p == p2 && h6.p == p1 && h8.p == p4 && h12.p == p3)
   {
      char.avatar.completeEvent("cf_gotJob");
      _root.manualSay(char,"I think I got it! Better talk\nto the assistant curator.");
      char2.talkyText = "Great job, you\'re hired!\nWhen you\'re ready to begin\nyour training, step into\nthe Forgery Detection Lab.";
      char1.interaction = "phrase";
      char1.talkyText = "Good work with those paintings!";
      i = 1;
      while(i <= 12)
      {
         h = this["h" + i];
         delete h.onRollOver;
         delete h.onRelease;
         i++;
      }
   }
}
function setPaintingInfo()
{
   h1.infoText = "\'\'Portrait of Picasso\'\'\nJuan Gris\n1912";
   h2.infoText = "\'\'Cassie Thinking About Cubism\'\'\nPhilip Absolon\n2008";
   h3.infoText = "\'\'Still Life with Fruit Dish and Mandolin\'\'\nJuan Gris\n2006";
   h4.infoText = "\'\'Girl with a Hoop\'\'\nPierre-Auguste Renoir\n1885";
   h5.infoText = "\'\'The Cliffs at Etretat\'\'\nClaude Monet\n1885";
   h6.infoText = "\'\'Sunrise\'\'\nClaude Monet\n1873";
   h7.infoText = "\'\'Artists Sketching in the White Mountains\'\'\nWinslow Homer\n1868";
   h8.infoText = "\'\'Bonjour, Monsieur Courbet\'\'\nGustave Courbet\n1854";
   h9.infoText = "\'\'The Salmon Fisher\'\'\nEilif Peterssen\n1889";
   h10.infoText = "\'\'Sokea Soittoniekka\'\'\nAlvar Cawén\n1922";
   h11.infoText = "\'\'Fighting Forms\'\'\nFranz Marc\n1914";
   h12.infoText = "\'\'The Violinist\'\'\nMarc Chagall\n1922";
   h13.infoText = "\'\'The Starry Night\'\'\nVincent Van Gogh\n1889";
   h14.infoText = "\'\'Bridge Over a Pond of Water Lilies\'\'\nClaude Monet\n1899";
   h15.infoText = "\'\'The Scream\'\'\nEdvard Munch\n1893";
   i = 1;
   while(i <= numPaintings)
   {
      ptg = this["h" + i];
      ptg.onRollOver = _root.useArrow;
      ptg.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      ptg.targetFunction = function()
      {
         _root.manualSay(char,this.infoText);
      };
      i++;
   }
}
function setNewPaintingInfo()
{
   n1.infoText = "\'\'Portrait of the Duke of Wellington\'\'\nFRANCISCO DE GOYA Y LUCIENTES\n1812";
   n2.infoText = "\'\'The Concert\'\'\nJohannes Vermeer\nc. 1664";
   n3.infoText = "\'\'Madonna of the Yarnwinder\'\'\nLeonardo da Vinci\n1501";
   n4.infoText = "\'\'T Jefferson\'\'\nCharles Willson Peale\n1791";
   n5.infoText = "\'\'The Duchess of Devonshire\'\'\nThomas Gainsborough";
   n6.infoText = "\'\'Chez Tortoni\'\'\nEdouard Manet\n1878-1880";
   n7.infoText = "\'\'The Storm on the Sea of Galilee\'\'\nRembrandt van Rijn\n1633";
   n8.infoText = "\'\'The Mona Lisa\'\'\nLeonardo da Vinci\n1503";
   n9.infoText = "\'\'Landscape with an Obelisk\'\'\nRembrandt\n1650";
   n10.infoText = "\'\'A Lady and Gentleman in Black\'\'\nRembrandt\n1633";
   i = 1;
   while(i <= 10)
   {
      ptg = this["n" + i];
      ptg.onRollOver = _root.useArrow;
      ptg.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      ptg.targetFunction = function()
      {
         _root.manualSay(char,this.infoText);
      };
      i++;
   }
   i = 1;
   while(i <= 12)
   {
      ptg = this["h" + i];
      ptg._visible = false;
      i++;
   }
}
function setNight()
{
   exitClick.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   exitClick.targetFunction = function()
   {
      _root.manualSay(char,"It\'s locked.");
   };
   char1._visible = false;
   char2._visible = false;
   char3.avatar.mouthFrame = 10;
   darkness._visible = true;
   screamHit.onRollOver = _root.useArrow;
   screamHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   screamHit.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char,"I\'ll hang above the painting,\nthen drop on the thief\nwhen they try to steal it!");
      char.sayFunction = function()
      {
         char.clickClipTarget(climbHit);
      };
   };
   climbHit.targetFunction = function()
   {
      char3._visible = true;
      char4._visible = true;
      char5._visible = true;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait == 40)
         {
            darkness.play();
         }
         if(wait == 100)
         {
            panChar = char3;
         }
         else if(wait == 110)
         {
            _root.manualSay(char3,"Freeze! You\'re under arrest!");
         }
         else if(wait == 200)
         {
            delete onEnterFrame;
            _root.popup("counter/news.swf",true);
         }
      };
   };
}
function closeNews()
{
   char.loadScene("PoliceStation",1682,395);
}
function setDay2()
{
   bgVector.gotoAndStop(3);
   _root.makeBackground();
   char1._visible = false;
   char2._visible = false;
   if(!char.avatar.checkItem(TIMECARD_NUM) && char._y > 700)
   {
      init2 = function()
      {
         _root.manualSay(char,"Hmmm. I wonder where the\nsecurity guard went.");
      };
   }
}
function setPackage()
{
   bgVector.gotoAndStop(3);
   _root.makeBackground();
   char1._visible = false;
   char2._x = char2.targetX = char1._x - 200;
   char2._y = char2.ground = char2.baseGround = char2.targetY = char1._y;
   char2._xscale = - char2.charScale;
   char2.interaction = "phrase";
   char2.talkyText = "Package for you.\nNo return address.";
   if(char.avatar.checkItem(PACKAGE_NUM))
   {
      char2._visible = false;
   }
   else
   {
      init2 = function()
      {
         _root.takeClick._visible = true;
         char2.onPress();
      };
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         char2.talkyText = "Van Gogh\'s Starry Night!?\nThat can\'t be the real thing!";
         _root.pickedItem = PACKAGE_NUM;
         char.avatar.getItem(PACKAGE_NUM);
         _root.popup("getcard.swf");
         _root.takeClick._visible = false;
      };
   }
}
function forceTalk(num)
{
   checkClip = createEmptyMovieClip("check" + num,getNextHighestDepth());
   checkClip.checkChar = this["char" + num];
   checkClip.onEnterFrame = function()
   {
      if(char._y < this.checkChar._y + 10 && Math.abs(this.checkChar._x - char._x) < 100)
      {
         delete this.onEnterFrame;
         char.trackingClip = false;
         this.checkChar.onPress();
      }
   };
}
function discoverFake()
{
   _root.takeClick._visible = true;
   _root.manualSay(char,"Wait... The Scream was\npainted in 1893. That\'s\nan airplane! Its a fake!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      getThunked();
   };
}
function getThunked()
{
   createEmptyMovieClip("blackness",getNextHighestDepth());
   blackness.lineStyle(0,0,0);
   blackness.beginFill(0);
   blackness.moveTo(char._x - 500,char._y - 500);
   blackness.lineTo(char._x + 500,char._y - 500);
   blackness.lineTo(char._x + 500,char._y + 500);
   blackness.lineTo(char._x - 500,char._y + 500);
   blackness.endFill();
   blackness._alpha = 0;
   blackness.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         delete this.onEnterFrame;
         _root.manualSay(char,"Hey! Who turned\nout the lights?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            showSounds();
         };
      }
   };
}
function showSounds()
{
   blackness.wait = 0;
   blackness.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 120)
      {
         delete this.onEnterFrame;
         char.loadScene("InterrogationRoom",580,510);
      }
      else if(this.wait == 40)
      {
         _root.showSound("pow",char._x - 20,char._y - 50,3);
      }
      else if(this.wait == 20)
      {
         _root.showSound("whack",char._x + 20,char._y - 70,3);
      }
      else if(this.wait == 10)
      {
         _root.showSound("thump",char._x,char._y - 30,3);
      }
   };
}
function setReveal()
{
   char1.interaction = "phrase";
   char1.talkyText = "The Curator wants to see\nyou in the right wing.";
   char2._x = char2.targetX = 2733;
   char2._y = char2.ground = char2.baseGround = char2.targetY = baseGround;
   char2.interaction = "phrase";
   char2.talkyText = "The head curator\nwould like to see you.\nRight this way.";
   char6._visible = true;
   char6.interaction = "phrase";
   char6.talkyText = "<font color=\'#777777\'>Merci</font>! <font color=\'#777777\'>Merci</font>! Thank you so\nmuch for all your help!";
   char6.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
      setFinal();
   };
   char6.sayFunction = function()
   {
      _root.manualSay(char6,"I want to show\nyou something.");
      char6.sayFunction = function()
      {
         _root.manualSay(char6,"The world\'s greatest art,\nthe true, authentic art...\nIt\'s here - behind these walls.");
         char6.sayFunction = function()
         {
            _root.manualSay(char6,"This museum is our\ntop-secret storage location.");
            char6.sayFunction = function()
            {
               delete this.sayFunction;
               char6.isChar = true;
               panChar = char6;
               char6.clickClipTarget(lever);
            };
         };
      };
   };
   setFinalCopChat();
}
function setFinalCopChat()
{
   char7.interaction = "chat";
   char7.q1 = "";
   char7.a1 = "";
   char7.q2 = "So are you\na cop or not?";
   char7.a2 = "Sort of. I work with the curators,\ntaking jobs where I must\nto secure the world\'s art.";
   char7.q3 = "Now that the Black Widow\nhas been caught, does that\nmean you can relax?";
   char7.a3 = "Sadly, no. There\'s always\nanother thief out there\nlooking to make a quick\nbuck by forging art.";
}
function setFinal()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for all your help.";
   char2._x = char2.targetX = 2733;
   char2._y = char2.ground = char2.baseGround = char2.targetY = baseGround;
   char2.interaction = "phrase";
   char2.talkyText = "You\'ve done us\na great service!";
   char6._visible = true;
   char6.interaction = "phrase";
   char6.talkyText = "<font color=\'#777777\'>Merci</font>! <font color=\'#777777\'>Merci</font>! Thank you so\nmuch for all your help!";
   setFinalCopChat();
   setLever();
}
function setLever()
{
   lever.onRollOver = _root.useArrow;
   lever.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   lever.targetFunction = function()
   {
      char6.isChar = false;
      delete this.onRelease;
      delete this.onRollOver;
      this.nextFrame();
      moveWall();
   };
}
function moveWall()
{
   _root.takeClick._visible = true;
   setNewPaintingInfo();
   frontWall._visible = true;
   bgVector.gotoAndStop(4);
   _root.makeBackground();
   dir = 1;
   sx = _X;
   frontWall.onEnterFrame = function()
   {
      _X = sx + dir;
      dir *= -1;
      this._y += 1.5;
      if(this._y > 930)
      {
         this._visible = false;
         _X = sx;
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait == 210)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               if(!char.avatar.checkItem(1010))
               {
                  char.avatar.getItem(1010);
                  _root.pickedItem = 1010;
                  _root.popup("congrats.swf");
               }
            }
            else if(this.wait == 160)
            {
               panChar = char;
               char6._xscale = char6.charScale;
            }
            else if(this.wait == 120)
            {
               panChar = h8;
            }
            else if(this.wait == 60)
            {
               panChar = h2;
            }
            else if(this.wait == 20)
            {
               panChar = h5;
            }
         };
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16572869,14713904,"open",14,"sideburns",1,"lawyer","securityGuard1","securityGuard1",1,1,"securityGuard1","securityGuard1");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0,0,0,0,"specific",1,null,9790261,2693906,"open",16,1,7,44,"curator2","curator2",1,1,1,1);
   char2.avatar.nextFrame();
   char3.createNPC(0,0,0,0,"specific",0,null,16506823,0,"squint","blackWidow","blackWidow1",1,"blackWidow1","blackWidow1","SS",1,1,1,1);
   char3.avatar.nextFrame();
   char4.createNPC(0,0,0,0,"specific",1,null,16506827,4796957,"open","shadyCop","shadyCop","frenchPol1",44,"frenchPol1","frenchPol1",1,1,1,"securityGuard1");
   char4.avatar.nextFrame();
   char5.createNPC(0,0,0,0,"specific",0,null,12025416,4796957,"open",18,1,"frenchPol2",44,"frenchPol1","frenchPol1",1,1,1,"securityGuard1");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char6.createNPC(0,0,0,0,"specific",0,null,16709858,13421772,"squint","curator","bangs1","curator","curator","curator","curator",1,1,1,1);
   char6.avatar.nextFrame();
   char7.createNPC(0,0,0,0,"specific",1,null,14267522,3416598,"open","shadyCop","shadyCop","shadyCop",1,"shadyCop","shadyCop",1,1,"shadyCop","shadyCop");
   char7.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 930;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Museum Fantastique Main Hall";
roomNo = 211;
hasItems = false;
frontWall._visible = false;
SUPPLYKEY_NUM = 137;
CARD_NUM = 139;
PACKAGE_NUM = 140;
WATCH_NUM = 141;
KEY_NUM = 136;
TIMECARD_NUM = 134;
numPaintings = 15;
darkness._visible = false;
i = 1;
while(i <= 4)
{
   this["p" + i]._visible = false;
   i++;
}
_root.makeBackground();
_root.loadSceneChars(7);
