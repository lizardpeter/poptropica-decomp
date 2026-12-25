function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16506827, 0, "casual", "MTHfanDancer", "MTHfanDancer", 1, "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16506827, 0, "casual", "MTHfanDancer", "MTHfanDancer", 1, "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16506827, 0, "casual", "MTHfanDancer", "MTHfanDancer", 1, "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", "MTHfanDancer", 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16639670, 0, "open", "mythBeach1", 1, 1, "MTHartist", "MTHartist", "MTHartist", 1, 1, 1, "MTHartist");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 2, "undefined", 16639670, 0, "open", "MTHbasho", 1, 1, "MTHtownie02", "MTHyWoman", "MTHyWoman", "MTHyWoman", 1, "MTHyWoman", 1);
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, "0x0x000000", "casual", "skullPirate3", 1, 1, "MTHtownie04", "MTHgardener02", "MTHgardener02", "MTHgardener02", "MTHbasket", "MTHgardener02", 1);
   char6.avatar.nextFrame();
   char6._xscale *= 1;
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 3355443, "casual", "fisherman", 1, "MTHdragPup02", "MTHgardener04", "MTHgardener03", "MTHfisherman", 1, 1, "MTHprisoner", 1);
   char7.avatar.nextFrame();
   char8.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHgardener01", 1, 1, "MTHreferee", "MTHgardener01", "MTHfisherman", 1, 1, 1, 1);
   char8.avatar.nextFrame();
   char1.onPress = char2.onPress = char3.onPress = function()
   {
      startDance();
   };
   _root.nextFrame();
}
function init()
{
   char1.interaction = "none";
   char2.interaction = "none";
   char3.interaction = "none";
   char4.interaction = "chat";
   char4.q1 = "What are you selling?";
   char4.a1 = "This is a traditional woodblock\nprint of my own design.";
   char4.q2 = "How does it work?";
   char4.a2 = "I trace an image on the\nwoodblock, then carve away\neverything but the outlines.\nThen I just ink and stamp it!";
   char4.q3 = "So you can reproduce the\nsame image over and over.";
   char4.a3 = "You got it! And that’s\nwhy I can charge such low,\nlow prices.";
   char6.interaction = "phrase";
   char7.interaction = "phrase";
   char8.interaction = "phrase";
   if(char.avatar.checkEvent("japan_talkedToBasho"))
   {
      char6.talkyText = "Is that crazy old poet\ntelling tall tales about\nBasho again?";
      char7.talkyText = "If Basho's been here,\nI haven't seen him.";
      char8.talkyText = "Basho this, Basho that.\nWhy doesn't anybody ever want\nto talk to me?";
   }
   else
   {
      char6.talkyText = "I’ve got to get to\nthe market!";
      char7.talkyText = "I don't have time\nfor idle talk!";
      char8.talkyText = "Don't bother me now.";
   }
   if(char.avatar.checkEvent("japan_caughtThief") && char.avatar.checkEvent("japan_fixedBridge") && char.avatar.checkEvent("japan_caughtKappa") && char.avatar.checkEvent("japan_trimmedBonsai"))
   {
      sumoEntrance._visible = true;
      sumoDoor.gotoAndStop(2);
      char5.interaction = "chat";
      char5.q1 = "What’s going on in here?";
      char5.a1 = "The sumo match is\nabout to begin!";
      char5.q2 = "Do I need a ticket\nto get in?";
      char5.a2 = "Admission’s free.\nWe make our money from\nthe gamblers!";
      char5.q3 = "Who’s the good bet today?";
      char5.a3 = "Always bet on the Yokozuna\n – especially when he’s angry.";
   }
   else
   {
      sumoEntrance._visible = false;
      sumoDoor.gotoAndStop(1);
      char5.interaction = "phrase";
      char5.talkyText = "Sorry, friend. The match\nwon’t start for a little while.";
   }
   if(char.avatar.checkEvent("japan_wonSumo"))
   {
      char5.interaction = "phrase";
      char5.talkyText = "That was an amazing match!\nI've never seen such agility!";
   }
}
function init2()
{
   pic1.onRelease = pic2.onRelease = pic3.onRelease = pic4.onRelease = pic5.onRelease = function()
   {
      zoomArea = this;
      _root.popup("Japan/zoomIn.swf", true);
   };
}
function startDance()
{
   delete char1.onEnterFrame;
   delete char2.onEnterFrame;
   delete char3.onEnterFrame;
   char1.action("duck");
   char2.action("duck");
   char3.action("duck");
   char1.movement = "duck";
   char2.movement = "duck";
   char3.movement = "duck";
   var dlay = 0;
   this.onEnterFrame = function()
   {
      dlay++;
      if(dlay > 10)
      {
         dlay = 0;
         char1.onEnterFrame = dance;
         this.onEnterFrame = function()
         {
            dlay++;
            if(dlay > 10)
            {
               dlay = 0;
               char2.onEnterFrame = dance;
               this.onEnterFrame = function()
               {
                  dlay++;
                  if(dlay > 10)
                  {
                     char3.onEnterFrame = dance;
                     delete this.onEnterFrame;
                  }
               };
            }
         };
      }
   };
}
function dance()
{
   if(this.movement == "duck")
   {
      this.movement = "proud";
      this.action("proud");
   }
   if(this.charState == null && this.movement != "duck")
   {
      switch(this.movement)
      {
         case "proud":
            this.movement = "wave";
            this.action("wave");
            break;
         case "wave":
            this._xscale *= -1;
            this.movement = "salute";
            this.action("salute");
            break;
         case "salute":
            this._xscale *= -1;
            this.movement = "sing";
            this.action("sing");
            break;
         case "sing":
            this._xscale *= -1;
            this.movement = "guitar";
            this.action("guitar");
            break;
         case "guitar":
            this._xscale *= -1;
            this.movement = "tossup";
            this.action("tossup");
            break;
         case "tossup":
            this._xscale *= -1;
            this.movement = "twirl";
            this.action("twirl");
            break;
         case "twirl":
            this._xscale *= -1;
            this.movement = "twirlPistol";
            this.action("twirlPistol");
            break;
         case "twirlPistol":
            this.movement = "stand";
            this.action("stand");
            delete this.onEnterFrame;
            break;
      }
   }
}
baseGround = 1906;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Edo West";
roomNo = 450;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
