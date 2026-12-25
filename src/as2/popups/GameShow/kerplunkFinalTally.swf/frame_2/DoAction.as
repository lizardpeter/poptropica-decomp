function loadChars()
{
   char.loadMovie("char.swf");
   char1.loadMovie("char.swf");
   char2.loadMovie("char.swf");
   char3.loadMovie("char.swf");
   this.onEnterFrame = function()
   {
      if(char.loadingFinished && char1.loadingFinished && char2.loadingFinished && char3.loadingFinished)
      {
         delete onEnterFrame;
         initChars();
      }
   };
}
function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3]);
   loadChars();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16764134, 0, "squint", 1, 1, "GSkerplunkContest1", 1, "GSkerplunkContest1", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.nextFrame();
   char1._xscale = char1._yscale = 140;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11848156, 15764267, "squint", 1, 1, "GSkerplunkContest2", 1, "GSkerplunkContest2", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 3363413, 10066329, "squint", 1, 1, "GSrNews0", 1, "GSrNews", 1, 1, "Paper", 1, 1);
   char3.avatar.nextFrame();
   char3.nextFrame();
   nextFrame();
}
stop();
_root.useArrow();
char = charHolder.char;
char1 = charHolder.char1;
char2 = charHolder.char2;
char._alpha = 0;
char1._alpha = 0;
char2._alpha = 0;
char3._alpha = 0;
if(_root.camera.scene.roomName == "Kerplunk 2" || _root.camera.scene.roomName == "Kerplunk 3")
{
   char._x = -146;
   char1._x = 237;
}
loadSharedContent();
