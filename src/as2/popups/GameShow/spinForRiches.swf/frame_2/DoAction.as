function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([gamescreen.player2.char, gamescreen.player3.char, gamescreen.contestant2.char, gamescreen.contestant3.char]);
   loadChars();
}
function loadChars()
{
   var _loc1_ = new MovieClipLoader();
   _loc1_.loadClip("char.swf", gamescreen.player1.char);
   _loc1_.loadClip("char.swf", gamescreen.player2.char);
   _loc1_.loadClip("char.swf", gamescreen.player3.char);
   _loc1_.loadClip("char.swf", gamescreen.contestant1.char);
   _loc1_.loadClip("char.swf", gamescreen.contestant2.char);
   _loc1_.loadClip("char.swf", gamescreen.contestant3.char);
   onEnterFrame = function()
   {
      if(gamescreen.player1.char.loadingFinished && gamescreen.player2.char.loadingFinished && gamescreen.player3.char.loadingFinished && gamescreen.contestant1.char.loadingFinished && gamescreen.contestant2.char.loadingFinished && gamescreen.contestant3.char.loadingFinished)
      {
         delete onEnterFrame;
         initChar();
      }
   };
}
function initChar()
{
   gamescreen.player1.char.createBackPlayer();
   gamescreen.player1.char.avatar.nextFrame();
   gamescreen.contestant1.char.createBackPlayer();
   gamescreen.contestant1.char.avatar.nextFrame();
   gamescreen.player2.char.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 12895428, 0, "squint", 1, 1, "GSspinContest1", 1, "GSspinContest1", 1, 1, 1, 1, 1);
   gamescreen.player2.char.avatar.nextFrame();
   gamescreen.contestant2.char.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 12895428, 0, "squint", 1, 1, "GSspinContest1", 1, "GSspinContest1", 1, 1, 1, 1, 1);
   gamescreen.contestant2.char.avatar.nextFrame();
   gamescreen.player3.char.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 12895428, 0, "squint", 1, 1, 1, 1, "GSspinContest2", 1, 1, 1, 1, 1);
   gamescreen.player3.char.avatar.nextFrame();
   gamescreen.contestant3.char.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 12895428, 0, "squint", 1, 1, 1, 1, "GSspinContest2", 1, 1, 1, 1, 1);
   gamescreen.contestant3.char.avatar.nextFrame();
   nextFrame();
}
loadSharedContent();
