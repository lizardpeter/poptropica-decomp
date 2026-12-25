function adPrep()
{
}
function init()
{
   _root.checkNPCFriend(char6);
   if(char.avatar.checkItem(1007))
   {
      char5.talkyText = "Thank you for your\nservice to the museum!";
   }
   if(char.avatar.checkItem(70))
   {
      planeHit.onRollOver = function()
      {
         _root.pointer.gotoAndStop("exit3D");
         _root.pointer.labelFld.text = "FLY";
      };
      planeHit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      planeHit.targetFunction = function()
      {
         _root.popup("nabootimap.swf", false);
      };
      char1.talkyText = "Hop in the plane if\nyou're ready to fly!";
   }
   if(char.avatar.checkItem(78))
   {
      char2.targetFunction = function()
      {
         char2.interaction = "phrase";
         char2.talkyText = "That gold nugget can buy\nyou a nice digital camera.";
         char2.sayFunction = function()
         {
            char2.interaction = "chat";
            char2.q1 = "";
            char2.q2 = "Ok, I'll take\nthe camera.";
            char2.a2 = "A wise purchase!";
            char2.q3 = "No, thank you.";
            char2.a3 = "Your loss.";
            _root.showChat(char);
            _root.loadChat(char2);
            char2.chatFunction2 = function()
            {
               char2.sayFunction = function()
               {
                  char.avatar.deleteItem(78);
                  _root.pickedItem = 78;
                  _root.giveTarget = char2;
                  _root.popup("givecard.swf");
                  char2.giveFunction = function()
                  {
                     char.avatar.getItem(83);
                     _root.pickedItem = 83;
                     _root.popup("getcard.swf");
                     char2.sayFunction = null;
                     char2.targetFunction = null;
                     init();
                  };
               };
            };
            char2.sayFunction = null;
         };
      };
   }
   else if(char.avatar.checkItem(83))
   {
      char2.interaction = "phrase";
      char2.talkyText = "Nice doing\nbusiness with you.";
   }
   if(char.avatar.checkItem(81))
   {
      char3.targetFunction = function()
      {
         char3.interaction = "phrase";
         char3.talkyText = "Would you be willing to trade\nthat Egyptian Blue Lily\nfor a fine desert turban?";
         char3.sayFunction = function()
         {
            char3.interaction = "chat";
            char3.q1 = "";
            char3.q2 = "It's a deal!";
            char3.a2 = "Excellent!";
            char3.q3 = "No, thank you.";
            char3.a3 = "I hope you'll reconsider.";
            _root.showChat(char);
            _root.loadChat(char3);
            char3.chatFunction2 = function()
            {
               char3.sayFunction = function()
               {
                  char.avatar.deleteItem(81);
                  _root.pickedItem = 81;
                  _root.giveTarget = char3;
                  _root.popup("givecard.swf");
                  char3.giveFunction = function()
                  {
                     char.avatar.getItem(84);
                     _root.pickedItem = 84;
                     _root.popup("getcard.swf");
                     char3.sayFunction = null;
                     char3.targetFunction = null;
                     init();
                  };
               };
            };
            char3.sayFunction = null;
         };
      };
   }
   else if(char.avatar.checkItem(84))
   {
      char3.interaction = "phrase";
      char3.talkyText = "I'm glad we came\nto an agreement.";
      turban._visible = false;
   }
   if(char.avatar.checkItem(82))
   {
      char4.targetFunction = function()
      {
         char4.interaction = "phrase";
         char4.talkyText = "In exchange for your ebony\nstatue, I will give an\nincredible ancient talisman.";
         char4.sayFunction = function()
         {
            char4.interaction = "chat";
            char4.q1 = "";
            char4.q2 = "Sounds fair.";
            char4.a2 = "Very good!";
            char4.q3 = "No, thank you.";
            char4.a3 = "As you wish.";
            _root.showChat(char);
            _root.loadChat(char4);
            char4.chatFunction2 = function()
            {
               char4.sayFunction = function()
               {
                  char.avatar.deleteItem(82);
                  _root.pickedItem = 82;
                  _root.giveTarget = char4;
                  _root.popup("givecard.swf");
                  char4.giveFunction = function()
                  {
                     char.avatar.getItem(87);
                     _root.pickedItem = 87;
                     _root.popup("getcard.swf");
                     char4.sayFunction = null;
                     char4.targetFunction = null;
                     init();
                  };
               };
            };
            char4.sayFunction = null;
         };
      };
   }
   else if(char.avatar.checkItem(87))
   {
      char4.interaction = "phrase";
      char4.talkyText = "This statue\nis beautiful!";
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6373409, 2891798, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 7821111, 2891798, "open", 16, "shadow2", 1, "africanGuy2", "africanGuy2", 1, 1, 1, "africanGuy2", 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady5", "africanLady5", 1, 1, 1, "africanGuy2", 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady6", "africanLady6", 1, 1, 1, "africanLady6", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", 14, 1, 1, "swaziGuy2", "bare", "swaziGuy2", 1, 1, "swaziGuy2", 1);
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   _root.blankNPC(char6);
   _root.nextFrame();
}
baseGround = 1304;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5600;
upLimit = 0;
downLimit = 1342;
roomName = "Main Street";
roomNo = 120;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 6;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
