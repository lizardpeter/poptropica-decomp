function init()
{
   if(char.avatar.checkItem(1008))
   {
      nate.removeMovieClip();
   }
   char.swapDepths(50001);
   nate.swapDepths(50000);
   nate.interaction = "phrase";
   nate.talkyText = "Check it out! I\'m famous!\nAnd when I find that time\ncapsule, I\'ll be rich, too!";
   gordie.targetFunction = function()
   {
      if(char.avatar.checkItem(90))
      {
         gordie.talkyText = "Thanks for putting\nthat comic together!";
      }
      else if(char.avatar.checkEvent("completedComic"))
      {
         _root.takeClick._visible = true;
         gordie.talkyText = "Holy cow, you found all\nthe pieces of the comic!\nI\'m glad I could finally see it!";
         gordie.sayFunction = function()
         {
            _root.manualSay(gordie,"You can keep the comic,\nand here\'s a little something\nfor all your hard work!");
            gordie.sayFunction = function()
            {
               _root.takeClick._visible = false;
               gordie.sayFunction = null;
               char.avatar.getItem(90);
               _root.pickedItem = 90;
               _root.popup("getcard.swf");
               checkNonMemberBlock(false);
            };
         };
      }
      else
      {
         if(!char.avatar.checkEvent("gotComic1"))
         {
            _root.takeClick._visible = true;
         }
         gordie.talkyText = "Can you help me out? There\'s\nthis comic I really want to see,\nbut all I have is the title piece.";
         gordie.sayFunction = function()
         {
            _root.manualSay(gordie,"If you can bring me\nback the complete comic,\nI\'ll give you a reward!");
            gordie.sayFunction = function()
            {
               _root.takeClick._visible = false;
               gordie.sayFunction = null;
               if(!char.avatar.checkEvent("gotComic1"))
               {
                  char.avatar.completeEvent("gotComic1");
                  if(!char.avatar.checkItem(99))
                  {
                     char.avatar.getItem(99);
                  }
                  _root.pickedItem = 99;
                  _root.popup("getcard.swf");
               }
            };
         };
      }
   };
}
function init2()
{
   nate._x = char._x;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   nate.createNPC(400,400,0,0);
   nate.avatar.nextFrame();
   gordie.createNPC(0,0,0,0);
   gordie.avatar.nextFrame();
   if(hasNonMemberBlock)
   {
      checkNonMemberBlock(true);
   }
   _root.nextFrame();
}
function checkNonMemberBlock(init)
{
   if(!_root.isActiveMember())
   {
      if(!init)
      {
         _root.takeClick._visible = false;
         _root.popup("BigNate/nonMemberBlock.swf",true);
      }
      if(char.avatar.checkItem(90))
      {
         memberblock._x = 766.35;
         memberblock._y = 507.15;
         memberblock.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("BigNate/nonMemberBlock.swf",true);
         };
      }
   }
}
function clearNonMemberBlock()
{
   delete nonMemberBlockClip.onEnterFrame;
}
baseGround = 970;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1721;
upLimit = 0;
downLimit = 1027;
roomName = "Klassic Komix";
roomNo = 142;
hasItems = false;
hasNonMemberBlock = true;
attachMovie("Nate","nate",getNextHighestDepth(),{_x:760,_y:724});
drawDepth = 1500;
blackboard.onRollOver = _root.useArrow;
blackboard.onPress = function()
{
   drawDepth++;
   drawing = createEmptyMovieClip("drawing" + drawDepth,drawDepth);
   drawing.lineStyle(2,16777215);
   drawing.moveTo(_xmouse,_ymouse);
   drawing.onEnterFrame = function()
   {
      if(_xmouse > blackboard._x && _xmouse < blackboard._x + blackboard._width && _ymouse > blackboard._y && _ymouse < blackboard._y + blackboard._height)
      {
         drawing.lineTo(_xmouse,_ymouse);
      }
   };
   drawing.onMouseUp = function()
   {
      bm0_0.draw(this);
      drawing.removeMovieClip();
   };
};
_root.makeBackground();
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
