function init()
{
   if(!char.avatar.checkItem(PIPE_NUM))
   {
      setPipes();
   }
   if(char.avatar.checkItem(PIPE_NUM))
   {
      setSimon();
   }
   else
   {
      setStatues();
   }
   if(char.avatar.checkEvent("myth_wonSimon"))
   {
      setWin();
   }
}
function init2()
{
}
function setStatues()
{
   i = 1;
   while(i <= 9)
   {
      statue = this["statue" + i];
      statue.interaction = "phrase";
      statue.talkyText = "How may I\ninspire you today?";
      statue.sayFunction = function()
      {
         _root.manualSay(char,"I\'m not sure yet.\nI\'ll get back to you.");
      };
      i++;
   }
}
function setSimon()
{
   i = 1;
   while(i <= 9)
   {
      statue = this["statue" + i];
      statue.interaction = "phrase";
      statue.talkyText = "How may I\ninspire you today?";
      statue.q1 = "";
      statue.q2 = "Never mind.";
      statue.a2 = "Farewell.";
      statue.q3 = "Can you teach me\na song to play\non my pipe?";
      statue.a3 = "Sorry, I can\'t help you.";
      statue.sayFunction = function()
      {
         delete this.sayFunction;
         this.onPress();
         this.interaction = "chat";
      };
      i++;
   }
   if(!char.avatar.checkItem(PIPE_NUM))
   {
      statue6.a3 = "Return when you\nhave an instrument.";
   }
   else
   {
      statue6.a3 = "You must first prove\nyourself a worthy musician.\nPlay what I play...";
      statue6.askFunction3 = function()
      {
         _root.takeClick._visible = true;
      };
      statue6.chatFunction3 = function()
      {
         _root.takeClick._visible = false;
         this.interaction = "phrase";
         this.talkyText = "You are not yet\nworthy. Try again.";
         this.sayFunction = function()
         {
            doSimon = true;
            _root.popup("Myth/flute_play.swf",true);
         };
      };
   }
}
function setWin()
{
   statue6.interaction = "phrase";
   statue6.talkyText = "You are a worthy musician.\nListen and remember. Play\nthis tune for Cerberus and\nhe will fall asleep.";
   statue6.sayFunction = function()
   {
      music.play();
   };
}
function checkTune()
{
   if(!char.avatar.checkItem(TUNE_NUM))
   {
      char.avatar.getItem(TUNE_NUM);
      _root.pickedItem = TUNE_NUM;
      _root.popup("getcard.swf");
   }
}
function setPipes()
{
   pipes.onRollOver = _root.useArrow;
   pipes.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pipes.targetFunction = function()
   {
      this._visible = false;
      _root.pickedItem = PIPE_NUM;
      char.avatar.getItem(PIPE_NUM);
      _root.popup("getcard.swf");
      setSimon();
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   statue1._xscale *= -1;
   statue4._xscale *= -1;
   statue5._xscale *= -1;
   statue8._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1045;
gravity = 1.5;
leftLimit = -20;
rightLimit = 3123;
upLimit = 0;
downLimit = 1090;
roomName = "Apollo Temple";
roomNo = 276;
hasItems = false;
PIPE_NUM = 170;
TUNE_NUM = 167;
_root.makeBackground();
_root.loadSceneChars(0);
