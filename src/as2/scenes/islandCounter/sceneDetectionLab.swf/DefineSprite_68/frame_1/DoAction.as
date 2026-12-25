function init()
{
   darkness.swapDepths(getNextHighestDepth());
   if(char.avatar.checkItem(CARD_NUM))
   {
      char1._visible = false;
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay2();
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
   else
   {
      char1._visible = false;
   }
}
function init2()
{
}
function setJobDialogue()
{
   char1.interaction = "chat";
   char1.q1 = "What is this place?";
   char1.a1 = "The Forgery Detection Lab.\nIt's where we investigate\nartwork to determine if\nit's counterfeit or not.";
   char1.q2 = "Why would someone\ncounterfeit art?";
   char1.a2 = "Art is worth a lot of\nmoney--even fake art!";
   char1.q3 = "What are all these\nmachines and tools?";
   char1.a3 = "We use them to analyze\nartwork. We can't hang\nforged art in the museum.";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      char1.interaction = "phrase";
      char1.talkyText = "Now your training begins!\nSelect a station to get started.";
      char1.onPress();
      initStations();
      _root.takeClick._visible = false;
   };
}
function completeStation1()
{
   s1.completed = true;
   if(s2.completed)
   {
      completeStations();
   }
   else
   {
      _root.manualSay(char1, "Well done!");
   }
}
function completeStation2()
{
   s2.completed = true;
   if(s1.completed)
   {
      completeStations();
   }
   else
   {
      _root.manualSay(char1, "Nice work!");
   }
}
function completeStations()
{
   _root.takeClick._visible = true;
   _root.manualSay(char1, "Great job! You're on the team!\nLet's see... you should probably\ncarry a key to the supply room.");
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      char.avatar.getItem(SUPPLYKEY_NUM);
      _root.pickedItem = SUPPLYKEY_NUM;
      _root.popup("getcard.swf");
      _root.takeClick._visible = false;
   };
   char1.interaction = "phrase";
   char1.talkyText = "Great work! That's\nall for today.";
}
function setCompletedDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "Great work!";
}
function initStations()
{
   char1.followPlayer(char);
   s1.popupName = "counter/examiner.swf";
   s2.popupName = "counter/chem.swf";
   s1.sayText = "Here we examine artwork\nfor any clues that would\nshow they are forgeries.";
   s2.sayText = "Here we analyze the chemical\nmakeup of paint samples.";
   for(i = 1; i <= 2; i++)
   {
      s = this["s" + i];
      s.onRollOver = _root.useArrow;
      s.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      s.targetFunction = function()
      {
         if(!this.completed)
         {
            char1.targetX = char1._x;
            panChar = char1;
            _root.manualSay(char1, this.sayText);
            _root.takeClick._visible = true;
            curPopupName = this.popupName;
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char;
               _root.takeClick._visible = false;
               _root.popup(curPopupName, true, true);
            };
         }
         else
         {
            _root.manualSay(char1, "You've already completed\nthis station.");
         }
      };
   }
}
function setNight()
{
   char1._visible = false;
   darkness._visible = true;
}
function setDay2()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.a1 = "";
   char1.q2 = "Where's the security\nguard who was on\nduty last night?";
   char1.a2 = "I don't know. He's missing!\nPlease find him!";
   char1.q3 = "Where should I look?";
   char1.a3 = "I don't know,\nbut he probably needs\nsome cheering up.";
   if(char.avatar.checkItem(TIMECARD_NUM))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I'm glad you found\nthe security guard!";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 9790261, 2693906, "open", 16, 1, 7, 44, "curator2", "curator2", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 425;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Forgery Detection Lab";
roomNo = 211;
hasItems = false;
darkness._visible = false;
CARD_NUM = 139;
SUPPLYKEY_NUM = 137;
TIMECARD_NUM = 134;
_root.makeBackground();
_root.loadSceneChars(1);
