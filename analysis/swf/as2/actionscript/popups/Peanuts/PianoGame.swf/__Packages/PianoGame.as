class PianoGame
{
   static var mBackgroundContainer;
   static var mBaseScope;
   static var mNoteDropper;
   static var mPiano;
   static var mScope;
   static var mScoreDisplay;
   static var mSnoopyContainer;
   static var mSong;
   static var mUIContainer;
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var mSnoopyHappiness = 0;
   static var mSnoopyMood = 0;
   static var mAccuracy = 0;
   static var SCORE_DISPLAY_ASSET = "accuracyDisplay";
   static var SNOOPY_ASSET = "snoopy";
   static var BACKGROUND_ASSET = "background";
   static var MOOD_CHANGE = 5;
   static var MAX_MOOD = 3;
   static var SNOOPY_X = 30;
   static var SNOOPY_Y = 210;
   static var SNOOPY_SCALE = 20;
   function PianoGame()
   {
   }
   static function init(scope, baseScope)
   {
      utils.Logger.setWarningLevel(utils.Logger.ERROR);
      utils.Logger.log("PianoGame :: init : " + scope,utils.Logger.ALL);
      mScope = scope;
      mBaseScope = baseScope;
      mBackgroundContainer = mScope.attachMovie(BACKGROUND_ASSET,BACKGROUND_ASSET,mScope.getNextHighestDepth());
      mUIContainer = mScope.createEmptyMovieClip("uiContainer",mScope.getNextHighestDepth());
      mSnoopyContainer = mScope.attachMovie(SNOOPY_ASSET,SNOOPY_ASSET,mScope.getNextHighestDepth(),{_xscale:SNOOPY_SCALE,_yscale:SNOOPY_SCALE,_x:SNOOPY_X,_y:SNOOPY_Y});
      createKeyboard();
      createNoteDropper();
      createSong();
      setArrow();
      showScoreDisplay();
      _global.setTimeout(Delegate.create(PianoGame,start),1000);
   }
   static function destroy()
   {
      mPiano.removeEventListener("KeyPressed",pianoKeyPressed);
      mPiano.destroy();
      mPiano = null;
      mNoteDropper.removeEventListener("UpdateScore",updateScoreEvent);
      mNoteDropper.destroy();
      mNoteDropper = null;
      mSong.destroy();
      mSong = null;
      mSnoopyContainer = null;
      mUIContainer = null;
      mBackgroundContainer = null;
      mScoreDisplay = null;
      mSnoopyHappiness = 0;
      mSnoopyMood = 0;
      mAccuracy = 0;
   }
   static function showScoreDisplay()
   {
      mScoreDisplay = mUIContainer.attachMovie(SCORE_DISPLAY_ASSET,SCORE_DISPLAY_ASSET,mUIContainer.getNextHighestDepth());
      mScoreDisplay._y = STAGE_HEIGHT - (mScoreDisplay._height + 20);
      mScoreDisplay._x = 10;
   }
   static function setHand()
   {
      mBaseScope.useArrow();
   }
   static function setArrow()
   {
      mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function setSnoopyPose(level)
   {
      var _loc1_ = "neutral";
      if(level > 0)
      {
         _loc1_ = "happy" + level;
      }
      else if(level < 0)
      {
         _loc1_ = "sad" + (- level);
      }
      mSnoopyContainer.gotoAndStop(_loc1_);
   }
   static function updateSnoopyPose(hit)
   {
      if(mAccuracy < 75 && mSnoopyMood > 0)
      {
         mSnoopyHappiness = 0;
         if(mSnoopyMood != 0)
         {
            mSnoopyMood = 0;
            setSnoopyPose(mSnoopyMood);
         }
         return undefined;
      }
      if(hit)
      {
         mSnoopyHappiness++;
      }
      else
      {
         mSnoopyHappiness--;
      }
      trace(mSnoopyHappiness);
      if(mSnoopyHappiness >= MOOD_CHANGE && (mAccuracy > 75 || mSnoopyMood < 0))
      {
         mSnoopyHappiness = 0;
         if(mSnoopyMood < MAX_MOOD)
         {
            mSnoopyMood++;
            setSnoopyPose(mSnoopyMood);
         }
      }
      else if(mSnoopyHappiness <= - MOOD_CHANGE)
      {
         mSnoopyHappiness = 0;
         if(mSnoopyMood > - MAX_MOOD)
         {
            mSnoopyMood--;
            setSnoopyPose(mSnoopyMood);
         }
      }
   }
   static function createKeyboard()
   {
      mPiano = new Piano(mScope);
      mPiano.create(new flash.geom.Point(200,375));
      mPiano.addEventListener("KeyPressed",Delegate.create(PianoGame,pianoKeyPressed));
   }
   static function createNoteDropper()
   {
      var _loc1_ = mPiano.getPosition();
      mNoteDropper = new NoteDropper(mScope,mPiano,new flash.geom.Point(_loc1_.x,_loc1_.y - 50),mPiano.getWidth(),40);
      mNoteDropper.setNoteTarget(mBackgroundContainer.noteTarget);
      mNoteDropper.addEventListener("UpdateScore",Delegate.create(PianoGame,updateScoreEvent));
   }
   static function start()
   {
      beginSong();
   }
   static function beginSong()
   {
      setSnoopyPose(0);
      mNoteDropper.reset();
      mSong.playSong();
   }
   static function reStart()
   {
      removeScreen();
      start();
   }
   static function showScreen(screen)
   {
      var _loc1_ = mUIContainer.attachMovie(screen,"uiScreen",mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(PianoGame,start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(PianoGame,reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(PianoGame,reStart);
         default:
            return;
      }
   }
   static function removeScreen()
   {
      mUIContainer.uiScreen.removeMovieClip();
   }
   static function songCompleteEvent(event)
   {
      utils.Logger.log("SONG COMPLETE.  Accuracy : " + mAccuracy,utils.Logger.VERBOSE);
      if(mAccuracy > 75)
      {
         gameWinEvent();
      }
      else
      {
         gameOverEvent();
      }
   }
   static function pianoKeyPressed(event)
   {
      mNoteDropper.checkNote(event.note);
   }
   static function gameWinEvent(e)
   {
      trace("GAME WIN!");
      _global.setTimeout(Delegate.create(PianoGame,endGame,true),1500);
   }
   static function gameOverEvent(e)
   {
      trace("GAME OVER!");
      _global.setTimeout(Delegate.create(PianoGame,endGame,false),1500);
   }
   static function updateScoreEvent(event)
   {
      updateSnoopyPose(event.isHit);
      mAccuracy = event.accuracy;
      mScoreDisplay.total._xscale = mAccuracy;
   }
   static function endGame(win)
   {
      destroy();
      if(win)
      {
         mBaseScope.camera.scene.winPianoGame();
      }
      else
      {
         mBaseScope.camera.scene.losePianoGame();
      }
      mScope = null;
      mBaseScope = null;
   }
   static function createSong()
   {
      mSong = new Song(mScope,mPiano,mNoteDropper);
      mSong.addNote(new Note("C",1),0.25,true,true);
      mSong.addNote(new Note("E",1),0.25,true,true);
      mSong.addNote(new Note("G",1),0,true,true);
      mSong.addNote(new Note("E",1),0.25,true,true);
      mSong.addNote(new Note("G",1),0,true,true);
      mSong.addNote(new Note("G",0),0.25,true,true);
      mSong.addNote(new Note("C",1),0.25,true,true);
      mSong.addNote(new Note("E",1),0.25,true,true);
      mSong.addNote(new Note("G",1),0,true,true);
      mSong.addNote(new Note("E",1),0.25,true,true);
      mSong.addNote(new Note("G",1),0,true,true);
      mSong.addNote(new Note("G",0),0.25,true,true);
      mSong.setTimeCounter(0.75);
      mSong.addNote(new Note("E",2),0.125);
      mSong.addNote(new Note("F",2),0.125);
      mSong.addNote(new Note("G",2),0.25);
      mSong.addNote(new Note("G",2),0.5);
      mSong.addNote(new Note("A",2),0.125);
      mSong.addNote(new Note("B",2),0.125);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("E",3),0.5);
      mSong.addNote(new Note("E",3),0.125);
      mSong.addNote(new Note("D",3),0.125);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("A",2),0.5);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("G",2),0.75);
      mSong.addNote(new Note("E",2),0.125);
      mSong.addNote(new Note("F",2),0.125);
      mSong.addNote(new Note("G",2),0.25);
      mSong.addNote(new Note("G",2),0.5);
      mSong.addNote(new Note("A",2),0.125);
      mSong.addNote(new Note("B",2),0.125);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("E",3),0.5);
      mSong.addNote(new Note("B",2),0.125);
      mSong.addNote(new Note("C",3),0.125);
      mSong.addNote(new Note("D",3),0.25);
      mSong.addNote(new Note("A",2),0.25);
      mSong.addNote(new Note("B",2),0.25);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("D",3),0.75);
      mSong.addNote(new Note("G",2),0.25);
      mSong.addNote(new Note("G",2),0.5);
      mSong.addNote(new Note("A",2),0.125);
      mSong.addNote(new Note("B",2),0.125);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("E",3),0.75);
      mSong.addNote(new Note("F",3),0.25);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("D",3),0.25);
      mSong.addNote(new Note("E",3),0.75);
      mSong.addNote(new Note("C",3),0.125);
      mSong.addNote(new Note("D",3),0.125);
      mSong.addNote(new Note("E",3),0.25);
      mSong.addNote(new Note("E",3),0.25);
      mSong.addNote(new Note("E",3),0.125);
      mSong.addNote(new Note("C",3),0.125);
      mSong.addNote(new Note("D",3),0.125);
      mSong.addNote(new Note("C",3),0.125);
      mSong.addNote(new Note("A",2),0.5);
      mSong.addNote(new Note("G",2),0.25);
      mSong.addNote(new Note("C",3),0.25);
      mSong.addNote(new Note("E",3),0.25);
      mSong.addNote(new Note("C",3),0.5);
      mSong.addNote(new Note("D",3),0.25);
      mSong.addNote(new Note("C",3),1.25);
      mSong.setTimeCounter(0.75);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("A",0),0.25,true);
      mSong.addNote(new Note("G",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("D",1),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("A",0),0.25,true);
      mSong.addNote(new Note("A",1),0.25,true);
      mSong.addNote(new Note("G",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("A",0),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("D",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("G",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("D",1),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("A",0),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("C",1),0.25,true);
      mSong.addNote(new Note("F",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("E",1),0.25,true);
      mSong.addNote(new Note("G",1),0,true);
      mSong.addNote(new Note("G",0),0.25,true);
      mSong.addNote(new Note("C",0),0.25,true);
      mSong.finishSong();
      mSong.addEventListener("SongComplete",Delegate.create(PianoGame,songCompleteEvent));
   }
}
