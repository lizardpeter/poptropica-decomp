function adPrep()
{
   for(i = 1; i <= 2; i++)
   {
      this["h" + i]._visible = false;
      this["h" + i].id = null;
   }
}
function init()
{
   _root.checkNPCFriend(char7);
   if(char.avatar.checkEvent("cf_beatBoss"))
   {
      setFinal();
   }
   else if(char.avatar.checkItem(KEY_NUM))
   {
      setReturned();
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay2();
   }
   else if(char.avatar.FunBrain_so.data.cf_turningNight)
   {
      char.avatar.completeEvent("cf_turnedNight");
      char.avatar.FunBrain_so.data.cf_turningNight = false;
      setNight();
   }
   else if(char.avatar.checkEvent("cf_turnedNight"))
   {
      setNight();
   }
   else
   {
      setDay1();
   }
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
}
function init2()
{
}
function setDay1()
{
   char1.interaction = "chat";
   char1.q1 = "Who are you?";
   char1.a1 = "I am the chief inspector\nfor the police.";
   char1.q2 = "Why are you\nstanding here?";
   char1.a2 = "I'm convinced that someone's\ngoing to steal The Scream,\nand I'm going to catch the thief!";
   char1.q3 = "Can I help?";
   char1.a3 = "Thanks for the offer,\nbut leave this to\nthe professionals.";
   char2.interaction = "phrase";
   char2.talkyText = "I'm so excited to see The Scream!\nBetter hurry though... I heard\nsomeone's going to swipe it!";
   char3.interaction = "phrase";
   char3.talkyText = "<font color='#777777'>Bonjour</font>! Rumour has it that\nthe Black Widow is out\nto steal The Scream!";
   char4.interaction = "phrase";
   char4.talkyText = "Whoever nabs that thief\nis going to be a hero!";
   char5.interaction = "phrase";
   char5.talkyText = "Do you like my work?";
   char6._visible = false;
   barrier._visible = false;
   if(char.avatar.checkEvent("cf_gaveBalloon"))
   {
      setBalloon();
   }
}
function setBalloon()
{
   char4.interaction = "phrase";
   char4.talkyText = "Did you hear about the\nballoon boy? It's\non the news inside!";
   if(!char.avatar.FunBrain_so.data.heardAboutBalloonBoy)
   {
      forceTalk(4);
   }
}
function setNight()
{
   bgVector.nextFrame();
   bdVector.nextFrame();
   for(i = 1; i <= 5; i++)
   {
      this["char" + i]._visible = false;
   }
   museumDoor.onRelease = function()
   {
      _root.manualSay(char, "The museum is closed\ndown for the night.");
   };
   char6.interaction = "phrase";
   char6.talkyText = "Sorry boss, street's shut\ndown. Doing night work...";
   onEnterFrame = function()
   {
      if(char._x > char6._x)
      {
         char6.onPress();
      }
   };
   bird._visible = false;
}
function setDay2()
{
   char1._visible = false;
   char2.interaction = "phrase";
   char2.talkyText = "That poor security guard is just\nheartbroken that The Scream\nwas stolen on his watch.";
   char3.interaction = "phrase";
   char3.talkyText = "I feel awful for that security\nguard. He's probably\nfeeling really down!";
   char4.interaction = "phrase";
   char4.talkyText = "I hope the Black Widow didn't\nhave anything to do with\nthe guard disappearing!";
   char5.interaction = "phrase";
   char5.talkyText = "<font color='#777777'>Bonjour</font>!";
   char6._visible = false;
   barrier._visible = false;
}
function setReturned()
{
   setDay2();
   char5.talkyText = "Psst. Recently, I sold a painting\nto the Investigator... but with no\nframe! Why would she need a painting\nwithout a frame? Very strange...";
   forceTalk(5);
}
function forceTalk(num)
{
   checkClip = createEmptyMovieClip("check" + num, getNextHighestDepth());
   checkClip.checkChar = this["char" + num];
   checkClip.onEnterFrame = function()
   {
      if(Math.abs(this.checkChar._x - char._x) < 100)
      {
         delete this.onEnterFrame;
         this.checkChar.onPress();
         _root.takeClick._visible = true;
         this.checkChar.targetFunction = function()
         {
            delete this.targetFunction;
            _root.takeClick._visible = false;
            char.avatar.FunBrain_so.data.heardAboutBalloonBoy = true;
         };
      }
   };
}
function setFinal()
{
   char1._visible = false;
   char2.interaction = "phrase";
   char2.talkyText = "You're a hero! <font color='#777777'>Merci</font>!";
   char3.interaction = "phrase";
   char3.talkyText = "Our art is safe\nthanks to you!";
   char4.interaction = "phrase";
   char4.talkyText = "The Black Widow is\nfinally behind bars!";
   char5.interaction = "phrase";
   char5.talkyText = "I wonder why the Black\nWidow never stole my\nhappy little paintings.";
   char6._visible = false;
   barrier._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 16506823, 0, "squint", "blackWidow", "blackWidow1", 1, "blackWidow1", "blackWidow1", "SS", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 11895616, 3153168, "squint", 14, 1, "lawyer", 35, "counterRes1", "counterRes1", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 0, null, 11895616, 3153168, "squint", 19, 1, 1, 40, 1, "girlSkirt3", 1, 1, "vest3", 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 13739369, 4533533, "squint", 14, 1, 1, 36, "skater", "sponsorLego", 1, 1, "hyde", 1);
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, null, 16506822, 10066329, "open", "greekWiseGuy", "goat4", 1, 1, "counterRes2", "astroManure", 1, "brush", 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16506822, 0, "open", "fisherman", "shadow2", "conWorker1", "bald", "conWorker1", "conWorker1", 1, 1, 1, "conWorker1");
   char6.avatar.nextFrame();
   _root.blankNPC(char7);
   _root.nextFrame();
}
baseGround = 1732;
gravity = 1.5;
leftLimit = 0;
rightLimit = 6557;
upLimit = 0;
downLimit = 1783;
roomName = "Main Street";
roomNo = 210;
hasItems = false;
KEY_NUM = 136;
paint.onRollOver = _root.useArrow;
paint.onRelease = function()
{
   char.clickClipTarget(this);
};
paint.targetFunction = function()
{
   _root.popup("counter/painting.swf", true, true, true);
};
_root.loadSceneChars(7);
