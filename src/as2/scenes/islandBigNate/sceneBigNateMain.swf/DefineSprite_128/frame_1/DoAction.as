function init()
{
   _root.checkNPCFriend(char1);
   if(char.avatar.checkItem(1008))
   {
      teddy.talkyText = "Wow, it took brains to find\nthat time capsule! Any\nideas how to make Social\nStudies more interesting?";
      nate._visible = false;
      nate.removeMovieClip();
   }
   else if(char.avatar.checkEvent("joinedNate"))
   {
      nate.interaction = "phrase";
      nate.talkyText = "I'm supposed to be on my way\nto school, but I'm hoping\nto find some clues about the\ncapsule here on Main Street.";
      nateFollow();
   }
   else
   {
      nate.interaction = "phrase";
      nate.talkyText = "Don't tell me, let me guess:\nyou're here to join the search!";
      nate.sayFunction = function()
      {
         nate.interaction = "chat";
         nate.q1 = "Uh... what search?";
         nate.a1 = "The search for a time\ncapsule that was hidden\na hundred years ago!";
         nate.q2 = "Where am I?";
         nate.a2 = "Big Nate Island!\nNice name, huh?";
         nate.q3 = "Who are you?";
         nate.a3 = "I'm Big Nate,\nof course!";
         _root.showChat(char);
         _root.loadChat(nate);
         if(!char.avatar.checkEvent("joinedNate"))
         {
            char.avatar.completeEvent("joinedNate");
            nateFollow();
         }
         nate.chatFunction1 = function()
         {
            nate.sayFunction = function()
            {
               nate.sayFunction = null;
               _root.manualSay(nate, "Supposedly it's got an\namazing treasure inside.\nEveryone's trying like crazy\nto find where it's buried!");
            };
         };
         nate.sayFunction = null;
      };
      createEmptyMovieClip("checkPos", this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._y > 1050)
         {
            _root.takeClick._visible = true;
            _root.responding = false;
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            char.trackingClip = false;
            useTargetControl = true;
            char.targetPlayer = nate;
            nate.targeted = true;
         }
      };
      nate.targetFunction = function()
      {
         _root.takeClick._visible = false;
         delete checkPos.onEnterFrame;
      };
   }
}
function init2()
{
   if(char.avatar.checkEvent("joinedNate") && char._x > 800)
   {
      nate._x = char._x;
   }
}
function nateFollow()
{
   nate.checkHits = true;
   onEnterFrame = function()
   {
      if(Math.random() * 60 < 1 && !nate.engaged && !nate.targeted && char._x > 800 && char._x < rightLimit - 100)
      {
         nate.targetX = char._x + 100 * Math.abs(char._xscale) / char._xscale;
         nate.targetY = char._y;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   teddy.createNPC(300, 300, 0, 0);
   teddy.avatar.nextFrame();
   nate.createNPC(0, 0, 0, 0);
   nate.avatar.nextFrame();
   _root.blankNPC(char1);
   if(hasNonMemberBlock)
   {
      checkNonMemberBlock();
   }
   _root.nextFrame();
}
function checkNonMemberBlock()
{
   if(!_root.isActiveMember())
   {
      if(char.avatar.checkItem(90))
      {
         block1._x = -36;
         block1._y = 944.25;
         block1.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf", true);
         };
         block2._x = 1024.25;
         block2._y = 964.25;
         block2.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf", true);
         };
         block3._x = 1740.5;
         block3._y = 954.25;
         block3.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf", true);
         };
         block4._x = 2474.6;
         block4._y = 956.25;
         block4.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf", true);
         };
         block5._x = 3497.95;
         block5._y = 786.5;
         block5.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf", true);
         };
         block6._x = 5106.2;
         block6._y = 974.8;
         block6.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf", true);
         };
      }
   }
}
function clearNonMemberBlock()
{
   delete nonMemberBlockClip.onEnterFrame;
}
baseGround = 1162;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5264;
upLimit = 0;
downLimit = 1262;
roomName = "Main Street";
roomNo = 140;
hasItems = false;
hasNonMemberBlock = true;
attachMovie("Nate", "nate", getNextHighestDepth(), {_x: 800, _y: baseGround});
frog.swapDepths(1000);
_root.makeBackground();
_root.makeBackdrop();
_root.loadSceneChars(1);
